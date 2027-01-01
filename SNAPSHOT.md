# Snapshot snapshot-2027-01-01-f695a27

**A generated, read-only snapshot. Do not edit or merge it.** The source
is `ccr-ea1c4e17-tem30u` at `f695a27c217d1469fd09fc2695e357125d4b1fc6`; this branch is rebuilt from source by
`tools/make-release.sh`, and nothing here flows back.

Beyond the source tree at that commit:

- **`build/generated/`:** TableGen's output, including `CCV.json`,
  which `tools/ccv-as.py` assembles from. A build product on the
  development branch.
- **`release/bin/ccv-sim`:** the built functional simulator
  (`ccv-sim.txt` records its system-library dependencies). A pinned
  snapshot commit is how another repository runs it.
- **`release/bench/`:** `tools/bench.py` and both sweeps -- the
  numbers `docs/benchmarks.md` is checked against -- and the
  CoreMark-derived workload's run shapes and callee-saved sweep (AR-20),
  and frame sizes, frame traffic and indexed stores (AR-23, PF-43).
- **`release/asm/`:** every CUDA kernel under `test/`, compiled.
- **`release/kernels/`:** kernels for a consumer without `ccv-llc`
  (TI-30): ccv-as source, the image, the launch as `-poke` lines, and
  the opcodes issued, each launch checked against a reference.
- **`release/kernels-base/`:** the same kernels compiled with every
  PF-73 optimization off (`-ccv-opt-base`), byte for byte the images
  before PF-73, to compare against `kernels/` (AR 619 (c)).
- **`release/kernels-ifcvt/`:** the kernels PF-73 (5)'s if-conversion
  (`-ccv-if-convert`, off by default) changes, compiled with it and each
  checked against its reference, to compare against `kernels/` (AR 647).
  `kernels/` itself builds pathtrace, pathtrace-spp1, pathtrace-prod and
  pathtrace-prod-mw with it on, per kernel (Daniel, FA rev 287), so they
  are not repeated here.
- **`release/kernels-sched-post/`, `release/kernels-sched-tdpost/`:** the five
  heavy benches under PF-73 (4)'s schedules (off by default): after
  allocation (`-ccv-sched-post`), and top-down before and after it; each
  checked against its reference; images without kernel.s (FA rev 280).
  The pathtrace kernels in both are if-converted, as in `kernels/` (CP-147).
  `kernels/` itself builds frontend top-down before and after allocation,
  per kernel (Daniel, DA rev 181; AR 663), so `kernels-sched-tdpost/`
  does not repeat it. The coremark-derived images in
  `kernels-sched-tdpost/` break the reconvergence layout (its LAYOUT.txt;
  CP-154).
- **`release/kernels-sched-tdpost-nt/`:** coremark-derived and
  coremark-derived-pl top-down before and after allocation, without block
  placement's tail duplication (`-tail-dup-placement=false`), which keeps
  their layout whole, for FI to price (CP-154, FA rev 298). `kernels/`
  builds coremark-derived so (AR 669; FI-43), so only the -pl twin is here.
- Each comparison set's `LAYOUT.txt` is `tools/check-layout.py` on its
  compiles (FA rev 298).
- **`release/kernels-occ/`:** workloads launched with enough CTAs to
  fill a core's 32 warp contexts (AR 656, PF-76), as 8 resident CTAs of
  four warps, 128 threads (AR 660): sgemm, transpose, a CTA reduction, a
  5-point stencil, the STREAM triad, a 256-bin histogram (a partial
  histogram a CTA) and the production path tracer over a grid. Every CTA
  takes the same launch words and writes only its own (TI-1058).
  For the MLC (AR 753, DA rev 199), triad-36mib and transpose-n2048
  stream 36 and 32 MiB, past four cores' 8 MiB; sgemm-n768's 6.75 MiB
  lies between a loaded core's 2 MiB of MLC and one alone's 8 MiB.
  Their inputs are `tile` lines in `launch.txt`: a 4,093-word file
  repeated over the array (`ccv-sim -tile`), as raw files would take
  release/ past its cap.
  `launch.txt` says `resident` CTAs and each CTA's warp context; every
  CTA is checked bit for bit and fails without its inputs. `ops.txt` adds `class` lines: operations by
  class over the launch, from `ccv-sim -op-classes` (CP-146), counted in
  lanes after predication, as nvprof's flop_count counts an FMA:

  | Class | Instructions | Operations a lane |
  |---|---|---|
  | fp32/fp16/bf16/fp8-ops | fadd, fsub, fmul | 1 |
  | | ffma | 2 |
  | | dp2 (fp16, bf16) | 4 |
  | | dp4 (e4m3, e5m2) | 8 |
  | int-ops | integer ALU, setp, packing | 1 |
  | | madlo, madhi, mad.acc | 2 |
  | | dp4 (int8), dp4.acc | 8 |
  | fp-other | fmin, fmax, fneg, fabs, float setp | 1 |
  | sfu | rcp (f32, u32), rsqrt, sqrt, sin, cos, ex2, lg2 | 1 |
  | thread-instrs | every instruction | 1 |

  The format is the narrowest operand width (16 bits: fp16, or bf16 by the
  format bit). Loads, stores, moves, sel, conversions, branches and atomics
  are in no class but thread-instrs; an op's class follows the unit that
  executes it (AR 659). The ISA has no FP64, so fp64-ops is 0.
- **`release/verify.log`:** the gate.

| | |
|---|---|
| Source | `ccr-ea1c4e17-tem30u` @ `f695a27c217d1469fd09fc2695e357125d4b1fc6` |
| Built | 2027-01-01 (UTC) |
| Gate | `tools/verify.sh`: VERIFY: PASS |
| clang | Ubuntu clang version 18.1.3 (1ubuntu1) |
| LLVM | 18.1.3 |
| Platform | x86_64, ldd (Ubuntu GLIBC 2.39-0ubuntu8.12) 2.39 |
| Kernels not compiled at default parameters | test/cuda/barcount.cu test/cuda/colwalk.cu test/cuda/fp4.cu test/cuda/fp8.cu |

## Manifest of release/

```
50713ca88381ab473cca80f2a98e2b7d13238a48ef31741b563cb0e3cf1e5dc6  release/asm/bench-cta-reduce-grid.s
294439a9b87a379e31adb097a30725960bec451563bf5503b9805e90ab18dd65  release/asm/bench-dot.s
3e6602d227999e60a570b7b6c308f79fefa9beacb5dadcad4b0d5fb610ef708d  release/asm/bench-histogram.s
2a43f8cb2e577417d0c931dd9b83f57dfbd9eb9d9689637b740335c7a83cf40c  release/asm/bench-reduce.s
413d1cffaba16e2f06f46d7acd0da105f577de1327c396f50e5e34ebf9a62e0b  release/asm/bench-saxpy.s
41f2ad46af5fe5dd108fec2468f834bc6bd97eb0cd640414118f75a1019309f5  release/asm/bench-stencil.s
f4ea60e94acb0e976a5e996d53d36d1d85e1bc97e1ecf29d0258ebb74bc56b97  release/asm/bench-transpose.s
82d8487085798a8e18c233a4d3c8cd72f08e2732e2450d9f2d89d8ed741b9bcd  release/asm/bench-triad.s
5653324eec83cb1f15c2f770b5e5941bd3994005cc0d9fcd89f3ff4c46366b31  release/asm/bench-vadd.s
dadbeb7a6e3fad475b2251fd6476dc5c768616c2ff951c7e73bcf0c69dd8243f  release/asm/bench-vadd16.s
ec3abb2505a94d648010929740927ff0e3b2f7de0a3f1f804d18312ce74f279f  release/asm/bench-vadd16_loop.s
eb7acf6adfe60dfd053c483ccba1a60e99dbe74aea2e914919fd3e640fc583c8  release/asm/bench-vadd_loop.s
dcc86e7680aba14bce1249faa2d2a9beb694740b032a9f3d5042d02952615ca0  release/asm/cuda-argorder.s
7c6d3bd65300cb6571a100aaf89c6e0c8b60625b83c6e08e9fa48e6636e7385f  release/asm/cuda-atomics.s
3e278e689f9ed46955d2f48ebdbd732b347bd2ddc1e7681b4780de55343992be  release/asm/cuda-bytes.s
f63ed4c13737179956d33784cf135b50febc4dd7b7e4e3097a58502d162c1475  release/asm/cuda-byval.s
082d82ef29733970ec18febccb9b9c3085ec0dd7d73ed3a9cc6a834f8cd98a76  release/asm/cuda-calls.s
96f21365a21c201c80965faf73dc2ec7ed5b06e8a9e3c62dbce23e347fcd3b5b  release/asm/cuda-cseoff.s
115b5218f0dd2f8fff3a39e03d92cbc26213a3a90e25315fd088835b381c6901  release/asm/cuda-cta-reduce.s
755905dd092c1ddfd8e828ea19bdacc2d8553364ef5e95d763f6538cc05ffbd2  release/asm/cuda-divconst.s
d4ef0481ba0b20e071f334d65d9733f030d3dec4b595e1f4fbc832eeb59070cd  release/asm/cuda-dp4.s
d833c78e37fa4e096c869f601bff1e70a88d2fc6bfc12878df58b520b5f1cab2  release/asm/cuda-frame-escape.s
f2b86d6cbcf8fcbe5a78c096eb11b0e8292ceaa357ed17f42cc607ba91b4c68b  release/asm/cuda-fused.s
782509c5a90c15fed19fd022d5c5b09da6dd5f8781b6e87d98e3833eeb8f5812  release/asm/cuda-gemv.s
3eedd87535c401798a48eb4938e137930ed0c019175d9ab602d3fe351583a656  release/asm/cuda-gemv8.s
558d2acbe66640493135538b7882bd278574c30cb6b02f0cd9bf171437cd813b  release/asm/cuda-globals.s
4a53b0bf1b4a4f4e83052e231f980840c664e6f0c813229323413131af06b2b1  release/asm/cuda-hash64.s
a8dcd1278e2d2742cbd46b925977cff7c1e00024704f8802e329e93b1f6c05cd  release/asm/cuda-igemm.s
25c290f21aadf499689b4b14f6ca63d61859bcbb4f85e0151f2ec4bcb5023947  release/asm/cuda-int64.s
63578afb74d9176069112d64bb66fd3364e98666451f78ce345b2c36ce18185b  release/asm/cuda-m0.s
efb8e34a2f0058bc36d27964ce886504eb99d476fed17ebea0baa347270c4682  release/asm/cuda-privbase.s
9c49a085ae9bea9bcc8200f376837158be257c103ca69d30099fea36ffe12555  release/asm/cuda-ptrlist.s
94f974755441de99b2808b6da5db787111a2f3cca9ee784111a82401fe2f7ad0  release/asm/cuda-ptrmem.s
8455d67f6c55e832b580fa356f0399c8e743ffb7a4d295c79620f7cf70757a8d  release/asm/cuda-reduce.s
e84cdb03d5ac5e5da2a984af437fb46bdde2237bd8952ce77c588a4806cbfeaa  release/asm/cuda-scatter.s
1652e5469a9ced5068773059d4cc807530e7114f58ade9e231a7a92183f81ec7  release/asm/cuda-sfu.s
e4e8ea068123a75f335fef2ae9455bc981c885ffe0a8f06b0b9d66d9a148f6b9  release/asm/cuda-sgemm.s
1586d1aa04689cebbd632f59aaa8ab5d5efc07bd9959d0e782c627f2a2cee323  release/asm/cuda-spinwait.s
d7dc04688950f1bb2f575e33f25058926be8f60fc8fbea3fde8fd5ff11f2e4a3  release/asm/cuda-spinwarp.s
60e1d95bbcb8713aea7426c393176d89e60399f7f20a5f94f6a45ebd27aae2e6  release/asm/cuda-transpose32.s
6a7ea481dc0db15b9b717be437b00933271727bb4544aa54fe28d7354559894c  release/asm/cuda-vadd-aligned.s
fbe2d4fff6222ca9a081338ac3a6829a3d9a225b81e5f403b4e8e7d6e72edd90  release/asm/cuda-vadd.s
7565a4ab84c65976eaad90ab4612aa1e4d79e9430e52039daca64b021a8ab076  release/bench/bench.json
c080470905b9beac1d77af56f45a59f061add29196be99d9bc5694b7976b2a4a  release/bench/bench.txt
197b4933078d8b7cdfab81ff6ca94de1e1d36a109b770cb000167f08ab1bf228  release/bench/sweep-coremark.txt
7581f87215a7f3147414176e7594d304aed78977e3610ac7e66ee1d5730ffff3  release/bench/sweep-decode.txt
d4d94f4529c303582c787a2b043f852e54c6fb5c69ec0cdd66879e0fd7d2ba84  release/bench/sweep-frames.txt
74e283cf15688b3b2f0ee10ab7f057e01a0e019569c7bedadeaf110894378903  release/bench/sweep-tiles.txt
4e94c34afcfdddbe7dd90a0b5793b72ce24b7c126320c718b745ee18784c943f  release/bin/ccv-sim
9a930842ef8ed6b9e7e958e78980e2c62cb50ab322ea9a83de83c3092dd2fc8e  release/bin/ccv-sim.txt
ad9fd86b290d62af1669e17e58dd65ad8951bc3bc9049c227a955c25277ade4b  release/kernels-base/README.md
d301b4f165621672dacbd944c50404b3ec7e659b7499d3339b5dc50c40cec1b0  release/kernels-base/barphase/kernel.bin
c3c6b2af895795ee191608d115e7883673a5a73d1d5194549da9c85df92cc7e4  release/kernels-base/barphase/kernel.s
bba1713fcb75c73e94204837f13ea41e6377aaea8596fd2a1f00a4270b6b4430  release/kernels-base/barphase/launch.txt
0c4dc715889ac2a5ecf0e31f606e2b777fb20a3b4ef0fbeaaf8fa826a6b50754  release/kernels-base/barphase/ops.txt
8319cbeec361b71583b1860e17bc8ef1fe7e23ae343454b010034411c78600be  release/kernels-base/barwait-unarrived/kernel.bin
07ff639f3fa58be891545da0b5d8bf7603c75779d591261d6fbaa4d215e96e89  release/kernels-base/barwait-unarrived/kernel.s
e3ea5b49e2a10c6b09cc1094c4e6acea8104b368edd25c8f0a5857cf53cca0c0  release/kernels-base/barwait-unarrived/launch.txt
79975263267d0dbe4730d6b6e08a008837c8cc8eace0d7db46e71f91a29f1b42  release/kernels-base/barwait-unarrived/ops.txt
58a4aa3c9d4983100454c8f4081bb3ee3f640ca770b546cdc1bbe2adfd416e98  release/kernels-base/colwalk-p128b/kernel.bin
de4015fe6e193c21841ac71f5a9c6dc49a7bde850fd30d7bce9f198863897d69  release/kernels-base/colwalk-p128b/kernel.s
66dd47d45b6cd32453bc16094d90e1925d1146af36743239e5db4f0e15c6661c  release/kernels-base/colwalk-p128b/launch.txt
05dcefc233d617d0b245114a521b76da5f2e464ab975959fc30cfa41ad0bd598  release/kernels-base/colwalk-p128b/ops.txt
18bf90cfebb6c2d2dba92d0959cd4260b6913b2aa0318816983c1964ff3b4b30  release/kernels-base/colwalk-p16k/kernel.bin
7eb2bbde903ca71b47d5807ba29316cbad4eb213c3e8544a859084db9125d2fe  release/kernels-base/colwalk-p16k/kernel.s
24d71b910966a85e26eecde2a7b63e3bbb525283ecd869a2ffa41d1fc9a5fcab  release/kernels-base/colwalk-p16k/launch.txt
0d4a62726fa2b7c0bd2d311199acaf8279aa372ff2d683f36ea75eb01c0e78b8  release/kernels-base/colwalk-p16k/ops.txt
89f3b5ab2d5b5a11a3a6f713f7950d64bb31176cc95f3b8d83ce5c7fcef3aa1c  release/kernels-base/colwalk-p1k/kernel.bin
4d5e9d95493e16227ed422676476b8a16d9a6d71f809bb0988ed7301735fb2d4  release/kernels-base/colwalk-p1k/kernel.s
b54569993cb9334eba542c7384fb6ad93792f8caac22c383ce13ca4952d28acf  release/kernels-base/colwalk-p1k/launch.txt
a0602a19d4e78cd97d3059332b3741799a71218d25005abc9b3ef0abed5cb2c0  release/kernels-base/colwalk-p1k/ops.txt
2178b6538611a59f434eb9513062de3360e3fb844ff71ae78a540a644325ebae  release/kernels-base/colwalk-p2k/kernel.bin
047abbe0e74618eec96af047ab080429487fbde079c954debde2a39ee2332812  release/kernels-base/colwalk-p2k/kernel.s
0b4fb5e4849aa0c5296790284a51424d8b9203dc7b06ddf16bd36885ba9abeba  release/kernels-base/colwalk-p2k/launch.txt
1c35018561901cda5aa837962348fa6e5000cf76034fb9142fde05f4337c310f  release/kernels-base/colwalk-p2k/ops.txt
2d064bdd8f2a2b8d1fa0f06cf54458009cc12758c694650d3fcec324eead8eb3  release/kernels-base/colwalk-p32k/kernel.bin
b8a8f84c1fd207d8f9871000df2b4e1d37a502978ddbe40f2896676eb1d92055  release/kernels-base/colwalk-p32k/kernel.s
03a3df721e4583b3c52b3add859c727dc2025dbe2d7d71030df9ebb790791a87  release/kernels-base/colwalk-p32k/launch.txt
176ca6343be0a4d3103cf95b5b62660d904bb101753eb049b7a129fa011b91e3  release/kernels-base/colwalk-p32k/ops.txt
ee29d6256a407ba825dd62bfd6f28c782c06346376bfd1c72161969a42848668  release/kernels-base/colwalk-p4k/kernel.bin
425567e93534def3ca2ae9008a0e2cc8897a410370acba5457b51d6db29a0bc5  release/kernels-base/colwalk-p4k/kernel.s
ffc67054020bf0837d0fc178dcf08e1b65c9f5d719db11be444a2022bb3fb5b7  release/kernels-base/colwalk-p4k/launch.txt
e80496ea255e61e6ee43bdda91fccee6ed65cfc54cf591744705891ae60be3eb  release/kernels-base/colwalk-p4k/ops.txt
d23781ff3aee140b799a50637976539175a216216d541877d62a25ac06eed333  release/kernels-base/colwalk-p8k/kernel.bin
2ac91c4288caf92216a78815f96091f0bf4c24a7518324de98bc9611f73d1d27  release/kernels-base/colwalk-p8k/kernel.s
548d3b361de1af184230674ee210e3aadb780c5406822b2788b798bb93d2176c  release/kernels-base/colwalk-p8k/launch.txt
48241b5bc4752f90dbc9fe0ea1831d5944c597c1ac85293e5f32aaeca077e0e4  release/kernels-base/colwalk-p8k/ops.txt
d584ca102a553ee5a3452ebdf1951274a449183b47274927d2da3706fa49a372  release/kernels-base/coremark-derived-pl-fault/fault.txt
c177f4c25f352c89be4ae42d56273f7fbfec9f296f826c7add1f819d0bc5236d  release/kernels-base/coremark-derived-pl-fault/kernel.bin
2caa7d2ddc329c6c0a3a492b1057a8c4946d1e0f0bc940db49709be615aa943d  release/kernels-base/coremark-derived-pl-fault/kernel.s
9bdc7553da61588fcb3e95824d380d0a924af1e9f9ed59d7254b56b2dc35d254  release/kernels-base/coremark-derived-pl-fault/launch.txt
3ec22a8a31d14191817820a176d8ddbed265a4cfe22121fb422a1735f38becd2  release/kernels-base/coremark-derived-pl-priv/kernel.bin
d46f0b291cf9dbe154f1b74bc1c0d12b1ebf0659e04672dbeef17ec0bdc80966  release/kernels-base/coremark-derived-pl-priv/kernel.s
3bc5f6cd656faca3d5e3d3f18e2c47bd1ef3dd438742a1e2a9e20ea011df1d7b  release/kernels-base/coremark-derived-pl-priv/launch.txt
613a8cb52ed2230f9d5c605dc42fbe5d2c5a39d2870098532aa31afdb2919d93  release/kernels-base/coremark-derived-pl-priv/ops.txt
751b112c32a13b99190c364ba7ffeae99780d5290d2839d73f2a00cf3872b6ca  release/kernels-base/coremark-derived-pl/kernel.bin
0588ec1a90fc7bfc1afebd903354c836eb7a878a58b520f50d5f504cba918992  release/kernels-base/coremark-derived-pl/kernel.s
59ce4b8a66ba8b389c94e681ff6bee65a0172a0d26a9f55bb28222c81a0e1380  release/kernels-base/coremark-derived-pl/launch.txt
801b56003afc0958c6079f000a6633f08947b081f77421dd04b4fda0b739e748  release/kernels-base/coremark-derived-pl/ops.txt
9850c144d7649057809ff2ba721e5207a0c82721dde0b1f8a6e7622eb2eb268e  release/kernels-base/coremark-derived-priv/kernel.bin
28c1855683f5ff233a5ee9715a49d0579b2280299c5eba5ba32ec7a494f1d75e  release/kernels-base/coremark-derived-priv/kernel.s
5b6f7d187c454d91be5c8be44e8f2ea58b3e55e6b5a80772cc7a412cf37f72b7  release/kernels-base/coremark-derived-priv/launch.txt
6820b9dd274b7a9fb9f1249988fa00e767463943e866cc7ac6a3d2f16f08f06f  release/kernels-base/coremark-derived-priv/ops.txt
534da6d75de0a48f33bc3ff5a326bebcf55c42e46fccdbed76b542aaa2e007d3  release/kernels-base/coremark-derived/kernel.bin
21c927fd3f6b69b79f6cc491d6af52ac7fccbfd57b5f7be97896723dfef4fe98  release/kernels-base/coremark-derived/kernel.s
5f60d940c5179471208d0c410b2d60cab8fc30635a55b78aa88a3bc660026cb7  release/kernels-base/coremark-derived/launch.txt
a884681781bc03c6bc535c0c82b300a7ce61464a1a7e73772a14d77939b8e705  release/kernels-base/coremark-derived/ops.txt
c729bddbc43d3f5a3c72278e1b826566f9087ba9780598b25c9f0f7128d8060a  release/kernels-base/cta-reduce-128/kernel.bin
3b4df99042ebbe117fbe57cd853ea3c2db82bd9eaf9e7e489d88610c17d5171a  release/kernels-base/cta-reduce-128/kernel.s
6e255a7714c3eca4bf634c45d1a57aa98eabc56cd99991c61728f073629ad059  release/kernels-base/cta-reduce-128/launch.txt
b949d7719988d01ec77b9b7fedd586ede8ec7aa93e7a0b2b9ab204d485db7a4e  release/kernels-base/cta-reduce-128/ops.txt
0670db05f784b364fd2d5179b1b84b73bd5665c81168abf7bcd39427f49c5d54  release/kernels-base/frontend/kernel.bin
eb3d413a8b55ccecef627406d8a26162f2d1b190ea17c779829a407625fcf6ad  release/kernels-base/frontend/kernel.s
2eb44c2e6e784c0dc77045c99ccf2cf5650f8d8375ed0b69469c9121971cf616  release/kernels-base/frontend/launch.txt
7f174721a13a3e2239d4e0b01a571f96c6e62aa420452ca101267967531f90b6  release/kernels-base/frontend/ops.txt
69ca6aba4661cbc9ac303967c7f4a8f8f4bc04126299f6c8deeaf836ffe57fc3  release/kernels-base/gemv-128/kernel.bin
ab9f9642766f7ccb5b51192f8078071bba71e692610ea5fddfed0cfd53cc8fd0  release/kernels-base/gemv-128/kernel.s
a7ff9e0b0a13fbd897885f50e5b3483794a198b5f67cdaa7f5d18415017d2810  release/kernels-base/gemv-128/launch.txt
264ef14343f58307744a4b20b299bbd927cbc5bef1c643a39dd5e9738fa48e0c  release/kernels-base/gemv-128/ops.txt
69ca6aba4661cbc9ac303967c7f4a8f8f4bc04126299f6c8deeaf836ffe57fc3  release/kernels-base/gemv-k128/kernel.bin
211fe910cc1f5d20c2e7ad111c4908af12edd3313217ef5bbc48bffa9ea3de8c  release/kernels-base/gemv-k128/kernel.s
eeff712085b9ca5313f42c8dd6d0c7f1e46436a44a5b931820c81485789dcb94  release/kernels-base/gemv-k128/launch.txt
ddf6275506ab7807d0313abcafc7438914aa71bfa9c42c547807a0c0eb6ed86e  release/kernels-base/gemv-k128/ops.txt
69ca6aba4661cbc9ac303967c7f4a8f8f4bc04126299f6c8deeaf836ffe57fc3  release/kernels-base/gemv-k2048/kernel.bin
7620d1ab338bb708bed9e4e8a3eda68c05a2b00148375fe861d3739d584544e1  release/kernels-base/gemv-k2048/kernel.s
669f5f365172ef58a2bc942102d193c7f5a066d47641fb48f082f2d2415eb38e  release/kernels-base/gemv-k2048/launch.txt
6e7d9899d1f5eb4c2b3dcbb04faaea26aa0381d67a18d5a60e0240ce5e76fb59  release/kernels-base/gemv-k2048/ops.txt
69ca6aba4661cbc9ac303967c7f4a8f8f4bc04126299f6c8deeaf836ffe57fc3  release/kernels-base/gemv-k512/kernel.bin
e66e83e804416382a57e5af481b26684ca1f4d96eaeff81bc1b67e4d428a3881  release/kernels-base/gemv-k512/kernel.s
9ff49cd2adbfbaa5cf7a99c57db5e5bbcf1b99ec576fd99133bd228b35d7fe62  release/kernels-base/gemv-k512/launch.txt
d41ced1a3343812d14266e967084bd20179419273a17fa26f788c9508ba39d69  release/kernels-base/gemv-k512/ops.txt
3026a0e24915f72d0b712fb6db510c3eea6a349c68d537704512be4dde0a1bec  release/kernels-base/layernorm-128/kernel.bin
3467d1ea9f086765622cf4b2aba4205d8781a27bab92f02bdcbd5896bcdd45ad  release/kernels-base/layernorm-128/kernel.s
8c9c0eee7a936ddd14365c6a5bcfd106db3778dbe0d4c6a76878abe2997db4a1  release/kernels-base/layernorm-128/launch.txt
fa62e2a18a2bd9e70c96344924e34c5beab409edbd5ae4cff5633d8f395906f7  release/kernels-base/layernorm-128/ops.txt
e902e44c52d4634b85a80d475481175d926cb81f0dd53e6ea88a02310755baab  release/kernels-base/layernorm/kernel.bin
e8c61375433f6e30d0b4fc1a9dbf426197be9dec715b88b2a1ec541f5ff91803  release/kernels-base/layernorm/kernel.s
36898a9c65bab5f5125f8fac38922b4f7bed06d0c0a992ab1e57a1673a48de5e  release/kernels-base/layernorm/launch.txt
8be4de0c8320086709d5cfe8b2ad0cf39abdecbfe215d30603382efb3399b411  release/kernels-base/layernorm/ops.txt
08122d87c271d6b6b3c4e80f0b83cf5f8b2220019f93cb8a61301632c8bc5d12  release/kernels-base/m0bar1024/grid-spec.json
b2cc2b56b50ba475cab66632bb74a50f6d4fe4878f2a9a32723cdaae404686b3  release/kernels-base/m0bar1024/kernel.bin
a5616236c48937deb4a95164fc26206f161b6a06634f443a1534a77b935e9ecd  release/kernels-base/m0bar1024/kernel.o
34289f126470cd1eeca62d8cd98909dbf229d00ab149b858f09c2565819c7523  release/kernels-base/m0bar1024/kernel.s
e32b5a6b90231a7781a0160d73d77839c77e7754dd5b76731531b968affbe5bf  release/kernels-base/m0bar1024/launch.txt
c60051cb86674897a0d7524efbe7a4f95e1729162d674cb3bbd78d72645d8de4  release/kernels-base/m0bar16/grid-spec.json
4238b80a8ac02f928c656a112f36315f7ec13252c2d531665ce2902d2c2d3a6f  release/kernels-base/m0bar16/kernel.bin
50b0f0542887e42f39d2ed23c6ea52c9dd66147ae7f038652579d614333a7220  release/kernels-base/m0bar16/kernel.o
8823c396baa40f1475a0e860aafa9e917b261d5e9cd0c958c5e9edc726168333  release/kernels-base/m0bar16/kernel.s
8cd0e65082daae3f76d45d699a1583df37f5cc761dfca596a84466f4be1549d4  release/kernels-base/m0bar16/launch.txt
b34b4b03405a6e90e10d74b6f3cd944a2451477f02a3b35a913a38b9a83423bb  release/kernels-base/m0dirty/grid-spec.json
d95d913169b702a7dd3b031b3998a922b0182d4beaa23e9dde38f9bd175f73dd  release/kernels-base/m0dirty/kernel.bin
74eb8fa0641bfcd939693b950f38288b4eb2beb9968f67dfcff9a097a31f0e3e  release/kernels-base/m0dirty/kernel.o
80497808c98048e680760c1cd651737e09234e999127c3c3a3735b9b70d2eeeb  release/kernels-base/m0dirty/kernel.s
34ebabae4cc06dce1d0860b1983fa96b024fe6b7b6d3dc9e2929a7ecbe78107b  release/kernels-base/m0dirty/launch.txt
8533d92b17b2f0ce28d9f18fae616b0ec2ae122fcd07e055f917373fd0f520ed  release/kernels-base/m0fault/grid-spec.json
cdabf73f6f43126b8c92b3cf6087bd0eedfc29b6690a8c78b9e4720d7e9f8057  release/kernels-base/m0fault/kernel.bin
db1f9e46285952d7190b86654233cf2c607d5db0073578753b702d6b40574330  release/kernels-base/m0fault/kernel.o
743d2121cc6eda13b4dc0d01218750dd7efcb5a878b181eca4eb6d51763d522f  release/kernels-base/m0fault/kernel.s
103dfdda2fad977908f0cda41117204d20b1bb94221dd209a420a00081dd5854  release/kernels-base/m0fault/launch.txt
3e3740f00d967c7cde45ec600d100e9edcfbc13d6a31c8e161caeece3f5d0448  release/kernels-base/m0last/grid-spec.json
c88637f2a12a5c6173bedc3b80613c5ca08e2b49ff5e7f6161d2b5b555f040c2  release/kernels-base/m0last/kernel.bin
2bbecd00e1b0b098377d3ebbf218c04bf115e3e45504bac09b4a0fc5bb57f88e  release/kernels-base/m0last/kernel.o
1378026865784db0d325ffcb73aa3099f40abe1b896e32c4a8f887fa9064e825  release/kernels-base/m0last/kernel.s
808d03dbfe341413cac6f22daa5115121cec7eeebdc36b5b78605950de0778fd  release/kernels-base/m0last/launch.txt
5617ee8f6939bb7c73720b4e4553d647aaba4647f734b27c9c8065ea8fe49a50  release/kernels-base/m0spm/grid-spec.json
a2bff01e354982f7258a79cc86f97074a2052790554a947031b38359fa258c86  release/kernels-base/m0spm/kernel.bin
d32b8541b6be6eeb3bec0ab6284e50d7d1d0c920b407cca81d0fe4a50821eef6  release/kernels-base/m0spm/kernel.o
667498c14ecbe2159c7b427f9509363e6833b5410db8367ca33691344f2e7909  release/kernels-base/m0spm/kernel.s
8310e983486e2a8882e26e009c8cc421c13da20decd3d887df2978e0bd84ae06  release/kernels-base/m0spm/launch.txt
fe1a1275e417ac769307ad6db2346a57e756de2527161cbfe0e19c96e848ddea  release/kernels-base/m0spm128/grid-spec.json
e8488d2a08c570cfac4bb4dd1f450722146bbc41ce81fc123fa15f34c634122c  release/kernels-base/m0spm128/kernel.bin
fe62f86b95cf538c4d0a64da189da2dc05bf0a9bbbac84387ae3e038a4537a3a  release/kernels-base/m0spm128/kernel.o
f3702b9ec6b6647dce36bc5405271d06864aeca4a58b6a89287a0bb40539ae78  release/kernels-base/m0spm128/kernel.s
03d92323a4925116f40af0c3493d4338331ce73c00716f0b9785314bc12272ad  release/kernels-base/m0spm128/launch.txt
37cec4787c35ad4ee2d42687d003ac6139f3c70edea76558225fa487b851ddf2  release/kernels-base/pathtrace-prod-mw/kernel.bin
9c22a6204687989b362eb26d01d015b7fa0617c76912ff3269c622196c7c5563  release/kernels-base/pathtrace-prod-mw/kernel.s
26491923ad6c527e74615ccb5286029d96229a97746a46debf2ce7341b2e7a56  release/kernels-base/pathtrace-prod-mw/launch.txt
cf415fcfc52ca33f2190fdc67a84f50214f5c49ebd8e89ece4fec6e5282c06b0  release/kernels-base/pathtrace-prod-mw/ops.txt
37cec4787c35ad4ee2d42687d003ac6139f3c70edea76558225fa487b851ddf2  release/kernels-base/pathtrace-prod/kernel.bin
ec1e43b8d4c74d20f189e4cd61c096d45a16575d9698cea1d8d3a828b2d29b9e  release/kernels-base/pathtrace-prod/kernel.s
720bc83fff9198b782e6eed2cc21b16b0d6eda25c73b4a15784ec5020ea4aa28  release/kernels-base/pathtrace-prod/launch.txt
6761b5aa312f47c07e01f9685dda232228890ca390f2148ef8a54e549735fc39  release/kernels-base/pathtrace-prod/ops.txt
279c33c759f84857911022f601540e5d0a5908f2cb6911c098ca028dd98ab0ad  release/kernels-base/pathtrace-spp1/kernel.bin
a700f39813bae71d0d1eedc245459bb666923ee8eb4d0cb853268a73305d9965  release/kernels-base/pathtrace-spp1/kernel.s
3345140e428bc707f6973f6c399eb1007eb793f7cfe1573e22f5356a3d27ad6e  release/kernels-base/pathtrace-spp1/launch.txt
7d7f4476f0dcfd39b2069a2b495d78d5363a3a258e63d38231d7aa0559661978  release/kernels-base/pathtrace-spp1/ops.txt
279c33c759f84857911022f601540e5d0a5908f2cb6911c098ca028dd98ab0ad  release/kernels-base/pathtrace/kernel.bin
8adb129c7deed5ee1795c264028ace5e918f88019d770ad0aa976a9cf0f6ffe2  release/kernels-base/pathtrace/kernel.s
970536cbf5bae33af72a3269040d757a0e93037a14d41cc06b11ab11c3b153a6  release/kernels-base/pathtrace/launch.txt
6047bf59fbc778b092f9bee8e81fb6e8d4e10742c80aec3594ab6a3eb411c48d  release/kernels-base/pathtrace/ops.txt
ea24d9bc80fc1d00dfa98f09e19692601e5f193fa85d8d813f869c3edbfa06c3  release/kernels-base/rope-diverged-128/kernel.bin
b88ac1d3d851844e69a90fbce443011eed3b21c8810dea3eecf33e5af8e1187e  release/kernels-base/rope-diverged-128/kernel.s
cd6e4dd7ad4b66dec0f8fe36db37284e23f73b7fcddc276bc1b5d23abc6e8db6  release/kernels-base/rope-diverged-128/launch.txt
f2fc80b20d64d2ce37d1bf19c663350f7294260db879ad244e43c955ee23131b  release/kernels-base/rope-diverged-128/ops.txt
ea24d9bc80fc1d00dfa98f09e19692601e5f193fa85d8d813f869c3edbfa06c3  release/kernels-base/rope-diverged/kernel.bin
cb776fc6dc5b28e2a0f2aceadc24995ebabbef4b21c1c9b01840651d86d06295  release/kernels-base/rope-diverged/kernel.s
5c7b34b124a0c4cf54d459358ba893ee7472a4b6b1a521405c81e48b6bec383c  release/kernels-base/rope-diverged/launch.txt
009e0820430329d6043d0314e7cbeb6c80067c3386f42aedffba9d1aaf01d728  release/kernels-base/rope-diverged/ops.txt
ea24d9bc80fc1d00dfa98f09e19692601e5f193fa85d8d813f869c3edbfa06c3  release/kernels-base/rope/kernel.bin
984be60840edca61f40a6139855956188c702ededeb1c43d53045606744d98ea  release/kernels-base/rope/kernel.s
8cc99d296e8699770bef9fc2a9b899f583938e2982011d053cac96ab08ba2e5c  release/kernels-base/rope/launch.txt
1fd038c15e2c80787853fb2af63019b6d6fa9e86459b373fee9974181eb0c477  release/kernels-base/rope/ops.txt
4fd2a09d9644b267c560adb14c3d76924cd2066f9cd223d7959c1cb55d1aeb7a  release/kernels-base/sgemm-128/kernel.bin
ff9321b06c95462008db635a8734d51a89cd399f3f474cd5611ede408f6d7802  release/kernels-base/sgemm-128/kernel.s
4662f80b4969cb7599132d0c60367075df404af58de8bb4c17a977e367b0e148  release/kernels-base/sgemm-128/launch.txt
d5287cba2663923e9e691d8c5a28bcd52dec7fd2b82c15f3874e18b8ed842443  release/kernels-base/sgemm-128/ops.txt
a901837266c1051d16c0fe16783d52f3a235872b20e47ce39e6aad366d8ce84f  release/kernels-base/sgemm-n256/kernel.bin
5de8ef5676167f45cbf63150eb0740b39331397aac8e0d28a7b803af58c336b3  release/kernels-base/sgemm-n256/kernel.s
ce9d595be9d481126f80c85813d9cb445e008a1696ea4c6f171d4cdf418ee660  release/kernels-base/sgemm-n256/launch.txt
ac4c0a8f2392dc1997a082c6a0aaf9f30418add66ceb27206d099152fdfffe09  release/kernels-base/sgemm-n256/ops.txt
a901837266c1051d16c0fe16783d52f3a235872b20e47ce39e6aad366d8ce84f  release/kernels-base/sgemm-n512/kernel.bin
41d72d481b8ddaba2ebdde9a4d2a9587ee15ef0bfef882eb608050856703e2f4  release/kernels-base/sgemm-n512/kernel.s
7b62a74c5973151b312423412d62ec445805c02736d8641ec35b2773523f937a  release/kernels-base/sgemm-n512/launch.txt
df00d8c7a129b7db0a67f3f7cf6cf29b7e523662c939ca39eab16d592991bcc3  release/kernels-base/sgemm-n512/ops.txt
186317e44c98255bfa21ad4d6ccb081056930ab109d6f74306cc5669805b237f  release/kernels-base/spinwarp/kernel.bin
1a28b0c608b0c2b797d2b17ebae5a9e5b68bfe1bf6015ada28ace44b91b4ce0e  release/kernels-base/spinwarp/kernel.s
11818295866182d12971fd6b0947eb3d0eeddd640621f061519f00e8d2270336  release/kernels-base/spinwarp/launch.txt
e5d00aeb8a5a7b7a5fb68cec5a1d1a5e555f8e75bdb63f1c0ea34b44a551de86  release/kernels-base/spinwarp/ops.txt
70ffd3f3d83606f70711b72411e289e07b887c47a948bf7c4ab1ee5e0492a4dd  release/kernels-base/syu_barcount1/kernel.bin
4ae1e55047d596d69f1499997f09dc13e92258e53e2164110a796920f45f3b96  release/kernels-base/syu_barcount1/kernel.s
bb7be41bfb8a2efcdb03afb0dfd607c6deb802ee75676cc2d3be83e19c500022  release/kernels-base/syu_barcount1/launch.txt
3254415226c7078b476b71e102f0e393ca654da427a04b2ec5c34e69af68f791  release/kernels-base/syu_barcount1/ops.txt
6de1d023c55c4d59ec8b8ea62bb16afb1355ff773485be5ff9816d545952687d  release/kernels-base/syu_initover/kernel.bin
c9ea2ef8f8bcfac7e006de094a08e24a558dfcb500796d50747d58f6e5a06801  release/kernels-base/syu_initover/kernel.s
3c6f7cbe2ceec17f720a39ddc2477a7c9c39f85e4fcd1fa6eeb8e496731faf18  release/kernels-base/syu_initover/launch.txt
615cfd1f7d3128b24d1ca56167cb851a89adf61a159097fbc48813da3c322313  release/kernels-base/syu_initover/ops.txt
482a514cf36607a0a73cf4bb1644bb03169132b727aef6f74564c656a4f416ae  release/kernels-base/syu_partexit/kernel.bin
507e368d5444f9aa58618363d300a528f03a148c00fed3c493fe1d5aca9a355c  release/kernels-base/syu_partexit/kernel.s
bbbad5385a0c75b2e1a61fb678d4db31b096deac570248d9d6aeb0afff6144e0  release/kernels-base/syu_partexit/launch.txt
1316c3f2bc7321198564fb347b918f0bf525964bd7cf325c15583fbc638aee6b  release/kernels-base/syu_partexit/ops.txt
4098eb3cd9b434bc60baccca91144f48a497f85de33800a21365bd89c5a3c5bb  release/kernels-base/transpose-128/kernel.bin
cb58bbb91bfdcbf76393122b9d377c32311e525ed1ffbc8d5bb8e52326d4c6b1  release/kernels-base/transpose-128/kernel.s
76f1aa154759173681fcf45a6478eb779159075cd2fe3d6efd3db8b5c0b593e9  release/kernels-base/transpose-128/launch.txt
7a45607cb63ab1de3104a704898e6eda868b4af18d03bc60733b20a8d1717931  release/kernels-base/transpose-128/ops.txt
c23dd9822a409590fec4c00a009f7c4a484a03aeada4e4de6bc2b06aa3cc66ff  release/kernels-base/transpose-n128/kernel.bin
bb604874d0288ec9529c6784fc6fcbc76cc020bd01ebd02aa173ec1bb57337ce  release/kernels-base/transpose-n128/kernel.s
635162d01f78df064d6b9b1d05b856f08608c7e5e4f49c91f0828838cd04e784  release/kernels-base/transpose-n128/launch.txt
23ca68db1e96a19becb9ab15eee9338ed43c685b18651d88b41745228851cdc2  release/kernels-base/transpose-n128/ops.txt
c23dd9822a409590fec4c00a009f7c4a484a03aeada4e4de6bc2b06aa3cc66ff  release/kernels-base/transpose-n256/kernel.bin
778668690da7cc9d0a4c2800696023c62c9edb9c9ef9b6e6767db44e07247412  release/kernels-base/transpose-n256/kernel.s
7954bd4ca907960ca438498ba515f8ef57c512a844c211a82fa05fc7547f979b  release/kernels-base/transpose-n256/launch.txt
a82d940bbd3d4357bf2fc76a964abaf31469eef73a32ca75dfd78770da81c6b9  release/kernels-base/transpose-n256/ops.txt
c23dd9822a409590fec4c00a009f7c4a484a03aeada4e4de6bc2b06aa3cc66ff  release/kernels-base/transpose-n512/kernel.bin
779541f47ae318f093b8bdc335b45ac2961d9ae8e007eb302cf69cad0404e644  release/kernels-base/transpose-n512/kernel.s
6ec6d506fb6dee3b47e36c25f67f37af9ab1f19085dde7c56c644496cd25aab0  release/kernels-base/transpose-n512/launch.txt
a6f888e3b4ec2d27c101ba7bcc3e3a38056d5b03b62f74ddb9ff1b4946439807  release/kernels-base/transpose-n512/ops.txt
6ec21e85f210aeb8b0e87b16c4634045dfccb8ed70992d5087c6e9776d7f9ae9  release/kernels-base/vadd16-128/kernel.bin
5cfa8053b56eb09a3bbac7d9069c2338f971d2da5e89cb097a00e1348c013db5  release/kernels-base/vadd16-128/kernel.s
72660b94cd8082519ac5f57bb541d5b93134d6a632fdd718a77df4fbb7d5917d  release/kernels-base/vadd16-128/launch.txt
32cb9ee7557a30f77f925e0d645b20a5a53e975eb68c0a8f238872b4be6ce641  release/kernels-base/vadd16-128/ops.txt
b5d939c29f9587bcbe177a7f125eba4f4184ab3e971a7053d451049323c6f285  release/kernels-base/vadd16_loop-128/kernel.bin
ae0f5db3387e19927bc77bbed19717e25291cdd07d6ffb636216a7b687af386f  release/kernels-base/vadd16_loop-128/kernel.s
5c9eaa725d9a2e93f8cd9ccf92498f24faa030da7df9e45018f0eb029a34b57c  release/kernels-base/vadd16_loop-128/launch.txt
2fc89097566002c110c5a04fb8106ea56bf839b7a224c287086fb673768983b8  release/kernels-base/vadd16_loop-128/ops.txt
e8579c14487e52bcd7f4cb50b955e2fec3593429a086bc11efb7dfd95d1e77d0  release/kernels-ifcvt/LAYOUT.txt
ed398befb38c6317b26644a4a54f376ef23214f4ca2a8ed4adb1318698e70626  release/kernels-ifcvt/README.md
7d4504783232c4ccb7cc26f583795ad93a330fc9fcc914a3f76ac03d5de02a2a  release/kernels-ifcvt/coremark-derived-pl-fault/fault.txt
57ed22cec974dc8e061283f81f8bf4bbf42a542a7dd5f2efd0ca21a22aafdc73  release/kernels-ifcvt/coremark-derived-pl-fault/kernel.bin
06f2bfd99b78d7d4d55f7d448111588e94be89bd0c90544bcf7a56c682cb303c  release/kernels-ifcvt/coremark-derived-pl-fault/kernel.s
dfecf2bbdba76fa6802b5ce975bc5d372c2380c7555f8a7209332a0c57a01301  release/kernels-ifcvt/coremark-derived-pl-fault/launch.txt
4988792a4ad2f11ef0181d2568435c241f9898b24d523ab4a43d5c533218a533  release/kernels-ifcvt/coremark-derived-pl-priv/kernel.bin
9e125bbd54fd296590f9904fc8c5f397caed2ef2d9fbc32dfbb4ae77da14c262  release/kernels-ifcvt/coremark-derived-pl-priv/kernel.s
d558858300d238c0d6db4d3a0588ae763f79603dd882bd8b57f9cbb04606290e  release/kernels-ifcvt/coremark-derived-pl-priv/launch.txt
3018506972b5727da33171e7ff05766a89d704ea9ec5440116b2e6928a256d31  release/kernels-ifcvt/coremark-derived-pl-priv/ops.txt
806f2b560880c1c69900970368f967e60bb5f8eb32804b2171f0f428275f689f  release/kernels-ifcvt/coremark-derived-pl/kernel.bin
805a14c276a9870f9d93bff08a1fe2e0174af996ef97700ba133a26703c42a3c  release/kernels-ifcvt/coremark-derived-pl/kernel.s
b1a68d5a0329a219f6161b1c0c6f4feb0954bf6882584e646526f0a5b21d3d25  release/kernels-ifcvt/coremark-derived-pl/launch.txt
b52d3121a12685b52319074509482f765095fb5c5cc7f64da51dc282711ac873  release/kernels-ifcvt/coremark-derived-pl/ops.txt
7cdb79816f24327d02c8080e6ba4b86978375b0e0c78815d00d77d85d732be77  release/kernels-ifcvt/coremark-derived-priv/kernel.bin
f570255806e86890d7ea8c023b6b50b53d3a8b6005e1f37b136998a419b55bca  release/kernels-ifcvt/coremark-derived-priv/kernel.s
a7b13109c0499c7c63728f0149db057b26678cd6e6500a818523077a573e600c  release/kernels-ifcvt/coremark-derived-priv/launch.txt
4a48c4b1492bb91c2ba53528c5de83a70d7d85f6453c5ffe79b07ace8d80b364  release/kernels-ifcvt/coremark-derived-priv/ops.txt
adea942487892a623a9f434cd5dbe3cc1011d7e19992344f62b5696d0cbe2eeb  release/kernels-ifcvt/coremark-derived/kernel.bin
6580b9116731840f6c751e7f07fe6461897302716bcb45808452126b178880b8  release/kernels-ifcvt/coremark-derived/kernel.s
2ade75a870003c01384af54949d199f287c52889491fe58c8c4bd28db2024964  release/kernels-ifcvt/coremark-derived/launch.txt
7d233ded2158cbe75b79637eb32a6b506d7a1df55a53f9c06c85f98019b7a77f  release/kernels-ifcvt/coremark-derived/ops.txt
64baea039dab6bb67a0c2bb77530a7c0afdee93043bee3d22e6a6e94e033dc98  release/kernels-ifcvt/frontend/kernel.bin
58c67ec3019bbd9b1d415387a1ace59a231c4122b050565e4dc001e1f9ff0757  release/kernels-ifcvt/frontend/kernel.s
f9485ae6fe625b8cc738bdbe47544c942a636e9f82c03f02e80a5da81bfb70b6  release/kernels-ifcvt/frontend/launch.txt
d19d725907e4eafeca8dd53b753d43848e073b9d1b25d6298fff5299958fdb9a  release/kernels-ifcvt/frontend/ops.txt
09efb5008832c64d12b8c3d53dec436a288dccfe15ccc8d64cbf4727d1820284  release/kernels-occ/LAYOUT.txt
0c0f4e28fdd8287095921f3e5b4d2fbe4791641a43958ccb63e988625d6fba81  release/kernels-occ/cta-reduce/in.bin
6621ace5316c29873b89cc67d548fc91c0b0da7213b4509a2e272efaca1551d2  release/kernels-occ/cta-reduce/kernel.bin
dd0da063066a26574e8b72f33d3153580ee95e5784ab017a3379649518b17b46  release/kernels-occ/cta-reduce/kernel.s
57d472ccd177a07fd1678fd9dc8a6fbae3b76a5dd71f362ad0b7c91e8aefa134  release/kernels-occ/cta-reduce/launch.txt
f3a500e0aed051d60782d1f1b5569ccae4bd3f797818b01838aa8257bdefc9e3  release/kernels-occ/cta-reduce/ops.txt
f222028ac93eda96b32e78e72f0a7d589757959c6baa937be6b2965c405e608a  release/kernels-occ/histogram/in.bin
0a0f98f796585942d27e80c59117e9d0c61689106a41bd9b617a93a761262f1a  release/kernels-occ/histogram/kernel.bin
bfa801c91cac1938add48657260fbf2f64c645a9c75533434028f7ad573611c7  release/kernels-occ/histogram/kernel.s
3ae5dc521cbd8cdd874de1ec498d66a485776de468393fba6f4ac7ac88b3e77e  release/kernels-occ/histogram/launch.txt
d0ac32ad8cb7b458df7cf262b81c63adcb4bf19ea679b2c3c49eacbc481c60cb  release/kernels-occ/histogram/ops.txt
a6773d366e4027c5e3ab4cd2769899bee34304598174d1b21dbcb9330a3978c2  release/kernels-occ/pathtrace-grid/kernel.bin
671478ecbf12aadd9797b2c0d0e1927a065e4e3c9d208071bc5581e73ad6d9ba  release/kernels-occ/pathtrace-grid/kernel.s
5b5b71063458b12a0c294607e1d07debfbbf6fff7d87feba3dab6f6db1a0173c  release/kernels-occ/pathtrace-grid/launch.txt
9fe57cada636a79f2702703f043d2779aa53c553816babca4bc582d571470aec  release/kernels-occ/pathtrace-grid/ops.txt
35204b2ce9b225ed0e62e2903ec9071d6d1ac14ddfa3d61ea6e9a598ca139ada  release/kernels-occ/pathtrace-grid/scene.bin
44d988bf3cee4dd133bfc7a3a023706a979cb4dd9009de312c06830d64e03118  release/kernels-occ/sgemm-n256/A.bin
ff8079c3355f182d7109b769ae763fa9a1ee3e70db9a7d8f6680926af70aa82d  release/kernels-occ/sgemm-n256/B.bin
62f2e40e255e8fa10a7dfb9fda592781116dcb7e6a67707cdc073bf1622d1dab  release/kernels-occ/sgemm-n256/kernel.bin
4444dffc029b33cd9d1c7611bac305a768f6a83c7330a8ad8ec97599e73f9642  release/kernels-occ/sgemm-n256/kernel.s
99bc913d85166569e104a1676323ff4a1f51b091a2718a22a406e0ffc0781855  release/kernels-occ/sgemm-n256/launch.txt
5b47ed73985b37c7b353f3ca226c7577eb0ebf20b1370b3928da38bdf17af77f  release/kernels-occ/sgemm-n256/ops.txt
2189f745189273495bd78a595279657b23d4aedec0a0b56a390d41f9b9a961e0  release/kernels-occ/sgemm-n768/A.bin
eea182e75254dd9926234d8dc1f8e05e89d043594b6c9ff65b54f9415bfbb9c5  release/kernels-occ/sgemm-n768/B.bin
62f2e40e255e8fa10a7dfb9fda592781116dcb7e6a67707cdc073bf1622d1dab  release/kernels-occ/sgemm-n768/kernel.bin
12194286f3c5854487cc71112330e561ef67fba94bd39a753cb375cc807df4be  release/kernels-occ/sgemm-n768/kernel.s
c1c8c82c9fb1c1a4096561c9af82ab906af12adaea44548b862b9af48b29ac40  release/kernels-occ/sgemm-n768/launch.txt
73db790e2af2fbdde61702ccf8aa4fda9fc28012e90ce71164a782cb04f602f1  release/kernels-occ/sgemm-n768/ops.txt
ce644234ab02f50413e86f74bd80e76564a2f28c2c470a84c787a1547fdbf84a  release/kernels-occ/stencil/in.bin
ac55a9436df4b83f850dbc454474c4f7ab2c4c8bcabb4152f8a854e27c92e89c  release/kernels-occ/stencil/kernel.bin
c11a29c9b05cabebbf578bef1562df09ff24483be8f0e14e472ae69716d14f24  release/kernels-occ/stencil/kernel.s
ca9873e74cb2614af4f8541199399e1565eed891ed81ff2f431b702e10a9d001  release/kernels-occ/stencil/launch.txt
bde7a44b46e6c3f60b7895236fce8a2b35bbd0e7ebdd4fc033ae907f1582c670  release/kernels-occ/stencil/ops.txt
ed245ec64ee92e1146cb5930791931b45c21e7c15452aff7a81dce4ae9a1e37b  release/kernels-occ/transpose-n2048/in.bin
16d86fc53b2628a3222d1678054215a72d08ade45f0cf23d8b80f661b1dea936  release/kernels-occ/transpose-n2048/kernel.bin
9c73ca36c18b5342eef52ded8f0563da47b060752b856a800cb062ed812fbe4a  release/kernels-occ/transpose-n2048/kernel.s
c8fcde610b00987af3f13882ad25292f436f5e71a64116beac877b4e88fd0182  release/kernels-occ/transpose-n2048/launch.txt
6c0acc26a4258dc9422a309b580f7be60849bafb00dcc5128c5f3eec4c3c0b4b  release/kernels-occ/transpose-n2048/ops.txt
66b489ae8d4dea3dd66906dd0f204b9c6b90e7d5c4f7dab845184a2236202a8f  release/kernels-occ/transpose-n256/in.bin
16d86fc53b2628a3222d1678054215a72d08ade45f0cf23d8b80f661b1dea936  release/kernels-occ/transpose-n256/kernel.bin
9ac24e78ef585bde9a1cbc0657ab4b60562385448a14346e0a7d3d0f13d0ba4b  release/kernels-occ/transpose-n256/kernel.s
4e3aa1f3e0d03f2e4030d6488a5e46cdd093dddf035000eebc5f8bd24aaa2ad7  release/kernels-occ/transpose-n256/launch.txt
55241def6b0c06068e58c9a1d9aa122c9e20db558023d06567b449f050704ae4  release/kernels-occ/transpose-n256/ops.txt
a67b05e18d784a22bc9dd41abba8d3a9c6ade1649df176d28f1a2aae0d0fc500  release/kernels-occ/triad-36mib/b.bin
4ef2e1eddfa577f949c18146121cb3337c4a4253bba4685911fe3f365849ea4f  release/kernels-occ/triad-36mib/c.bin
265901777139d7d466acf8135362544ac0e491a9e59317d2b0319f70b3d34f5e  release/kernels-occ/triad-36mib/kernel.bin
3493bf572c812f5ef5cf757054d3a180822a2e8657216354f1d1db7c42d75e70  release/kernels-occ/triad-36mib/kernel.s
e034e0fbace7a23098132e38a790e5f94b743482430099d776d81c13d48aa8e1  release/kernels-occ/triad-36mib/launch.txt
66b4f908bd05be5b2c8b473d315fe7964cc0402036080b5fdb413a83182c8a05  release/kernels-occ/triad-36mib/ops.txt
c668dee64a9d967d5524923e11bff9342607c173fafe35d89048ca915298713e  release/kernels-occ/triad/b.bin
709a55571c3738fead3116287bdb4599a543acc87f07e3f7a139da93b1f7f778  release/kernels-occ/triad/c.bin
265901777139d7d466acf8135362544ac0e491a9e59317d2b0319f70b3d34f5e  release/kernels-occ/triad/kernel.bin
a04e87fcacaf86c9108cba2f527d28637aa2df6c558b758f81d51c6241332bb4  release/kernels-occ/triad/kernel.s
7329b1bcbd0d2a3a218b668c58c65b7bb24de652b97b6cea287c4d69e708db88  release/kernels-occ/triad/launch.txt
683e2518070f8b0677717c9823f58a4a2e499058cfa2efc3beefd4eecd7e7e27  release/kernels-occ/triad/ops.txt
0232dcae34995b9096a7bf5620ea92e18866636f6b647ede9ba70cdf5a1798af  release/kernels-sched-post/LAYOUT.txt
8b72505b0782f01fb563c7ff2cce7819fd82f6380b89e4647ed298195c94a882  release/kernels-sched-post/README.md
3007b3f2a06e87bd692026d7f77482aa8b7f740ad835c09c6ee41e4514903c9c  release/kernels-sched-post/coremark-derived-pl/kernel.bin
5f5f0c98dbd7ce50e1f4f3ac1d8d0929898b3d266f4a9ce6343b69af25abac57  release/kernels-sched-post/coremark-derived-pl/launch.txt
38df8c7ddf666040c19f8722c8fa7824e0641db44190266cc77ca02bd55372bf  release/kernels-sched-post/coremark-derived-pl/ops.txt
9c762a430c2de74db77e965a35e30db774786b7717f9f1a4f3fdfbb7968c8c78  release/kernels-sched-post/coremark-derived/kernel.bin
af5cb5cb105ee82d75e61c736857f6c42ee8ae5751334d93783bae8c44d064ce  release/kernels-sched-post/coremark-derived/launch.txt
28922737d84142b381c9edaa8d231507c63424d9794381f8f0aed03d2bfafc9e  release/kernels-sched-post/coremark-derived/ops.txt
ecfab7b0ca2a035319bac5824f1109065753da1413b214bc38574c3cab48b714  release/kernels-sched-post/frontend/kernel.bin
b9297a3309c7c321d671a8e0cd82d2075d08e202f2f86f10b7d881d47352d576  release/kernels-sched-post/frontend/launch.txt
4189a4cb16514e3fb662fe3f96dc19330c18f7d40854e8ec4e21e0ec105a45ee  release/kernels-sched-post/frontend/ops.txt
c5c97b87e64bd2883c4892255121dc02e8a8d286e8b4875d25898b37bf9101d7  release/kernels-sched-post/pathtrace-prod-mw/kernel.bin
d92e3f9afa3cd4e12e9134f331387f37a77fda3f099fc7cf8e5082686560730d  release/kernels-sched-post/pathtrace-prod-mw/launch.txt
0b6ac1b73663c2562278edd30f3632baef25fff2098386d375f85b5e1ddd003d  release/kernels-sched-post/pathtrace-prod-mw/ops.txt
c5c97b87e64bd2883c4892255121dc02e8a8d286e8b4875d25898b37bf9101d7  release/kernels-sched-post/pathtrace-prod/kernel.bin
03e5d965f39a481502e273207e1288bf749f3e5d8f8dc7b7a1e96cc12a560824  release/kernels-sched-post/pathtrace-prod/launch.txt
9bb9715fd14961a8cebd7ffa5562aea1b2c7d786dee6da31999e96d51f0803bb  release/kernels-sched-post/pathtrace-prod/ops.txt
f458329fdc1bf5414665b660f8bd471c1e67fc722c546a5f42c500e5f8400d84  release/kernels-sched-post/pathtrace-spp1/kernel.bin
3345140e428bc707f6973f6c399eb1007eb793f7cfe1573e22f5356a3d27ad6e  release/kernels-sched-post/pathtrace-spp1/launch.txt
24c16370c5b235d5eadc64d0a871369863d34a8f3ac23b550eeac62283049673  release/kernels-sched-post/pathtrace-spp1/ops.txt
f458329fdc1bf5414665b660f8bd471c1e67fc722c546a5f42c500e5f8400d84  release/kernels-sched-post/pathtrace/kernel.bin
6b3ddbd2af2daaf80e309dafb383dce35d4381a3dec4ff54d2bdd296caa2abd9  release/kernels-sched-post/pathtrace/launch.txt
ba260257b9fa981a72fdaf1a87e4f110cec602616f3dc29c600e654886e5f9ef  release/kernels-sched-post/pathtrace/ops.txt
cdb16d48bdd1349338be26a09b7c02d6a77afb38413ec92f54d7caf34f488a9f  release/kernels-sched-tdpost-nt/LAYOUT.txt
0171ca64f5a1c39c532bbb1177290963b41005a38272c123c3b022d515663daa  release/kernels-sched-tdpost-nt/README.md
9e58f8de7f1c840b5924f28ad5c5b4099b223625b505ecf9a14ae4896a3b5bfb  release/kernels-sched-tdpost-nt/coremark-derived-pl/kernel.bin
0cd0fe526d9887974278d9d81e79abe246677fe1e596b49d0482d7b0a05cea8f  release/kernels-sched-tdpost-nt/coremark-derived-pl/launch.txt
d3d5232a6cbe490953a84e8b0571e45e35738da6b904c68fc7a94c898e5588ec  release/kernels-sched-tdpost-nt/coremark-derived-pl/ops.txt
21e0cfa20068d6ada6413bdf5bea60cb7ab988b089882313463c6c6a0ef632e5  release/kernels-sched-tdpost/LAYOUT.txt
ed3f00a4906c2f637e3dd282855200f9d7992acc8ff5508def9271d7dc1c7f89  release/kernels-sched-tdpost/README.md
be0361834ecf523ab2866bd2f7503adda3816c56c601a54c53892c96a9bbca54  release/kernels-sched-tdpost/coremark-derived-pl/kernel.bin
a1b3b8053f941c43dd4f799966e872bf18944122125afd3e745d754c682d4c7b  release/kernels-sched-tdpost/coremark-derived-pl/launch.txt
c1d966def02f360d2dfbff627cc4449a43b9b606d62730c27775e0f47bada202  release/kernels-sched-tdpost/coremark-derived-pl/ops.txt
3b7bc9c84bb891d4445cf47fadb687f4fc2655833304edd2143323b56178f91d  release/kernels-sched-tdpost/coremark-derived/kernel.bin
ca8360962ee5be83023f748cedaf94b2ca4f8d671c03dbd4fbe955285974bdf9  release/kernels-sched-tdpost/coremark-derived/launch.txt
c86e6eca9a25cf129820b620330d131a6704d3b3eb6ecb52e021ad30273ad8cb  release/kernels-sched-tdpost/coremark-derived/ops.txt
8f749b494927d3d9c78f45ba10bceff13dc69065c53c5305af0effd2fa6df6b3  release/kernels-sched-tdpost/pathtrace-prod-mw/kernel.bin
633deeb781bb0dc4c0422dfbb6c6cfdd9fb68875bf6606b4eb569137d516c02b  release/kernels-sched-tdpost/pathtrace-prod-mw/launch.txt
ef8578155d004a34ebbcd2d43937dc71999d1ea1e7e63458e267201ad7c4a102  release/kernels-sched-tdpost/pathtrace-prod-mw/ops.txt
8f749b494927d3d9c78f45ba10bceff13dc69065c53c5305af0effd2fa6df6b3  release/kernels-sched-tdpost/pathtrace-prod/kernel.bin
9b805d7249e67e8c33335fa14add1917c2812704623cf76f4064dab92c92721b  release/kernels-sched-tdpost/pathtrace-prod/launch.txt
a955f553adf013bec9725524f5f0fa501f2d92afb655d04a535bf298b7fe22e6  release/kernels-sched-tdpost/pathtrace-prod/ops.txt
cd0e72770ec1a03850d923b36381d1122b9a70abd03d11194157a9a9999de8c5  release/kernels-sched-tdpost/pathtrace-spp1/kernel.bin
3345140e428bc707f6973f6c399eb1007eb793f7cfe1573e22f5356a3d27ad6e  release/kernels-sched-tdpost/pathtrace-spp1/launch.txt
682ec52c48c14110ac8a2aa0abcf3829af98aa967718837b523d9e58cad27052  release/kernels-sched-tdpost/pathtrace-spp1/ops.txt
cd0e72770ec1a03850d923b36381d1122b9a70abd03d11194157a9a9999de8c5  release/kernels-sched-tdpost/pathtrace/kernel.bin
be5cd764061c0c89bc4e234b4b3773679f08dfb445b2fec41b580e62f9471fe4  release/kernels-sched-tdpost/pathtrace/launch.txt
5e3c564e9546ce27867d24410af6f05a015293ff7ad722dfc97e7f1e4c1e8b19  release/kernels-sched-tdpost/pathtrace/ops.txt
d301b4f165621672dacbd944c50404b3ec7e659b7499d3339b5dc50c40cec1b0  release/kernels/barphase/kernel.bin
c3c6b2af895795ee191608d115e7883673a5a73d1d5194549da9c85df92cc7e4  release/kernels/barphase/kernel.s
bba1713fcb75c73e94204837f13ea41e6377aaea8596fd2a1f00a4270b6b4430  release/kernels/barphase/launch.txt
0c4dc715889ac2a5ecf0e31f606e2b777fb20a3b4ef0fbeaaf8fa826a6b50754  release/kernels/barphase/ops.txt
8319cbeec361b71583b1860e17bc8ef1fe7e23ae343454b010034411c78600be  release/kernels/barwait-unarrived/kernel.bin
07ff639f3fa58be891545da0b5d8bf7603c75779d591261d6fbaa4d215e96e89  release/kernels/barwait-unarrived/kernel.s
e3ea5b49e2a10c6b09cc1094c4e6acea8104b368edd25c8f0a5857cf53cca0c0  release/kernels/barwait-unarrived/launch.txt
79975263267d0dbe4730d6b6e08a008837c8cc8eace0d7db46e71f91a29f1b42  release/kernels/barwait-unarrived/ops.txt
ff08d889cd0fbfbe632e96de42a80d48ce0f39b9f7ff009cef2f195374782356  release/kernels/colwalk-p128b/in.bin
88e338dca5ca09ca79dc19b93042b7daf3113bd89e980ce7d7be2a0254dfabd7  release/kernels/colwalk-p128b/kernel.bin
e5f905155168d19487611a533829f19260d2149a54b3317a89f7a34a5bf3d617  release/kernels/colwalk-p128b/kernel.s
66dd47d45b6cd32453bc16094d90e1925d1146af36743239e5db4f0e15c6661c  release/kernels/colwalk-p128b/launch.txt
9ab08c9d9a8ca4431686141931fc6bdab77278be5bb12560951353c722eb67d3  release/kernels/colwalk-p128b/ops.txt
2f5cf2c91f7afaef993fd0e897b2dca79c78a8f31613abf552ba7d82c7a0795e  release/kernels/colwalk-p16k/in.bin
90122f1e990942e06fe5d17a4730ee6333abdea3e0c77d3c5d5b7e72400e4873  release/kernels/colwalk-p16k/kernel.bin
f9c6394e0f190335dffdf02a478d3c5b46518a8e4f223fec1e42c452a9c26668  release/kernels/colwalk-p16k/kernel.s
24d71b910966a85e26eecde2a7b63e3bbb525283ecd869a2ffa41d1fc9a5fcab  release/kernels/colwalk-p16k/launch.txt
ee7970a11c01c61b087852fe81d074bfa6e5bf4f95e416ad4115f7a283f4cd8b  release/kernels/colwalk-p16k/ops.txt
1e8907b47eaa5625ce77f35833528c518ba5333ba0452e2ff80c2c5dbddcb352  release/kernels/colwalk-p1k/in.bin
8548f760c7f9c368b21bb00b41e2c5c7dc590890626908bed88ba6d317229b42  release/kernels/colwalk-p1k/kernel.bin
a859a7383a45531a46ee005a66c6972dc5d3be14ec3bdf99400d9a7b896c2817  release/kernels/colwalk-p1k/kernel.s
b54569993cb9334eba542c7384fb6ad93792f8caac22c383ce13ca4952d28acf  release/kernels/colwalk-p1k/launch.txt
dbb0b4f69966d7b1c5318f488147cdd7b72f3d491df44488184ed8ae021e2a70  release/kernels/colwalk-p1k/ops.txt
4543e30ea3a26a9656a0d5fb9a06e9f8a80971ce31d2fba4ec4953983fe68395  release/kernels/colwalk-p2k/in.bin
d40bb13deb49c5a47d0db12170c2b2d177ddbe7c12000dce748f53c41848bfa7  release/kernels/colwalk-p2k/kernel.bin
122bbe4c500dda84eeed6328f589ef0d8e8fc686a7505e3169f12fcc3254f4b6  release/kernels/colwalk-p2k/kernel.s
0b4fb5e4849aa0c5296790284a51424d8b9203dc7b06ddf16bd36885ba9abeba  release/kernels/colwalk-p2k/launch.txt
fdf29f83c882de0202f8d62fa7edfeb29f92f6ec153126d48ff7ccca39ef5fad  release/kernels/colwalk-p2k/ops.txt
b053881397525a06a3d26b03d3e59c27e35dbd3e30cf28a0b4871bdb5f73cdfa  release/kernels/colwalk-p32k/in.bin
7f8d2945ea0edc77050589d8a3b25378b7319a77e07d2b827bbed63970c0015e  release/kernels/colwalk-p32k/kernel.bin
e7da6c7d11e46390364120aee1a15b7aa3220fc79baa1cd4bf34c294bed46ecd  release/kernels/colwalk-p32k/kernel.s
03a3df721e4583b3c52b3add859c727dc2025dbe2d7d71030df9ebb790791a87  release/kernels/colwalk-p32k/launch.txt
939b6be30d586711f58c25677c4829274ff9edde8211a70a325e72b2475e335a  release/kernels/colwalk-p32k/ops.txt
6bf19d6138b5dee4c2f11340f8a39555cbaf6bc0654c6ad3646d86a5dc47dc68  release/kernels/colwalk-p4k/in.bin
b13e6732c32e453c0e2e28a30b56fe5d64c1a37d2fbda36b7d3d91a008202f4f  release/kernels/colwalk-p4k/kernel.bin
cefee6da50ad70e6b17f68d0165690888fed4a10b0b6abb1711e1a69e389c6f3  release/kernels/colwalk-p4k/kernel.s
ffc67054020bf0837d0fc178dcf08e1b65c9f5d719db11be444a2022bb3fb5b7  release/kernels/colwalk-p4k/launch.txt
c5b4acf83f5566574ecf070030840393529375d105757f73fc15798a3b1bb76d  release/kernels/colwalk-p4k/ops.txt
ce9d4724dd0dc1c56c1628b42878d192dd725e068ee58fde5d0c2af2cb227dad  release/kernels/colwalk-p8k/in.bin
7bacf48b832c3412c172f23937f85577dc2c6269c6aee897189370baa65e0bea  release/kernels/colwalk-p8k/kernel.bin
565ac876fde30174c644cf42d5821f0e8be4b27b416554fab66ed99d1055d19a  release/kernels/colwalk-p8k/kernel.s
548d3b361de1af184230674ee210e3aadb780c5406822b2788b798bb93d2176c  release/kernels/colwalk-p8k/launch.txt
dbc8911876a7e330983b27bafc4987f45a5d5d1629cb99b1ae2c9998b7291472  release/kernels/colwalk-p8k/ops.txt
2a30d23a186941b51a93a0e466b16d0e2687304af1f31f5c24d08df279ddad06  release/kernels/coremark-derived-pl-fault/fault.txt
c85ead1029086361286449ebc053ca5850802d338a272d535f6ef6fb3ce98483  release/kernels/coremark-derived-pl-fault/kernel.bin
9004f853fd1a64fbb1d5dc07234adec130a930a129d757144a868a4ad4e8a1ae  release/kernels/coremark-derived-pl-fault/kernel.s
4d2656aac09d4425c0c765aa662eb4436379ee1bc3d52b24ef6f63406e5ceb0b  release/kernels/coremark-derived-pl-fault/launch.txt
ac8460c824d0964bac6a94472b0d2ea894979176dbd80b36ecc5c8515076c37f  release/kernels/coremark-derived-pl-priv/kernel.bin
f27a107ede4ffaaf7d27a55c1ab457420d49f5ab75502621fecf2c75aff02eed  release/kernels/coremark-derived-pl-priv/kernel.s
7f8fe040e9142b69e32f4a4c1aa7ff4e9cac6950bd5c46ddde36d476ac9ba9ff  release/kernels/coremark-derived-pl-priv/launch.txt
2558e87e9aa8b93adc926cef1e60e364365428a193599ae2865548ad5c872288  release/kernels/coremark-derived-pl-priv/ops.txt
251a2572a275be86fc4755573d7acc132b3c2be1ed6775bf2edc9381487ea3e2  release/kernels/coremark-derived-pl/kernel.bin
b4240ddae7cd4082265763bc564563da218b8f33f6c9e4ed6e3bf00b7d9a876b  release/kernels/coremark-derived-pl/kernel.s
f9cb414b9ec6e11f89beb5c3d920f85c22a622620cea760caf97085d4f9e4e80  release/kernels/coremark-derived-pl/launch.txt
246c1da2c6dc7fce5412168df0e1e087559f208c7a0b07f665859ee1250e66f3  release/kernels/coremark-derived-pl/ops.txt
6b0f082657db8cae3c47573b1dc35f19418041b3e5e0d86f192634a9496f6271  release/kernels/coremark-derived-priv/kernel.bin
273f2c87c9c2d13cc78d4060188f07bd95deec5cae43b9a556ed33a270ee9085  release/kernels/coremark-derived-priv/kernel.s
e5a35bb17d8c2273b7a7a75f5a3217a12c48955040dad8ada30c3826a227084c  release/kernels/coremark-derived-priv/launch.txt
ebee088ecc1a2960b20163154b064d1efe87bc48618e64a08b52103707eb5d99  release/kernels/coremark-derived-priv/ops.txt
6ea3916f571efb3d28c3cdca0f061e851e45a4966d9c91bb752ca32c376d31ff  release/kernels/coremark-derived/kernel.bin
dc0d4e046caf8b05df5ba557282bbc2952a37a2cc347755c3247277614b80f16  release/kernels/coremark-derived/kernel.s
a6335d29c68892872a0b8b07f877db757da2cf608afb138a053b80b0780a768c  release/kernels/coremark-derived/launch.txt
1ba29aefcb4f9e3714b17238607b1d7021790ce71861828bb1ee25f32b9e3b57  release/kernels/coremark-derived/ops.txt
cc492eeabafa4e11f372068ab1433cecddc727587e141911d79efb5d11440e80  release/kernels/cta-reduce-128/kernel.bin
6d865ce488a2c05f970d44379bd0feef88569572c4c74fe139f860d2bc26744d  release/kernels/cta-reduce-128/kernel.s
6e255a7714c3eca4bf634c45d1a57aa98eabc56cd99991c61728f073629ad059  release/kernels/cta-reduce-128/launch.txt
33d26277fcab3d1ceab564b45d512f2da5f748ae518570d03a1ab5a7e1489c07  release/kernels/cta-reduce-128/ops.txt
619914e94561c78e74204d5ae1e3e95e7b8ff71dc1cd052064758ba7180c97b7  release/kernels/frontend/kernel.bin
615ca646c4660afa4577b3a2b1330395bba241dcda6fb595ef4069c1865172d1  release/kernels/frontend/kernel.s
f6b4400afad7a854d5819972a65b258eb81a52537eb06c1e36e05feef4feea42  release/kernels/frontend/launch.txt
373119093a6f0565a525d8fd6a7a6cfc84085f63c4a6f8722a9772972b7ae871  release/kernels/frontend/ops.txt
cb30dea514db4e9a5cd15b83099c68e4d0bdb80f4ddd179a3d01d41c7a69072d  release/kernels/gemv-128/kernel.bin
5d13cbf072ea6c36fa3a8fc5d4e8036343575ca18f65c86c6d2f15714beea75a  release/kernels/gemv-128/kernel.s
a7ff9e0b0a13fbd897885f50e5b3483794a198b5f67cdaa7f5d18415017d2810  release/kernels/gemv-128/launch.txt
368acad0843d82a542bc792329b0da0c7ac3433e4ef70f85fdb44b0defb6326c  release/kernels/gemv-128/ops.txt
df325d18d082c76dd44220c68feebe953ba32ba348ddcd0b6251f75546e5eb40  release/kernels/gemv-k128/W.bin
cb30dea514db4e9a5cd15b83099c68e4d0bdb80f4ddd179a3d01d41c7a69072d  release/kernels/gemv-k128/kernel.bin
497b4fb3ff7a0f05e6e3c0940944524bb0e6cf331f2cbbad95559eb00b9ccf3d  release/kernels/gemv-k128/kernel.s
eeff712085b9ca5313f42c8dd6d0c7f1e46436a44a5b931820c81485789dcb94  release/kernels/gemv-k128/launch.txt
a548566f4440dfce3352dd0ea4800aa73e829fa1725f63a9fd75a6c8cd062c26  release/kernels/gemv-k128/ops.txt
8cb35ea9ec0905c8dfa5f41ddd2b243c9f26a7dd7427488e7b33d0fc3b09d7ff  release/kernels/gemv-k128/x.bin
5b814a407eae167c90b81511d2fdeac8ba1f433e34bcbf747fef5cb714ce68d2  release/kernels/gemv-k2048/W.bin
cb30dea514db4e9a5cd15b83099c68e4d0bdb80f4ddd179a3d01d41c7a69072d  release/kernels/gemv-k2048/kernel.bin
a8c688a06e1c033c215226eb9b2b7b24973f4f3d664494bdb8946f9bafb2a5b4  release/kernels/gemv-k2048/kernel.s
669f5f365172ef58a2bc942102d193c7f5a066d47641fb48f082f2d2415eb38e  release/kernels/gemv-k2048/launch.txt
45ad448c23ff43c82bc88c01f3b25a077c4b95154a0ae38ab796daa685d35eb6  release/kernels/gemv-k2048/ops.txt
eda812353a3727d247c4ab9f31b90c9e7dacd34ba8a5870901a34caa32803f0a  release/kernels/gemv-k2048/x.bin
8b832a16b5c45ead37941e8270ac49e113a9ab7582835350021e3c1225968872  release/kernels/gemv-k512/W.bin
cb30dea514db4e9a5cd15b83099c68e4d0bdb80f4ddd179a3d01d41c7a69072d  release/kernels/gemv-k512/kernel.bin
7ebe5df47f2087787a3c8762467476e6f48a8901a262a0d91ad9a768a62e28db  release/kernels/gemv-k512/kernel.s
9ff49cd2adbfbaa5cf7a99c57db5e5bbcf1b99ec576fd99133bd228b35d7fe62  release/kernels/gemv-k512/launch.txt
9c9b606e58813abb797ebc88347cbeb62982b8bf8c6a71951c8cc9dcf5c86e74  release/kernels/gemv-k512/ops.txt
fcbaf08c47d2f38a39748479b162574b71a78a69142fde461e40937680d7672a  release/kernels/gemv-k512/x.bin
6f12d2f2d2a49120e018aa2e874a032aac29879cc843b4011e196a626900046b  release/kernels/layernorm-128/kernel.bin
41faa3474d72c659b927032c486126f8899299a95f31512c586e1a0955b29055  release/kernels/layernorm-128/kernel.s
8c9c0eee7a936ddd14365c6a5bcfd106db3778dbe0d4c6a76878abe2997db4a1  release/kernels/layernorm-128/launch.txt
c38b11a3e07e1e7c897f0ac3ac98c1ece8990d37ea9c16fa143721ff2655b96d  release/kernels/layernorm-128/ops.txt
53c98f7bcb9cb30772cee104e8db5f70f5b93f75e540872f9ba24ee65e5d0b74  release/kernels/layernorm/kernel.bin
2f04ff45dd88f11d5756450c5b10342b2e7567767441e00fd7f9ad74eb9727db  release/kernels/layernorm/kernel.s
36898a9c65bab5f5125f8fac38922b4f7bed06d0c0a992ab1e57a1673a48de5e  release/kernels/layernorm/launch.txt
17bed6f044e360cfe6d99a50b4ddc923d06f66516b2d1472e44f4458d3dcb20b  release/kernels/layernorm/ops.txt
08122d87c271d6b6b3c4e80f0b83cf5f8b2220019f93cb8a61301632c8bc5d12  release/kernels/m0bar1024/grid-spec.json
14b2dd1b2ff2c8598a9e2eb37b740b6cfa1230938b9aa5131a87e6341818d2b9  release/kernels/m0bar1024/kernel.bin
2abc2a15e9c517f21af8a262b2b33bd9d45b5e2074d13906e0afe5ad91e51fc0  release/kernels/m0bar1024/kernel.o
feecff29f3177006b18685e619b7646502f93815b3ae77af7b9c5a0aa144d12a  release/kernels/m0bar1024/kernel.s
e32b5a6b90231a7781a0160d73d77839c77e7754dd5b76731531b968affbe5bf  release/kernels/m0bar1024/launch.txt
c60051cb86674897a0d7524efbe7a4f95e1729162d674cb3bbd78d72645d8de4  release/kernels/m0bar16/grid-spec.json
893ddd8008383d5154cc3aee4be56205451098c7a3ce923b4463b1e01c002ec6  release/kernels/m0bar16/kernel.bin
268d1e22b46b235922d3dcb5f7b662a8c2a15b14fdd6e1566a95892fbc8e1a78  release/kernels/m0bar16/kernel.o
306e6c9574a5b736fe29a00d50b7c3bd3b01e716acf3907514f42d2b701e929f  release/kernels/m0bar16/kernel.s
8cd0e65082daae3f76d45d699a1583df37f5cc761dfca596a84466f4be1549d4  release/kernels/m0bar16/launch.txt
b34b4b03405a6e90e10d74b6f3cd944a2451477f02a3b35a913a38b9a83423bb  release/kernels/m0dirty/grid-spec.json
292eb950f00d97f8e9de8ac77e42f415b7cbdabbd74dfdfe49a3369894621354  release/kernels/m0dirty/kernel.bin
b75c529a2f50ffe0f7e11f0158390f5d5478f2c573ca2e95ca1fcbc1fd6848d8  release/kernels/m0dirty/kernel.o
89fee3cea024c23e7b5b62ab9ef7dc6cb00c306404ba290a867cc90b7fc16b98  release/kernels/m0dirty/kernel.s
34ebabae4cc06dce1d0860b1983fa96b024fe6b7b6d3dc9e2929a7ecbe78107b  release/kernels/m0dirty/launch.txt
8533d92b17b2f0ce28d9f18fae616b0ec2ae122fcd07e055f917373fd0f520ed  release/kernels/m0fault/grid-spec.json
98e966c219f66b5d8aa7a8bd9f88b3895f5de75b0ba425639a1cf3d105507626  release/kernels/m0fault/kernel.bin
1a2a13cae55dce5452e79d76a6e3064705f69417a8c909d717fd838c1fdf1ff0  release/kernels/m0fault/kernel.o
06c1ee7f0093d5405797af64667b6a5e6c9b74caa5ba9cc23ff57001d00e1045  release/kernels/m0fault/kernel.s
103dfdda2fad977908f0cda41117204d20b1bb94221dd209a420a00081dd5854  release/kernels/m0fault/launch.txt
3e3740f00d967c7cde45ec600d100e9edcfbc13d6a31c8e161caeece3f5d0448  release/kernels/m0last/grid-spec.json
f7d8c72a59e4190fd03d51fb61f0a2916dfbeec5dee1989191980b389afa763b  release/kernels/m0last/kernel.bin
eda78135420b26484bd885826eac192b71caf67c4587de09e24fce18ce4c8c64  release/kernels/m0last/kernel.o
649eefd067ba81487b70652a58c419553b7259577e9209d3ea9ebcb032ca5074  release/kernels/m0last/kernel.s
808d03dbfe341413cac6f22daa5115121cec7eeebdc36b5b78605950de0778fd  release/kernels/m0last/launch.txt
5617ee8f6939bb7c73720b4e4553d647aaba4647f734b27c9c8065ea8fe49a50  release/kernels/m0spm/grid-spec.json
714e487b3f5965415e62358ca02c5c7c5d025a2ce3d9b4608fc50137cd9b05fd  release/kernels/m0spm/kernel.bin
47a4d4624b03e726da2510e06065f8822abfa0e9834a672a93a89cbbb01078a6  release/kernels/m0spm/kernel.o
d20d402942c407c115db5f44f9dfd0e234942bb1e621afa211fdbc1def616345  release/kernels/m0spm/kernel.s
8310e983486e2a8882e26e009c8cc421c13da20decd3d887df2978e0bd84ae06  release/kernels/m0spm/launch.txt
fe1a1275e417ac769307ad6db2346a57e756de2527161cbfe0e19c96e848ddea  release/kernels/m0spm128/grid-spec.json
382ef2efca41e8aaad1256a8526666d918e02e31c3ab56ebdd622c543d2e2401  release/kernels/m0spm128/kernel.bin
d954a065fe8922fbca4d8b3db1a927fc7c13e498e01fe729f1158e2be10d1092  release/kernels/m0spm128/kernel.o
1f4f649ec2c3ff8d8db78d9c7fa0f2067f72b735239338df1d9ecdc626c00dbb  release/kernels/m0spm128/kernel.s
03d92323a4925116f40af0c3493d4338331ce73c00716f0b9785314bc12272ad  release/kernels/m0spm128/launch.txt
6a2d3a534d95b3aa04c8ad888210a32c0cdc33d1b47e7e1d1a4aac7fdfa14b1d  release/kernels/pathtrace-prod-mw/kernel.bin
2758e58d1a01b9eeb9cd0043c887011158f1c507e56a1852d50bc28810bcb4f1  release/kernels/pathtrace-prod-mw/kernel.s
5b09a5366acc84de671ce8e4b1a70d36e617d46316adbed1ccf3374addee9002  release/kernels/pathtrace-prod-mw/launch.txt
cd665636a60148b37901371171ef2ffc67a6d50f280e86040786a8cd2b038231  release/kernels/pathtrace-prod-mw/ops.txt
68a2da85411f0b1ea043b02939a147c57e0591710853c41afbf487d6d7a0a9a6  release/kernels/pathtrace-prod-pred-mw/kernel.bin
f5abdb5c91dcf47c798d193b59f45a7a10a554b72aec3b26d4e50c59bff2d0f1  release/kernels/pathtrace-prod-pred-mw/kernel.s
317bdf8ec2d3253274bfc5dde43ff7c6470660ecbd389f57df0380e94a8a6b99  release/kernels/pathtrace-prod-pred-mw/launch.txt
85f6412ffa3775ac3c2945d722aaec9fd5965d207edb51d9e28b70a1d5ac4596  release/kernels/pathtrace-prod-pred-mw/ops.txt
68a2da85411f0b1ea043b02939a147c57e0591710853c41afbf487d6d7a0a9a6  release/kernels/pathtrace-prod-pred/kernel.bin
44c1a9444cb69498cffe489833547624cb7d69b13ec12ffc9c2aa330ed9fb39b  release/kernels/pathtrace-prod-pred/kernel.s
f500f91e6823e7d8c93e824b1d5ac1bca874743ff8b877f02e29dc33a6244699  release/kernels/pathtrace-prod-pred/launch.txt
8e8c41a9853f77a588c4a496c1de32fca7bf86cc65bdb6c4a059960619eae439  release/kernels/pathtrace-prod-pred/ops.txt
6a2d3a534d95b3aa04c8ad888210a32c0cdc33d1b47e7e1d1a4aac7fdfa14b1d  release/kernels/pathtrace-prod/kernel.bin
2eacacd9b2f4655adba15f7f8b756357cd1ed13cba04fc23044cf9736a6ed775  release/kernels/pathtrace-prod/kernel.s
153d34c255f20c25d66d293d7bf81b368cde711268e0cfb6196dc3637ee55d5f  release/kernels/pathtrace-prod/launch.txt
00c45d601452f9f641d10f9f26bb598f9507147d7d83e4a27280b70cb553078b  release/kernels/pathtrace-prod/ops.txt
aacbffaa88c6e6a9d921371ed2515f1a9bda5aec91542b73e18aa8a260c3f478  release/kernels/pathtrace-spp1/kernel.bin
c67edd74d86080db6c6c44fd5d855da1392e649dbc50c1e89bc86b4734de64b5  release/kernels/pathtrace-spp1/kernel.s
3345140e428bc707f6973f6c399eb1007eb793f7cfe1573e22f5356a3d27ad6e  release/kernels/pathtrace-spp1/launch.txt
82cea920b6583ee6c5e9b0727091ac6e6b9f94f0e195a9c152dbec3c37291c9c  release/kernels/pathtrace-spp1/ops.txt
aacbffaa88c6e6a9d921371ed2515f1a9bda5aec91542b73e18aa8a260c3f478  release/kernels/pathtrace/kernel.bin
ab425df296028af4f4e83239249428b38b5225f04dc9b77b2b53c356ff27ae17  release/kernels/pathtrace/kernel.s
104f68887de0283bd4a1f320a8841adb1ad7fa05345cc7c04df30af94445cfcc  release/kernels/pathtrace/launch.txt
a4884a52e293f91d4d1006e0318613fdf80c86c5dac85dd605bf9689d3b3356f  release/kernels/pathtrace/ops.txt
55692c6f2892911fdb8eea64461959ea7ae998b112c9ab0ccb62ddef4179f955  release/kernels/rope-diverged-128/kernel.bin
df9c4688ed9321d3f977993f6d03a364d458f8ae35d5186f843b92b76fcaab4a  release/kernels/rope-diverged-128/kernel.s
cd6e4dd7ad4b66dec0f8fe36db37284e23f73b7fcddc276bc1b5d23abc6e8db6  release/kernels/rope-diverged-128/launch.txt
a3a32642b4a5e200c39eaff1dab14119ba80a17df757af789c9c4d00aecb2b6d  release/kernels/rope-diverged-128/ops.txt
55692c6f2892911fdb8eea64461959ea7ae998b112c9ab0ccb62ddef4179f955  release/kernels/rope-diverged/kernel.bin
fbfcb368dccd1af24556987d1976f6402a9b8ee536a8ade0b1baaf49292704f3  release/kernels/rope-diverged/kernel.s
5c7b34b124a0c4cf54d459358ba893ee7472a4b6b1a521405c81e48b6bec383c  release/kernels/rope-diverged/launch.txt
70d15fc582125168c45ea6791553ab23f84bc7430e3c0c10598aa0161b378381  release/kernels/rope-diverged/ops.txt
55692c6f2892911fdb8eea64461959ea7ae998b112c9ab0ccb62ddef4179f955  release/kernels/rope/kernel.bin
364c1828facf33d888bab0765b7a4c0d8bef78729e67e6daebd2f2ac5cd792f3  release/kernels/rope/kernel.s
8cc99d296e8699770bef9fc2a9b899f583938e2982011d053cac96ab08ba2e5c  release/kernels/rope/launch.txt
0271b00affcf9ddc15defd45405f234ae4305469b40a90b31dd0521a1161d434  release/kernels/rope/ops.txt
62f2e40e255e8fa10a7dfb9fda592781116dcb7e6a67707cdc073bf1622d1dab  release/kernels/sgemm-128/kernel.bin
05cf03a5c500f4ae8af75cacad2424847e1f2fdd07348238b96725c413326c3d  release/kernels/sgemm-128/kernel.s
4662f80b4969cb7599132d0c60367075df404af58de8bb4c17a977e367b0e148  release/kernels/sgemm-128/launch.txt
b87678c46e15700293b132a9bc369408c5a6e76a4cd94b74966abd10eba50489  release/kernels/sgemm-128/ops.txt
44d988bf3cee4dd133bfc7a3a023706a979cb4dd9009de312c06830d64e03118  release/kernels/sgemm-n256/A.bin
ff8079c3355f182d7109b769ae763fa9a1ee3e70db9a7d8f6680926af70aa82d  release/kernels/sgemm-n256/B.bin
8fad401e9266abd515f291838bd213f0ea4932529e5801f17be20bc568213112  release/kernels/sgemm-n256/kernel.bin
e56061cdcd5a4ad0f5b6402353c884d65475ba2eef6681cc405d150a54d111c5  release/kernels/sgemm-n256/kernel.s
ce9d595be9d481126f80c85813d9cb445e008a1696ea4c6f171d4cdf418ee660  release/kernels/sgemm-n256/launch.txt
e97aa07ad7a3e119fe17d4d99015eb6849e192ff85f861adf5da93d1584fdbcf  release/kernels/sgemm-n256/ops.txt
069ebf9fd27e487474a337de456904de4635d14aedbb7ee4e7ee0d21aa28651e  release/kernels/sgemm-n512/A.bin
d95edea6b5c1327bb8a86831528c25f7d1260e3f240f26009e2c6569d7062842  release/kernels/sgemm-n512/B.bin
8fad401e9266abd515f291838bd213f0ea4932529e5801f17be20bc568213112  release/kernels/sgemm-n512/kernel.bin
228a085ea38768c9d10f2ee142a23b85d11095e6d27e44ab35b5e8c0b3301cf5  release/kernels/sgemm-n512/kernel.s
7b62a74c5973151b312423412d62ec445805c02736d8641ec35b2773523f937a  release/kernels/sgemm-n512/launch.txt
e971060e705e44f4bc93aff74ecfef59f947e5d40467d175f0fc2073ea0b51a4  release/kernels/sgemm-n512/ops.txt
153f032345d891c1cff2e5ca695df4f9863c82c26b3461546f19ad0e04bfc32f  release/kernels/spinwarp/kernel.bin
b31571efc6b3a58c846fb3c0f43ebbcdab51e51c6aebf1e3397870a263ac9d75  release/kernels/spinwarp/kernel.s
11818295866182d12971fd6b0947eb3d0eeddd640621f061519f00e8d2270336  release/kernels/spinwarp/launch.txt
067c7a1ebd8b37aa9cad76c4d48355395330584f19ae4cca672626eec4988f54  release/kernels/spinwarp/ops.txt
70ffd3f3d83606f70711b72411e289e07b887c47a948bf7c4ab1ee5e0492a4dd  release/kernels/syu_barcount1/kernel.bin
4ae1e55047d596d69f1499997f09dc13e92258e53e2164110a796920f45f3b96  release/kernels/syu_barcount1/kernel.s
bb7be41bfb8a2efcdb03afb0dfd607c6deb802ee75676cc2d3be83e19c500022  release/kernels/syu_barcount1/launch.txt
3254415226c7078b476b71e102f0e393ca654da427a04b2ec5c34e69af68f791  release/kernels/syu_barcount1/ops.txt
6de1d023c55c4d59ec8b8ea62bb16afb1355ff773485be5ff9816d545952687d  release/kernels/syu_initover/kernel.bin
c9ea2ef8f8bcfac7e006de094a08e24a558dfcb500796d50747d58f6e5a06801  release/kernels/syu_initover/kernel.s
3c6f7cbe2ceec17f720a39ddc2477a7c9c39f85e4fcd1fa6eeb8e496731faf18  release/kernels/syu_initover/launch.txt
615cfd1f7d3128b24d1ca56167cb851a89adf61a159097fbc48813da3c322313  release/kernels/syu_initover/ops.txt
482a514cf36607a0a73cf4bb1644bb03169132b727aef6f74564c656a4f416ae  release/kernels/syu_partexit/kernel.bin
507e368d5444f9aa58618363d300a528f03a148c00fed3c493fe1d5aca9a355c  release/kernels/syu_partexit/kernel.s
bbbad5385a0c75b2e1a61fb678d4db31b096deac570248d9d6aeb0afff6144e0  release/kernels/syu_partexit/launch.txt
1316c3f2bc7321198564fb347b918f0bf525964bd7cf325c15583fbc638aee6b  release/kernels/syu_partexit/ops.txt
16d86fc53b2628a3222d1678054215a72d08ade45f0cf23d8b80f661b1dea936  release/kernels/transpose-128/kernel.bin
34b90c3173149c7b90c446d8e21b9b420c7cd6a483c51b548f39dc98f6e03b2d  release/kernels/transpose-128/kernel.s
76f1aa154759173681fcf45a6478eb779159075cd2fe3d6efd3db8b5c0b593e9  release/kernels/transpose-128/launch.txt
a6fa501c4e7c34771377aa9633d57416a9338f4029e5e5475d8d8de675592157  release/kernels/transpose-128/ops.txt
b39d9710bd999235fb61279d6d83af6fbafbcba383377caa06e90158493a058f  release/kernels/transpose-n128/in.bin
af3c0afe741383da17526c620f6b6712c641deab9b900e86148877e7bcb9085b  release/kernels/transpose-n128/kernel.bin
a3fbeb04a8dc15bd3ea4f0153a0c5b22dbe9f001f41726e81f6b08f42732f1d6  release/kernels/transpose-n128/kernel.s
635162d01f78df064d6b9b1d05b856f08608c7e5e4f49c91f0828838cd04e784  release/kernels/transpose-n128/launch.txt
10851945b9cfb2eb07d505bd22aaa3fd8ccdf34b97be5523d17dbac9bb8bae0e  release/kernels/transpose-n128/ops.txt
66b489ae8d4dea3dd66906dd0f204b9c6b90e7d5c4f7dab845184a2236202a8f  release/kernels/transpose-n256/in.bin
af3c0afe741383da17526c620f6b6712c641deab9b900e86148877e7bcb9085b  release/kernels/transpose-n256/kernel.bin
d18e0255a94d307cc2f2ae49ef5de916ef820acb89533e5c5f0bd5ed7c0c8848  release/kernels/transpose-n256/kernel.s
7954bd4ca907960ca438498ba515f8ef57c512a844c211a82fa05fc7547f979b  release/kernels/transpose-n256/launch.txt
99a0d3670f732ac9675dd71f0063beeced44339b3fd5404c97729474d84fc830  release/kernels/transpose-n256/ops.txt
22754392b410a139a1d31728b63c0a67c4755ffbfa504ec6d30aca3693afe5fe  release/kernels/transpose-n512/in.bin
af3c0afe741383da17526c620f6b6712c641deab9b900e86148877e7bcb9085b  release/kernels/transpose-n512/kernel.bin
c7d5858e54f1a73455d55dcecfa102f319da2ac9166949b23223697b1cdd70b9  release/kernels/transpose-n512/kernel.s
6ec6d506fb6dee3b47e36c25f67f37af9ab1f19085dde7c56c644496cd25aab0  release/kernels/transpose-n512/launch.txt
b5deadbd36db1c6f76a756deaeaf0111b0f5b7bd3f23e3dde605f882313bdd33  release/kernels/transpose-n512/ops.txt
c8d8090adf764c21827d11f7303633e760250cac0003dfd387b6b6e802d1a156  release/kernels/vadd16-128/kernel.bin
8ee3e5ceb195ef6a03a1effc39baa96532ca5cd07bf7a48bc90167012d16c73f  release/kernels/vadd16-128/kernel.s
72660b94cd8082519ac5f57bb541d5b93134d6a632fdd718a77df4fbb7d5917d  release/kernels/vadd16-128/launch.txt
5646067f1c2649a41ee66c3b6cc64133c813e12351d3a447dc1f916cc274d566  release/kernels/vadd16-128/ops.txt
540d846994fb72a527818b45292f9bc90e356e26c54596717fd9f6edd742a2e5  release/kernels/vadd16_loop-128/kernel.bin
12c2195af34661eabcd050c6caa7216565cc3b04132a4ba43ef709adb46384b1  release/kernels/vadd16_loop-128/kernel.s
5c9eaa725d9a2e93f8cd9ccf92498f24faa030da7df9e45018f0eb029a34b57c  release/kernels/vadd16_loop-128/launch.txt
b0448db479d4bd92734cf69ccf63ad05f9e289f9610d0b03c2363a5e42bdf09d  release/kernels/vadd16_loop-128/ops.txt
44fb424c3c34b5d4a3b2b488b3d24099cb4a45e25ee9841937c15264aba47af4  release/verify.log
```
