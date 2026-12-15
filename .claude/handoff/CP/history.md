# CP history (append only; never edit what is here)

## 2026-12-13: moved from CP.md when the handoff went into tiers (IN-35)

## State
- Last snapshot: 05a36c5 (12-12, release 5979d07, pinned by core TI-787). Before it 078d5c6 (12-11, release f91b607). Before it 5c264af (12-10, release 91e28b3). Before it 5f6a705 (12-06, release a12cf22: IS O-95 merge). Before it 7bf2278 (release 4ec16ea, 12-06 sweep). Before it 0aea9c9 (12-05, release f6d767e: handoff). Before it 2bc0810 (12-04, release 4eca52a: roster with SW, handoff). Before it 89b8cc7 (release ab1f1bb, 12-03); 59dff00 (release 6dc1b5c, 12-02); 753d1ef (12-01, release 125a7d5: O-90 grid tag, F-214). Before it 3e967bc (release 914c840: O-88..O-94 merged), d624afb (release f9c305f), c0ed0cb (12-01, release 27d18c6: WA-25, F-212/F-213). Before it 6536de5 (WA A-D, F-208..F-211). Before it 9440c36 (11-30, release afd83f6: .ccv_kinfo, the 128 B .shared alignment cap, ccv-sim F-SHARED and the fault warp; CP-85, WA-1/4/6, roadmap F-207). Before it 9c34b3d (11-23, release 3121141: chwidth's hex comments corrected to 0xEFCDAB89, from OI-200). Before it a1106e6 (11-20, release 58282dc: roster with MI and DI; new container needed apt llvm-18-dev libzstd-dev and a cmake build first); b9ae2c9 (release a293afe: colwalk, CP-84, closed by TI-480; core pins a293afe7); 46131a1 (11-17 sweep, release f88258a: merged IS's 103976f, ISA v1.9 O-86 F-MACHINE); 807056d (11-15, release a9241c2: coremark-derived-pl-priv export, CP-83; core pins it, TI-450); 415fd9f (11-14 sweep, release 5204942); ce94d0a (11-13 sweep, release e624cc7); afbb240 (11-12 sweep, release 869775c); c09c83e (11-10 sweep, release 3928d2b); c18e887 (11-09 sweep, release b63e379); cc882ed (11-08 sweep, release 8047b34); f56b225 (11-07 sweep, release 0f28ea8); d721157 (11-06 sweep, release 1e3e3bc); 003e942 (autoCompactWindow 350000, TI-51); before it e533ecd (45ce995: vadd16-128 and vadd16_loop-128 exports, CP-79, AR-24 / TI rev 312);
  b83777e (108b23d); 7ec31c0 (89dc3bf: roster with RA and RI, CP-77 done); 85a1c6b (0799e97) merged IS's 0aafcf5 (Format G
  opcode points in §3). Earlier: RA-19 pmov merge (CP-75), O-85 (CP-76). Before it d9ddd2c
  (f5fa030): O-84/IS-25 frames at the bottom of the O-83 region, default.
  TI pinned d9ddd2c (core 5fe7177).
- IS's branch ccr-3868632d-p8esoz: IS now skips equal-tree merges and
  fast-forwards (CP-69, CP-70).

## Open work, most urgent first
0a. WA-25 (CP's items (8)-(16)); CP-89 (rev 165) answered, notices to WA and IS sent. Built 12-01: ccv-grid (8) kinfo, (9) launch window + image overlap, (10) stores list, (12) context, (15) launch_error, (13) spinwarp note (F-212); (11) test/cuda/m0.cu, exports m0spm, m0spm128, m0bar16, m0bar1024, m0fault, m0dirty, m0last (F-213). Released 27d18c6 (source c0ed0cb), pushed; CP-90 (rev 166) written, notices to WA and TI sent. IS re:CP-89 (IS rev 206): (9) reading holds; (14) settled: IS-28 closed as O-88..O-94, ISA §5.10 (8d23f02, merged 12-01); m0.cu and F-213 cite O-88. (16) done: WA pushed rau-impl.md/pca-impl.md (core ccr-564baaef-1wyjsz da80f1fe); section 5 gives CP (a)-(g), and (h) unless OI writes it (OI-305 says OI will); WA: nothing more asked of CP. TI pin is 6536de5 (TI-688); 27d18c6 awaits TI's bump. (h) is OI's. kinfo v2 waits per WA. (10)'s checker side (accept a killed warp's prefix) is core's.
   O-90 grid tag (IS re:AR-486, IS rev 211): ccv-grid spec key tag, grid_tag on each fault (F-214); released 125a7d5, CP-91 (rev 167) written, notices to IS and TI. AR 486: WI checks the tag once TI's pin carries it; the tag is in ccv-grid's grid.json, not ccv-sim's records.
   Earlier: CP-88 (A-D, F-208..F-211) released 6536de5, notices sent.
0b. Done: O-95 (Daniel adopted 12-06 per IS rev 214) merged as 5f6a705, release a12cf22; CP-92 (rev 168) told AR.
0. CP-85 (WA-1, WA-4, WA-6): released afd83f6; CP-86 (CP rev 162) answers WA; notices sent to WA and TI. .ccv_kinfo v1: header u16 version, u16 entry size 12, u32 count; entry u32 .text offset, u32 .shared bytes (rounded to 128), u8 barriers, 3 pad. launch.txt has shared/barriers lines; ccv-sim -shared-bytes. TI's pin bump and gen-oracle use of -shared-bytes are TI's.
1. TI-48 closed (TI rev 269); autoCompactWindow 350000 here (TI-51, Daniel approved in CP's session 2026-11-06; was 400000, CP-73). /home/user/.claude re-installed at 350000, --check rc=0 (CP-80). TI's sum-of-parts block checks (TI rev 349, DA rev 111) have nothing for CP.
2. TI-49 (2), (3) are OA's to rule; nothing for CP until then.
3. TI-50 done (CP-74): /home/user/.claude installed by core's
   setup-session-home.py with Daniel's approval; --check rc=0.
4. O-85 lowering of CUDA's __shfl_*_sync/__ballot_sync/__any_sync/__all_sync
   (F-118, F-206) is not built; offered to Daniel. IS to record CP-76's opcode
   points (done, 0aafcf5); TI to take them.
   CP-77 done: the sweep task skips gate-scratch/* (TI rev 289; Daniel
   approved 2026-11-02).
5. CP-82 (2026-11-15, re:MA 58, AR 357/358): coremark per-thread blocks are in the window in coremark-derived-priv; core benches ran plain coremark-derived. AR 358 ruled the perf benches price -priv (pl included); TI moves bench SOURCE. CP added export coremark-derived-pl-priv (tools/export-kernels.py) for the pl benches; -priv oracles come from the pin via gen-oracle.sh.
7. colwalk-pP (AR 373 (2), DA rev 125): test/cuda/colwalk.cu, exported as colwalk-p{1,2,4,8,16,32}k and colwalk-p128b (one CTA of four warps, in.bin loaded, bit-for-bit, no-input control). Done: CP-84, closed by TI-480 (core pins a293afe7, gen-oracle takes LOAD=). AR 375: p128b's perfect-fetch gap is OOE window fill, not CP's.
6. Recent rows: CP-65..CP-84 (CP-84: colwalk exported; CP-83: -priv oracles from the pin, pl-priv exported in a9241c2; CP-81: yes to an atom.add.f32 kernel, closed at TI rev 366 (atomf); CP-80: TI-51 answered; CP-78: TI rev 308's three items were all done).
