# Scheduled top-down before and after allocation (PF-73 (4)) (`ccv-llc -ccv-sched -misched-topdown -ccv-sched-post -misched-postra`)

The kernels whose image `-ccv-sched -misched-topdown -ccv-sched-post -misched-postra` changes, each compiled with it and
its launch checked against the same reference as the default set in
`../kernels/`. The other 0 kernels are the default set's images
byte for byte and are not repeated. Inputs a launch.txt loads that are
the same in both sets are kept once, in `../kernels/<kernel>/` (0
files); run a kernel here with its own kernel.bin and launch.txt and the
inputs from there.

Each kernel.s is left out to keep release/ under its size cap;
`tools/ccv-dis.py` disassembles kernel.bin.

- `coremark-derived`
- `coremark-derived-pl`
- `frontend`
- `pathtrace`
- `pathtrace-prod`
- `pathtrace-prod-mw`
- `pathtrace-spp1`
