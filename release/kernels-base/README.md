# Base twins (PF-73, AR 619 (c))

Each kernel as the compiler built it before PF-73's optimizations
(`ccv-llc -ccv-opt-base`), byte for byte the images of release 6c7179e,
beside the optimized set in `../kernels/`, so the two can be compared.
Inputs a launch.txt loads that are the same in both sets are kept
once, in `../kernels/<kernel>/` (20 files); run a base kernel with its
own kernel.bin and launch.txt and the inputs from there.
