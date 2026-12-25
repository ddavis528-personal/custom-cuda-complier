# The cut-down compiler front end (AR 609, AR 610)

A performance workload: a small-C-subset compiler to stack bytecode, with
explicit stacks and per-thread source (Daniel, DA 165, through AR 609). It is
single-threaded over a fixed input, has real calls and returns, and uses no
recursion, varargs or libc; its branches come from parsing, not from how the
input is arranged.

- `gen-src.py` writes `src_data.h`: 8 source files of random well-formed
  functions from a fixed seed, printed with only the parentheses precedence
  needs, as module data. `tools/check-frontend.sh` fails if the two differ.
- `frontend.h` is the compiler, shared by the device (`kernel.cu`) and the
  host (`host.c`): a lexer, a symbol hash table (FNV-1a, open addressing)
  over a name arena with scoped undo, an iterative precedence-climbing
  expression parser over an operator and a value stack, a statement parser
  over a frame stack, code generation with constant folding, short-circuit
  `&&` and `||`, forward calls, and break and continue chains. The language
  is described at the top of the file.
- `ref-compile.py` is an independent reference: recursive descent into a
  tree, folding over the tree. It prints what `host.c` prints.

Thread t compiles files t, t+1, ... (mod 8), each into its own 4 KiB of code,
and writes 8 result words a file: code length, tokens, symbols, errors, the
code's FNV-1a, functions, lines and arena bytes.

## Warm region

`compile_all` compiles the first file in a call of its own; the loop over files
2..n is the warm region (FA's F17 (8)). The export runs one thread over 4 files
and finds the boundary as the first record pc where a 1-file run and the
4-file run part, a pc the 1-file run never issues, and writes it to
`launch.txt` as `warm`, with its count of control records (at least 20,000,
or the export fails).

## Checks

`tools/check-frontend.sh`, in the gate:

- `src_data.h` is what `gen-src.py` writes;
- the host and the reference agree byte for byte on every file of 32
  threads x 8 files, and no file is rejected;
- the device agrees with the host byte for byte: 32 threads x 2 files, whose
  lanes parse different sources and diverge, and 1 thread x 4 files.

Its controls, each of which must fail: the reference without constant folding,
and the device compiled with each of F-230's two selection gaps put back.
