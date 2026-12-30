#!/usr/bin/env python3
"""
Minimal assembler for CCV, driven entirely by the TableGen description.

Operands are positional in TableGen order (outs then ins), which is how the
bit maps name them, so there is no assembly grammar to keep in sync with §3 --
placement comes from the same JSON the encoder does. Tied operands are implicit.

This is deliberately a *second* implementation of the encoding, independent of
the C++ MCCodeEmitter that gen-emitter produces. tools/verify.sh cross-checks
the two, which is the independent-decoder property roadmap F-6 asked for.

A real assembly grammar arrives with -gen-asm-matcher; this exists so the
simulator can be fed text kernels now.

Operands are written even where the instruction never reads them (ADD's rs2,
a one-source op's rs1: O-100). Such a field encodes as zero, which the
decoder requires (F-ILLEGAL otherwise). --raw-unread encodes it as written,
which only ccv-sim's negative tests want.

A value must fit its field (LI-47): a field of n bits takes -2^(n-1) through
2^n - 1, either the field read signed or its bit pattern read unsigned, and
anything else is an error rather than cut to its low n bits (setp.lt.u's
8-bit immediate refuses 0x111, which used to encode 17). --no-range-check
cuts it as before, which only the check's negative control wants.

Usage: ccv-as.py [--raw-unread] [--no-range-check] <ccv.json> <input.s> <output.bin>
"""
import json, re, sys

class AsmError(Exception):
    pass

def load(jsonpath):
    recs = json.load(open(jsonpath))
    insts = {}
    for k, v in recs.items():
        if not (isinstance(v, dict) and "Inst" in v and isinstance(v.get("Size"), int)):
            continue
        if v["Size"] == 0 or "CCVInst" not in v.get("!superclasses", []):
            continue
        ops, tied = [], set()
        for lst in ("OutOperandList", "InOperandList"):
            for a in v[lst]["args"]:
                ops.append(a[1])
        # A tied operand carries the same value as the one it ties to and is
        # never spelled in source; §3's destructive forms require rd == rs0.
        for c in v.get("Constraints", "") .split(","):
            m = re.match(r'\s*\$(\w+)\s*=\s*\$(\w+)', c)
            if m:
                tied.add(m.group(2) if m.group(2) != m.group(1) else m.group(1))
        # An unread operand: one the assembly string never spells and no
        # constraint ties (O-100). Its field must be zero.
        spelled = set(re.findall(r'\$\{?(\w+)', v.get("AsmString", "")))
        alltied = {n for c in re.findall(r'\$(\w+)\s*=\s*\$(\w+)',
                                         v.get("Constraints", "")) for n in c}
        unread = {o for o in ops if o not in spelled and o not in alltied}
        # Each field's width: its bits are the value's bits 0..n-1.
        width = {}
        for b in v["Inst"]:
            if isinstance(b, dict) and b.get("kind") == "varbit":
                width[b["var"]] = max(width.get(b["var"], 0), b["index"] + 1)
        insts[k] = {"size": v["Size"], "bits": v["Inst"], "ops": ops, "tied": tied,
                    "unread": unread, "width": width}
    return insts

RAW_UNREAD = False
RANGE_CHECK = True

def encode(inst, values):
    """Place operand values into the instruction's bit map."""
    if not RAW_UNREAD:
        values = {k: (0 if k in inst["unread"] else v) for k, v in values.items()}
    if RANGE_CHECK:
        for k, v in values.items():
            n = inst["width"].get(k)
            if n and not -(1 << (n - 1)) <= v < (1 << n):
                raise AsmError(f"{k}: {v} does not fit its {n}-bit field "
                               f"({-(1 << (n - 1))} to {(1 << n) - 1})")
    word = 0
    for i, b in enumerate(inst["bits"]):
        if isinstance(b, int):
            word |= b << i
        elif isinstance(b, dict) and b.get("kind") == "varbit":
            v = values.get(b["var"])
            if v is None:
                raise AsmError(f"no value for field '{b['var']}'")
            word |= ((v >> b["index"]) & 1) << i
        elif b is None:
            raise AsmError(f"unassigned bit {i}")
    return word.to_bytes(inst["size"], "little")

# The image's load address, as ccv-sim's -code-base defaults it.
CODE_BASE = 0x1000

REG = re.compile(r'^[Rr](\d+)$')
PREG = re.compile(r'^[Pp](\d+)$')

def parse_operand(tok, symbols, pc, size):
    tok = tok.strip().rstrip(',')
    m = REG.match(tok)
    if m:
        n = int(m.group(1))
        if n > 15:
            raise AsmError(f"R{n}: register fields are 4 bits, R0-R15 only (§1)")
        return n
    m = PREG.match(tok)
    if m:
        return int(m.group(1))
    if tok in symbols:                       # label -> halfword-relative offset
        return (symbols[tok] - (pc + size)) // 2
    # @label is the label's code address: what `call` leaves in its link
    # register and `ret` jumps to, absolute and 32-bit (§3 Format E, v1.8). The
    # image's load address is CODE_BASE, which must match ccv-sim's -code-base:
    # a code address is fixed at link time, which is this (AR-22). @a-@b is
    # the distance between two, which needs no base.
    m = re.match(r'^@(\w+)(?:-@(\w+))?$', tok)
    if m and m.group(1) in symbols and (m.group(2) is None or m.group(2) in symbols):
        if m.group(2):
            return symbols[m.group(1)] - symbols[m.group(2)]
        return CODE_BASE + symbols[m.group(1)]
    try:
        return int(tok, 0)
    except ValueError:
        raise AsmError(f"cannot parse operand '{tok}'")

def assemble(insts, text):
    # Pass 1: sizes and labels.
    lines, pc, symbols = [], 0, {}
    for lineno, raw in enumerate(text.splitlines(), 1):
        line = raw.split('#')[0].split(';')[0].strip()
        if not line:
            continue
        while True:
            m = re.match(r'^([A-Za-z_]\w*):\s*(.*)$', line)
            if not m:
                break
            symbols[m.group(1)] = pc
            line = m.group(2).strip()
        if not line:
            continue
        mnem = line.split()[0]
        if mnem not in insts:
            raise AsmError(f"line {lineno}: unknown instruction '{mnem}'")
        lines.append((lineno, pc, mnem, line[len(mnem):].strip()))
        pc += insts[mnem]["size"]

    # Pass 2: encode.
    out = bytearray()
    for lineno, pc, mnem, rest in lines:
        inst = insts[mnem]
        named = [o for o in inst["ops"] if o not in inst["tied"]]
        toks = [t for t in re.split(r'[,\s]+', rest) if t]
        if len(toks) != len(named):
            raise AsmError(f"line {lineno}: {mnem} takes {len(named)} operand(s) "
                           f"({', '.join(named)}), got {len(toks)}")
        values = {}
        try:
            for name, tok in zip(named, toks):
                values[name] = parse_operand(tok, symbols, pc, inst["size"])
            for t in inst["tied"]:
                # The tie is on the register, which is already placed.
                values.setdefault(t, values.get("rd", 0))
            out += encode(inst, values)
        except AsmError as e:
            raise AsmError(f"line {lineno}: {mnem}: {e}")
    return bytes(out)

def main():
    global RAW_UNREAD, RANGE_CHECK
    args = sys.argv[1:]
    while args and args[0] in ("--raw-unread", "--no-range-check"):
        if args[0] == "--raw-unread":
            RAW_UNREAD = True
        else:
            RANGE_CHECK = False
        args = args[1:]
    if len(args) != 3:
        print("usage: ccv-as.py [--raw-unread] [--no-range-check] <ccv.json> <input.s> <output.bin>",
              file=sys.stderr)
        return 2
    insts = load(args[0])
    try:
        code = assemble(insts, open(args[1]).read())
    except AsmError as e:
        print(f"ccv-as: {e}", file=sys.stderr)
        return 1
    open(args[2], "wb").write(code)
    print(f"  assembled {args[1]}: {len(code)} bytes")
    return 0

if __name__ == "__main__":
    sys.exit(main())
