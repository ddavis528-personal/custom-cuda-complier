#!/usr/bin/env python3
"""Writes test/frontend/src_data.h: the front end's fixed input (AR 609), NF
small-C-subset source files of random functions, from a fixed seed.

The programs are generated as syntax trees and printed with only the
parentheses precedence needs, so the front end's parser, not the generator,
does the work of precedence: its branches come from parsing. Names are drawn
from syllables, with some that begin with a keyword (`iff`, `ints`) so the
lexer cannot decide a keyword by prefix, and some that shadow an outer name.
Every program is well formed: every name is declared before use, every call
names a function of its file with the right count of arguments (forward calls
included). The front end counts what it rejects, and the check expects none."""
import random
import sys

NF = 8
R = random.Random(608609)
SYL = ["ka", "lo", "mi", "ten", "ro", "va", "zu", "pe", "dar", "qi", "sol", "nu", "bex", "ty"]
KWPRE = ["iff", "ints", "whiles", "returned", "elsew", "breaker", "conti"]
# Binary operators by precedence, lowest first; a level's operators associate left.
LEVELS = [["||"], ["&&"], ["|"], ["^"], ["&"], ["==", "!="], ["<", "<=", ">", ">="],
          ["<<", ">>"], ["+", "-"], ["*", "/", "%"]]
PREC = {op: i for i, ops in enumerate(LEVELS) for op in ops}


def name():
    if R.random() < 0.12:
        return R.choice(KWPRE) + str(R.randrange(10))
    n = "".join(R.choice(SYL) for _ in range(R.randrange(1, 4)))
    return n + (str(R.randrange(100)) if R.random() < 0.3 else "")


def num():
    r = R.random()
    if r < 0.6:
        return str(R.randrange(0, 100))
    if r < 0.8:
        return str(R.randrange(100, 1 << 20))
    return hex(R.randrange(0, 1 << 31))


class Gen:
    def __init__(self, funcs):
        self.funcs = funcs                      # [(name, arity)]
        self.taken = {f for f, _ in funcs}

    def fresh(self, scope):
        """A name for a declaration: no function's and none in scope, so it
        never redeclares in one block; a sibling block may reuse it."""
        while True:
            v = name()
            if v not in self.taken and v not in scope:
                return v

    def expr(self, scope, depth, budget=[0]):
        """(text, precedence): precedence 99 for a primary, 98 for a unary."""
        if depth <= 0 or R.random() < 0.25:
            r = R.random()
            if r < 0.5 and scope:
                return R.choice(scope), 99
            if r < 0.8 or not self.funcs:
                return num(), 99
            f, a = R.choice(self.funcs)
            args = [self.expr(scope, depth - 2)[0] for _ in range(a)]
            return f"{f}({', '.join(args)})", 99
        r = R.random()
        if r < 0.12:
            e, p = self.expr(scope, depth - 1)
            u = R.choice(["-", "!", "~"])
            return u + (e if p >= 98 else f"({e})"), 98
        if r < 0.2:
            e, _ = self.expr(scope, depth - 1)
            return f"({e})", 99                 # a redundant pair, as people write
        op = R.choice(R.choice(LEVELS))
        p = PREC[op]
        a, pa = self.expr(scope, depth - 1)
        b, pb = self.expr(scope, depth - 1)
        a = a if pa >= p else f"({a})"
        b = b if pb > p else f"({b})"          # left associative
        sp = "" if R.random() < 0.3 else " "
        return f"{a}{sp}{op}{sp}{b}", p

    def block(self, scope, ind, depth, loops):
        out, scope = [], list(scope)
        for _ in range(R.randrange(1, 5 if depth < 2 else 3)):
            out += self.stmt(scope, ind, depth, loops)
        return out

    def stmt(self, scope, ind, depth, loops):
        pad = "  " * ind
        r = R.random()
        if r < 0.22 or not scope:
            v = self.fresh(scope)
            scope.append(v)
            if R.random() < 0.8:
                return [f"{pad}int {v} = {self.expr(scope[:-1], 3)[0]};"]
            return [f"{pad}int {v};"]
        if r < 0.42:
            return [f"{pad}{R.choice(scope)} = {self.expr(scope, 4)[0]};"]
        if r < 0.5 and self.funcs:
            f, a = R.choice(self.funcs)
            return [f"{pad}{f}({', '.join(self.expr(scope, 2)[0] for _ in range(a))});"]
        if r < 0.56 and loops:
            return [f"{pad}{R.choice(['break', 'continue'])};"]
        if r < 0.62:
            return [f"{pad}// {' '.join(name() for _ in range(R.randrange(1, 6)))}"]
        if depth >= 3:
            return [f"{pad}return {self.expr(scope, 3)[0]};"]
        if r < 0.8:
            out = [f"{pad}if ({self.expr(scope, 3)[0]}) {{"]
            out += self.block(scope, ind + 1, depth + 1, loops)
            if R.random() < 0.5:
                out += [f"{pad}}} else {{"] + self.block(scope, ind + 1, depth + 1, loops)
            return out + [f"{pad}}}"]
        if r < 0.9:
            out = [f"{pad}while ({self.expr(scope, 3)[0]}) {{"]
            out += self.block(scope, ind + 1, depth + 1, True)
            return out + [f"{pad}}}"]
        if r < 0.95:
            body = (f"{R.choice(scope)} = {self.expr(scope, 2)[0]};" if R.random() < 0.6 else
                    f"return {self.expr(scope, 2)[0]};")
            return [f"{pad}if ({self.expr(scope, 2)[0]}) {body}"]
        return [f"{pad}return {self.expr(scope, 3)[0]};"]


def source(i):
    n = R.randrange(5, 8)
    funcs, seen = [], set()
    while len(funcs) < n:
        f = name()
        if f not in seen and not f[:3] in ("int",) and f not in ("if", "else"):
            seen.add(f)
            funcs.append((f, R.randrange(0, 4)))
    g = Gen(funcs)
    lines = [f"// file {i}: {n} functions"]
    for f, a in funcs:
        params = []
        while len(params) < a:
            params.append(g.fresh(params))
        lines.append(f"int {f}({', '.join('int ' + p for p in params)}) {{")
        lines += g.block(params, 1, 0, False)
        lines.append(f"  return {g.expr(params, 2)[0]};")
        lines.append("}")
    return "\n".join(lines) + "\n"


def cstr(s):
    out = []
    for line in s.splitlines(True):
        out.append('  "' + line.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"')
    return "\n".join(out)


def main():
    srcs = [source(i) for i in range(NF)]
    off, o = [], 0
    for s in srcs:
        off.append(o)
        o += len(s) + 1
    print("// Generated by test/frontend/gen-src.py; do not edit.")
    print(f"#define NF {NF}")
    print(f"#define SRC_BYTES {o}")
    print(f"CCV_DATA const int fe_off[NF] = {{{', '.join(map(str, off))}}};")
    print("CCV_DATA const char fe_src[SRC_BYTES] =")
    print("\n  \"\\0\"\n".join(cstr(s) for s in srcs) + ";")
    if len(sys.argv) > 1:
        for i, s in enumerate(srcs):
            open(f"{sys.argv[1]}/file{i}.c", "w").write(s)


main()
