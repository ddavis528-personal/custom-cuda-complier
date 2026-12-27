# If-converted kernels (PF-73 (5)) (`ccv-llc -ccv-if-convert`)

The kernels whose image `-ccv-if-convert` changes, each compiled with it and
its launch checked against the same reference as the default set in
`../kernels/`. The other 41 kernels are the default set's images
byte for byte and are not repeated. Inputs a launch.txt loads that are
the same in both sets are kept once, in `../kernels/<kernel>/` (0
files); run a kernel here with its own kernel.bin and launch.txt and the
inputs from there.

- `coremark-derived`
- `coremark-derived-pl`
- `coremark-derived-pl-fault`
- `coremark-derived-pl-priv`
- `coremark-derived-priv`
- `frontend`
- `pathtrace`
- `pathtrace-prod`
- `pathtrace-prod-mw`
- `pathtrace-spp1`
