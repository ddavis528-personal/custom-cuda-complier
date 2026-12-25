#!/usr/bin/env python3
"""The front end's reference (test/frontend): the same small-C subset to the
same bytecode, written independently of frontend.h. It parses by recursive
descent into a tree, folds constants over the tree and emits from it, where
frontend.h parses iteratively over explicit stacks and folds as it emits. The
check compares the two byte for byte, with every result word.

Usage: ref-compile.py <src_data.h> <nfiles> <threads> [--no-fold]. Prints what host.c
prints: for each thread t and file i ((t + i) mod NF), the result line and the
code buffer as hex. --no-fold leaves constants unfolded: the check's control,
which must differ."""
import re
import sys

KW = ["int", "if", "else", "while", "return", "break", "continue"]
BIN = ["|", "^", "&", "==", "!=", "<", "<=", ">", ">=", "<<", ">>", "+", "-", "*", "/", "%"]
PREC = {"||": 1, "&&": 2, "|": 3, "^": 4, "&": 5, "==": 6, "!=": 6, "<": 7, "<=": 7, ">": 7,
        ">=": 7, "<<": 8, ">>": 8, "+": 9, "-": 9, "*": 10, "/": 10, "%": 10}
(PUSH8, PUSH32, LOAD, STORE, POP, JZ, JMP, JFK, JTK, CALL, RET, ENTER, BOOL, NEG, NOT,
 BNOT) = range(1, 17)
OP_BIN = 32
CODE_MAX = 4096
TOKEN = re.compile(r"\s+|//[^\n]*|(?P<id>[A-Za-z_][A-Za-z_0-9]*)|(?P<hex>0[xX][0-9a-fA-F]*)|"
                   r"(?P<num>[0-9]+)|(?P<op>==|!=|<=|>=|<<|>>|&&|\|\||[-+*/%<>=!~&|^(){},;])")


def s32(v):
    v &= 0xFFFFFFFF
    return v - (1 << 32) if v >> 31 else v


def fnv(h, b):
    return ((h ^ b) * 16777619) & 0xFFFFFFFF


def lex(src):
    toks, pos = [], 0
    while pos < len(src):
        m = TOKEN.match(src, pos)
        if not m:
            raise SyntaxError(f"bad character at {pos}")
        pos = m.end()
        if m.lastgroup == "id":
            toks.append(("kw" if m.group() in KW else "id", m.group()))
        elif m.lastgroup in ("hex", "num"):
            toks.append(("num", s32(int(m.group(), 0))))
        elif m.lastgroup == "op":
            toks.append(("op", m.group()))
    return toks + [("eof", None)]


def fold(op, a, b):
    if op in ("/", "%"):
        if b == 0 or (a == -(1 << 31) and b == -1):
            return None
        q = abs(a) // abs(b) * (1 if (a < 0) == (b < 0) else -1)    # C truncates
        return s32(q) if op == "/" else s32(a - q * b)
    return s32({"|": lambda: a | b, "^": lambda: a ^ b, "&": lambda: a & b,
                "==": lambda: int(a == b), "!=": lambda: int(a != b), "<": lambda: int(a < b),
                "<=": lambda: int(a <= b), ">": lambda: int(a > b), ">=": lambda: int(a >= b),
                "<<": lambda: a << (b & 31), ">>": lambda: a >> (b & 31),
                "+": lambda: a + b, "-": lambda: a - b, "*": lambda: a * b}[op]())


class File:
    def __init__(self, src):
        self.t = lex(src)
        self.i = 0
        self.code = bytearray()
        self.fn = {}                       # name -> [index, pos, arity]
        self.calls = []

    def peek(self, k=0):
        return self.t[self.i + k]

    def take(self, want=None):
        tok = self.t[self.i]
        if want is not None and tok[1] != want:
            raise SyntaxError(f"want {want}, got {tok}")
        self.i += 1
        return tok

    def func(self, name):
        if name not in self.fn:
            self.fn[name] = [len(self.fn), -1, -1]
        return self.fn[name]

    # Expressions: trees of ("c", v), ("v", slot), ("call", fn, args),
    # ("u", op, e) and ("b", op, a, b), folded as they are built.
    def primary(self, scope):
        kind, v = self.take()
        if kind == "op" and v in "-!~":
            e = self.primary(scope)
            if e[0] == "c":
                x = e[1]
                return ("c", s32(-x) if v == "-" else int(x == 0) if v == "!" else s32(~x))
            return ("u", v, e)
        if kind == "op" and v == "(":
            e = self.expr(scope)
            self.take(")")
            return e
        if kind == "num":
            return ("c", v)
        if kind == "id" and self.peek()[1] == "(":
            f = self.func(v)
            self.take("(")
            args = []
            if self.peek()[1] != ")":
                args.append(self.expr(scope))
                while self.peek()[1] == ",":
                    self.take()
                    args.append(self.expr(scope))
            self.take(")")
            return ("call", f[0], args)
        if kind == "id":
            return ("v", scope[v])
        raise SyntaxError(f"operand {kind} {v}")

    def expr(self, scope, minp=1):
        a = self.primary(scope)
        while self.peek()[0] == "op" and PREC.get(self.peek()[1], 0) >= minp:
            op = self.take()[1]
            b = self.expr(scope, PREC[op] + 1)
            if FOLD and a[0] == "c" and b[0] == "c" and op in BIN and fold(op, a[1], b[1]) is not None:
                a = ("c", fold(op, a[1], b[1]))
            else:
                a = ("b", op, a, b)
        return a

    def emit(self, *bs):
        self.code += bytes(b & 255 for b in bs)

    def jump(self, op, to=None):
        self.emit(op, 0, 0)
        at = len(self.code) - 2
        if to is not None:
            self.patch(at, to)
        return at

    def patch(self, at, to):
        r = to - (at + 2)
        self.code[at], self.code[at + 1] = r & 255, (r >> 8) & 255

    def gen(self, e):
        if e[0] == "c":
            v = e[1]
            if -128 <= v < 128:
                self.emit(PUSH8, v)
            else:
                self.emit(PUSH32, v, v >> 8, v >> 16, v >> 24)
        elif e[0] == "v":
            self.emit(LOAD, e[1])
        elif e[0] == "call":
            for a in e[2]:
                self.gen(a)
            self.emit(CALL)
            self.calls.append((e[1], len(e[2])))
            self.emit(e[1], len(e[2]))
        elif e[0] == "u":
            self.gen(e[2])
            self.emit({"-": NEG, "!": NOT, "~": BNOT}[e[1]])
        elif e[1] in ("&&", "||"):
            self.gen(e[2])
            at = self.jump(JFK if e[1] == "&&" else JTK)
            self.emit(POP)
            self.gen(e[3])
            if e[1] == "||":
                self.patch(at, len(self.code))
            self.emit(BOOL)
            if e[1] == "&&":
                self.patch(at, len(self.code))
        else:
            self.gen(e[2])
            self.gen(e[3])
            self.emit(OP_BIN + BIN.index(e[1]))

    # Statements. scope maps a name to its slot; slots is [next, most].
    def stmt(self, scope, slots, loop):
        kind, v = self.peek()
        if v == "{":
            self.take()
            inner, base = dict(scope), slots[0]
            while self.peek()[1] != "}":
                self.stmt(inner, slots, loop)
            self.take()
            slots[0] = base
        elif v in ("if", "while"):
            self.take()
            top = len(self.code)
            self.take("(")
            self.gen(self.expr(scope))
            self.take(")")
            jz = self.jump(JZ)
            if v == "while":
                exits = []
                self.stmt(scope, slots, (top, exits))
                self.jump(JMP, top)
                for at in exits:
                    self.patch(at, len(self.code))
            else:
                self.stmt(scope, slots, loop)
                if self.peek()[1] == "else":
                    self.take()
                    j = self.jump(JMP)
                    self.patch(jz, len(self.code))
                    self.stmt(scope, slots, loop)
                    jz = j
            self.patch(jz, len(self.code))
        elif v in ("break", "continue"):
            self.take()
            if v == "continue":
                self.jump(JMP, loop[0])
            else:
                loop[1].append(self.jump(JMP))
            self.take(";")
        elif v == "int":
            self.take()
            name = self.take()[1]
            init = None
            if self.peek()[1] == "=":
                self.take()
                init = self.expr(scope)
                self.gen(init)
            scope[name] = slots[0]
            slots[0] += 1
            slots[1] = max(slots)
            if init is not None:
                self.emit(STORE, scope[name])
            self.take(";")
        elif v == "return":
            self.take()
            self.gen(self.expr(scope))
            self.emit(RET)
            self.take(";")
        elif kind == "id" and self.peek(1)[1] == "=":
            self.take()
            self.take()
            self.gen(self.expr(scope))
            self.emit(STORE, scope[v])
            self.take(";")
        elif v == ";":
            self.take()
        else:
            self.gen(self.expr(scope))
            self.emit(POP)
            self.take(";")

    def compile(self):
        while self.peek()[0] != "eof":
            self.take("int")
            f = self.func(self.take()[1])
            assert f[1] < 0, "defined twice"
            self.take("(")
            scope = {}
            while self.peek()[1] == "int":
                self.take()
                scope[self.take()[1]] = len(scope)
                if self.peek()[1] != ",":
                    break
                self.take()
            self.take(")")
            f[1], f[2] = len(self.code), len(scope)
            enter = len(self.code)
            self.emit(ENTER, len(scope), 0)
            slots = [len(scope), len(scope)]
            self.stmt(scope, slots, None)
            self.emit(PUSH8, 0, RET)
            self.code[enter + 2] = slots[1]
        for fn, argc in self.calls:
            f = [x for x in self.fn.values() if x[0] == fn][0]
            assert f[1] >= 0 and f[2] == argc, "bad call"


FOLD = "--no-fold" not in sys.argv


def main():
    text = open(sys.argv[1]).read()
    nf = int(re.search(r"#define NF (\d+)", text).group(1))
    body = text[text.index("fe_src[SRC_BYTES] =") + 19:text.rindex(";")]
    raw = "".join(re.findall(r'"((?:[^"\\]|\\.)*)"', body))
    blob = raw.encode().decode("unicode_escape")
    srcs = blob.split("\0")
    assert len(srcs) == nf
    nfiles, nt = int(sys.argv[2]), int(sys.argv[3])
    for t in range(nt):
        for i in range(nfiles):
            src = srcs[(t + i) % nf]
            f = File(src)
            f.compile()
            code = bytes(f.code)
            assert len(code) <= CODE_MAX
            h = 2166136261
            for b in code:
                h = fnv(h, b)
            names = {v for k, v in f.t if k in ("id", "kw")} | set(KW)
            # Tokens lexed: every token, the end of input, and the one lookahead past it.
            res = [len(code), len(f.t) + 1, len(names), 0, s32(h), len(f.fn),
                   src.count("\n") + 1, sum(len(n) for n in names)]
            print("r " + " ".join(map(str, res)))
            for b in range(0, len(code), 32):
                print(code[b:b + 32].hex())


main()
