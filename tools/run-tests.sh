#!/usr/bin/env bash
# Step 2 gate: kernels assemble, execute, and produce correct results.
set -uo pipefail
cd "$(dirname "$0")/.."

AS=tools/ccv-as.py
JSON=build/generated/CCV.json
SIM=build/ccv-sim
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
fail=0

if [ ! -x "$SIM" ] || [ ! -f "$JSON" ]; then
  echo "  build not present -- run cmake --build build"; exit 1
fi

# --- elementwise: c[i] = a[i] + b[i] --------------------------------------
# a[i] = 10i, b[i] = i+1, so c[i] = 11i + 1.
run_elementwise() {
  local n=$1 label=$2
  python3 "$AS" "$JSON" test/elementwise.s "$TMP/ew.bin" >/dev/null || return 1
  local args=(-poke 0x20000=32 -poke 0x20004=$n
              -poke 0x20008=5 -poke 0x2000c=3 -poke 0x20010=4)
  for i in $(seq 0 31); do
    args+=(-poke $((0x30000 + i*4))=$((i*10)) -poke $((0x40000 + i*4))=$((i+1)))
    args+=(-poke $((0x50000 + i*4))=4294967295)      # poison c[]
  done
  for i in $(seq 0 31); do args+=(-peek $((0x50000 + i*4))); done

  local out; out=$("$SIM" "$TMP/ew.bin" "${args[@]}" 2>&1) || { echo "$out"; return 1; }
  local bad=0
  for i in $(seq 0 31); do
    local got want
    got=$(echo "$out" | grep -oP "\[0x$(printf %x $((0x50000 + i*4)))\] = \K\d+")
    if [ "$i" -lt "$n" ]; then want=$((11*i + 1)); else want=4294967295; fi
    if [ "$got" != "$want" ]; then
      echo "    lane $i: got $got, want $want"; bad=1
    fi
  done
  if [ $bad -eq 0 ]; then
    echo "  PASS  $label ($(echo "$out" | grep -oP 'executed \K\d+') issue groups)"
  else
    echo "  FAIL  $label"; return 1
  fi
}

echo "  --- frontend and kernel ABI ---"
./tools/check-kernel-args.sh || fail=1

echo
echo "  --- functional simulator ---"
run_elementwise 32 "elementwise, all 32 lanes active"        || fail=1
# n < 32 makes lanes n..31 take the guard branch. They diverge from the rest and
# never rejoin -- there is no bracket and nothing forces reconvergence (§1).
run_elementwise 20 "elementwise, 20 of 32 lanes (divergence)" || fail=1
run_elementwise  1 "elementwise, 1 of 32 lanes (max divergence)" || fail=1

# --- O-24 addendum: por Pd, !Pd, Pd re-materialises from a MIXED mask -------
# The in-loop case. A second compare in a loop body faces a predicate already
# holding a partial mask; all 32 lanes must come back true.
run_remat() {
  python3 "$AS" "$JSON" test/predicate-remat.s "$TMP/rm.bin" >/dev/null || return 1
  local args=(-poke 0x20000=16)
  for i in $(seq 0 31); do args+=(-peek $((0x50000 + i*4))); done
  local out; out=$("$SIM" "$TMP/rm.bin" "${args[@]}" 2>&1) || { echo "$out"; return 1; }
  local bad=0
  for i in $(seq 0 31); do
    local got
    got=$(echo "$out" | grep -oP "\[0x$(printf %x $((0x50000 + i*4)))\] = \K\d+")
    [ "$got" = "99" ] || { echo "    lane $i: got $got, want 99"; bad=1; }
  done
  [ $bad -eq 0 ] && echo "  PASS  predicate re-materialisation from a mixed mask" \
                 || { echo "  FAIL  predicate re-materialisation"; return 1; }
}
echo
echo "  --- predicate idiom (O-24) ---"
run_remat || fail=1

# --- per-register element width (F-3) --------------------------------------
# Written in assembly because the backend cannot yet produce narrow-width code;
# this pins the SEMANTICS the chwidth-insertion pass will be built against.
run_chwidth() {
  local tmp; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' RETURN
  python3 tools/ccv-as.py build/generated/CCV.json test/chwidth.s "$tmp/c.bin" \
    >/dev/null 2>&1 || { echo "  FAIL  chwidth.s did not assemble"; return 1; }
  local out
  out=$(build/ccv-sim "$tmp/c.bin" -poke 0x30000=0x0003BEEF \
        -peek 0x30010 -peek 0x30020 -peek 0x30030 2>&1)
  local narrow wide shared
  narrow=$(echo "$out" | sed -n 's/.*\[0x30010\] = \([0-9]*\).*/\1/p')
  wide=$(echo   "$out" | sed -n 's/.*\[0x30020\] = \([0-9]*\).*/\1/p')
  shared=$(echo "$out" | sed -n 's/.*\[0x30030\] = \([0-9]*\).*/\1/p')
  # 0xBEEF + 3 = 0xBEF2, wrapped at 16 bits and stored as two bytes.
  if [ "$narrow" != "48882" ]; then
    echo "  FAIL  16-bit add/store gave $narrow, want 48882 (0xBEF2)"; return 1
  fi
  echo "  PASS  16-bit load, add and store (transfer size follows chwidth)"
  # R2 held 0xEFCDAB89 before being narrowed. Widening must clear the exposed
  # bits: anything but 0x0000BEF2 here means the machine hands back whatever
  # last occupied that slice of the register file -- another warp's data, or
  # the previous kernel's. This is the security property, not a nicety (O-38).
  if [ "$wide" != "48882" ]; then
    echo "  FAIL  widened register read $wide, want 48882 (0x0000BEF2)."
    if [ "$wide" = "4023238386" ]; then
      echo "        Got 0xEFCDBEF2 -- the stale top half survived the width"
      echo "        change. That is a cross-context register-file leak (O-38)."
    fi
    return 1
  fi
  echo "  PASS  widening clears the exposed bits -- no stale data (O-38)"
  # A 16-bit .shared store into zeroed memory must leave the next halfword
  # alone. §3 takes transfer size from rdata's chwidth in .shared exactly as in
  # .global; these two were on the simulator's width-aware list while still
  # calling read32/write32, which the list vouched for and nothing checked.
  if [ "$shared" != "43981" ]; then
    echo "  FAIL  16-bit .shared store read back as $shared, want 43981 (0x0000ABCD)"
    echo "        A larger value means the store wrote more than two bytes."
    return 1
  fi
  echo "  PASS  16-bit .shared store writes two bytes, not four"
}
echo
echo "  --- per-register element width ---"
run_chwidth || fail=1

# --- call and ret (F-21) ----------------------------------------------------
# Hand-written, because the backend cannot emit a call yet: this pins the
# semantics LowerCall is built against. Every lane is checked, and each
# control mutates one thing the semantics depend on and must change an answer.
call_results() {   # $1 = binary; prints "direct nested indirect link" per lane
  local args=(); for i in $(seq 0 31); do for w in 5 6 7 8; do
    args+=(-peek $((w * 0x10000 + i*4))); done; done
  "$SIM" "$@" "${args[@]}" 2>&1
}
run_call() {
  python3 "$AS" "$JSON" test/call.s "$TMP/call.bin" >/dev/null || return 1
  local out; out=$(call_results "$TMP/call.bin") ||
    { echo "$out"; echo "  FAIL  call.s did not run to completion"; return 1; }
  local bad=0 i got want
  for i in $(seq 0 31); do
    for pair in "5:$((3*i + 1))" "6:$((3*i + 101))" \
                "7:$(( i % 2 ? i + 7 : 3*i + 1 ))" "8:$((0x1000 + 8))"; do
      local w=${pair%%:*}; want=${pair#*:}
      got=$(echo "$out" | grep -oP "\[0x$(printf %x $((w * 0x10000 + i*4)))\] = \K\d+")
      [ "$got" = "$want" ] || { echo "    lane $i window $w: got $got, want $want"; bad=1; }
    done
  done
  [ $bad -eq 0 ] || { echo "  FAIL  call and ret"; return 1; }
  echo "  PASS  call/ret: value return, two link registers nested, divergent indirect"
  echo "        return, link = byte address of the next instruction (32 lanes)"
  # Controls: outer returning through R14 (its callee's link, not its own);
  # the indirect stub returning through R6 rather than the target register;
  # a callee that never returns its value. Each must fail.
  local c ok=1
  for c in 's/C_RET      208 /C_RET      224 /' 's/^stub:   C_RET      80/stub:   C_RET      96/' \
           's/^        ADDI       R1, R1, 100/        ADDI       R4, R1, 100/'; do
    sed "$c" test/call.s > "$TMP/callm.s"
    cmp -s test/call.s "$TMP/callm.s" && { echo "  FAIL  control '$c' did not apply"; ok=0; continue; }
    python3 "$AS" "$JSON" "$TMP/callm.s" "$TMP/callm.bin" >/dev/null 2>&1 || continue
    if [ "$(call_results "$TMP/callm.bin")" = "$out" ]; then
      echo "  FAIL  control '$c' left every answer unchanged"; ok=0
    fi
  done
  [ $ok -eq 1 ] && echo "  PASS  three mutated call sequences each change an answer" || return 1
  # §3 (v1.8, 3013036): ret is {PC[47:32], rs}, a concatenation under its own
  # 4 GiB window. Loaded above 4 GiB, a zero-extending ret leaves the image.
  local hi; hi=$(call_results "$TMP/call.bin" -code-base 0x100001000) ||
    { echo "$hi"; echo "  FAIL  call.s loaded at 0x1_0000_1000 did not run"; return 1; }
  [ "$hi" = "$out" ] && echo "  PASS  the same answers loaded at 0x1_0000_1000: ret keeps its 4 GiB window" \
                     || { echo "  FAIL  call.s gives different answers loaded above 4 GiB"; return 1; }
  # AR-24 (b): the stub's ret sends even lanes to one callee and odd lanes to
  # the other, so the oracle records it as the hardware issues it, a pass per
  # target, lowest lane first: all 32 lanes issue and the even ones return,
  # then the odd ones issue and return. The control is one pass for all.
  # The stub's ret (`C_RET 80`, ret R5), by its offset in the image.
  local stub ctl
  stub=$(printf 0x%x $((0x1000 + $(python3 tools/ccv-dis.py "$JSON" "$TMP/call.bin" |
                                   grep -m1 -oP 'C_RET\s+80\s+# \K0x[0-9a-f]+'))))
  passes() {
    "$SIM" "$TMP/call.bin" -oracle "$TMP/call.jsonl" "$@" >/dev/null 2>&1 || return
    python3 -c 'import json, sys
pc = int(sys.argv[2], 16)
print(" ".join("%x/%x" % (r["mask"], r["taken"]) for r in map(json.loads, open(sys.argv[1]))
               if r.get("kind") == "return" and r["pc"] == pc))' "$TMP/call.jsonl" "$stub"
  }
  got=$(passes); ctl=$(passes -ccv-test-ret-one-pass)
  if [ "$got" = "ffffffff/55555555 aaaaaaaa/aaaaaaaa" ] && [ "$ctl" = "ffffffff/ffffffff" ]; then
    echo "  PASS  a ret to two targets is two passes in the oracle, lowest lane's first (AR-24 (b); control: one)"
  else
    echo "  FAIL  ret passes: got '$got', want 'ffffffff/55555555 aaaaaaaa/aaaaaaaa' (control '$ctl')"; return 1
  fi
}
# --- ld.pred / st.pred (IS-15) -----------------------------------------------
# The backend spills predicates through these, and until IS-15 the simulator
# could not execute them. Positional frame, whole-warp words, lane 0's base.
run_pred_spill() {
  python3 "$AS" "$JSON" test/pred-spill.s "$TMP/ps.bin" >/dev/null || return 1
  local out; out=$("$SIM" "$TMP/ps.bin" -peek 0x90040 -peek 0x90044 -peek 0x90048 \
                   -peek 0x90020 -peek 0x90038 -peek 0x90030 2>&1) ||
    { echo "$out"; echo "  FAIL  pred-spill.s did not run"; return 1; }
  local bad=0 pair a want got
  for pair in 90040:255 90044:65535 90048:16777215 90020:65535 \
              90038:4294967295 90030:65535; do
    a=${pair%%:*}; want=${pair#*:}
    got=$(echo "$out" | grep -oP "\[0x$a\] = \K\d+")
    [ "$got" = "$want" ] || { echo "    [0x$a]: got $got, want $want"; bad=1; }
  done
  [ $bad -eq 0 ] && echo "  PASS  ld.pred/st.pred: positional frame, whole-warp words, a clobbered predicate restored" \
                 || { echo "  FAIL  ld.pred/st.pred"; return 1; }
  # O-62, O-63: a diverged group's reload and store leave the other group's
  # lanes alone, in the register and in the word.
  python3 "$AS" "$JSON" test/pred-merge.s "$TMP/pm.bin" >/dev/null || return 1
  out=$("$SIM" "$TMP/pm.bin" -peek 0x90040 -peek 0x90050 2>&1) ||
    { echo "$out"; echo "  FAIL  pred-merge.s did not run"; return 1; }
  local r=$(echo "$out" | grep -oP "\[0x90040\] = \K\d+") w=$(echo "$out" | grep -oP "\[0x90050\] = \K\d+")
  [ "$r $w" = "4294901760 0" ] && echo "  PASS  ld.pred and st.pred move only the issuing group's lanes (O-62, O-63)" \
                               || { echo "  FAIL  predicate transfers under divergence: got $r $w, want 4294901760 0"; return 1; }
  # MI-240 (O-79): an 8-bit and a 16-bit rbase contribute their elements. The
  # control reads them at 32 bits, which addresses other windows.
  python3 "$AS" "$JSON" test/pred-narrow-base.s "$TMP/pnb.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/pnb.bin" -peek 0x90040 -peek 0x90048 2>&1 | grep -oP '\] = \K\d+' | xargs)
  ctl=$("$SIM" "$TMP/pnb.bin" -peek 0x90040 -peek 0x90048 -ccv-test-address-full-width 2>&1 | grep -oP '\] = \K\d+' | xargs)
  [ "$got" = "255 255" ] && [ "$ctl" != "255 255" ] \
    && echo "  PASS  ld.pred and st.pred through an 8- and a 16-bit rbase use its element (MI-240, O-79; control reads 32 bits)" \
    || { echo "  FAIL  pred-narrow-base: got '$got', want '255 255' (control '$ctl')"; return 1; }
}
run_collectives() {
  # O-85 (RA-20): what the collectives compute. Each control changes only the
  # answers its rule decides.
  python3 "$AS" "$JSON" test/collectives.s "$TMP/col.bin" >/dev/null || return 1
  local peeks="-peek 0x30000 -peek 0x30014 -peek 0x4007c -peek 0x50010 -peek 0x6000c -peek 0x60050 -peek 0x70000 -peek 0x70050 -peek 0x90404 -peek 0x90408 -peek 0x9040c"
  local f got ok=1
  for f in "" -ccv-test-shfl-wrap -ccv-test-collective-issue -ccv-test-unballot-lowest; do
    got=$("$SIM" "$TMP/col.bin" $peeks $f 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
    case "$f" in
      "") want="0 4 31 5 6 20 0 119 4294967280 65535 4294901760 " ;;
      -ccv-test-shfl-wrap) want="31 4 0 5 6 8 0 119 4294967280 65535 4294901760 " ;;
      -ccv-test-collective-issue) want="0 4 31 5 6 20 4294901760 119 4294967280 0 4294967295 " ;;
      -ccv-test-unballot-lowest) want="0 4 31 5 6 20 0 119 4294901760 65535 4294901760 " ;;
    esac
    [ "$got" = "$want" ] || { echo "  FAIL  collectives ${f:-(none)}: got '$got', want '$want'"; ok=0; }
  done
  [ $ok = 1 ] && echo "  PASS  shfl up/down/bfly and the register index, vote, ballot and the diagonal unballot (O-85; controls: wrap, issue mask, lowest lane)"
  [ $ok = 1 ]
}
run_barphase() {
  # SA-1 (CP-98, CP-100): bar.wait.phase on a counted barrier, one counted
  # arrive split across two phases, diverged groups of one warp arriving in
  # different phases, a warp waiting by parity 1, 0, 1 without arriving.
  # Every out word is exact; the control inverts the parity compare (PTX's
  # sense), under which a wait passes early or the CTA deadlocks.
  python3 "$AS" "$JSON" test/barphase.s "$TMP/bp.bin" >/dev/null || return 1
  local want got ctl l
  want=$(for l in $(seq 0 31); do echo -n "$((100 + l)) "; done
         for l in $(seq 0 31); do echo -n "$((l < 8 ? 200 + l : 0)) "; done
         for l in $(seq 0 31); do echo -n "$((l >= 16 ? 300 + l : 0)) "; done)
  bp_run() {
    rm -f "$TMP"/bp.[678]
    "$SIM" "$TMP/bp.bin" -threads 64 -cta -dump 0x60000,128,"$TMP/bp.6" \
        -dump 0x70000,128,"$TMP/bp.7" -dump 0x80000,128,"$TMP/bp.8" "$@" >"$TMP/bp.log" 2>&1 || {
      head -1 "$TMP/bp.log"; return; }
    cat "$TMP/bp.6" "$TMP/bp.7" "$TMP/bp.8" | od -An -v -tu4 | xargs echo -n; echo -n " "
  }
  got=$(bp_run); ctl=$(bp_run -ccv-test-bar-phase-invert)
  if [ "$got" = "$want" ] && [ "$ctl" != "$want" ]; then
    echo "  PASS  bar.wait.phase: a counted arrive split across phases, diverged groups in different phases, parity 1/0/1 waits, 96 words exact (control: parity inverted, ${ctl:0:40}...)"
  else
    echo "  FAIL  barphase: got '${got:0:80}', want '${want:0:80}' (control: '${ctl:0:60}')"; return 1
  fi
}
run_barwait_unarrived() {
  # O-99 (SA-15 (b)): a bar.wait from a lane that never arrived passes at
  # once, before and after another barrier's completion. The control blocks
  # it as if the lane had arrived in phase 0, which deadlocks the CTA.
  python3 "$AS" "$JSON" test/barwait-unarrived.s "$TMP/bu.bin" >/dev/null || return 1
  local want got ctl t
  want=$(for t in $(seq 0 63); do echo -n "$((100 + t)) "; done
         for t in $(seq 0 63); do echo -n "$((200 + t)) "; done)
  bu_run() {
    rm -f "$TMP/bu.d"
    "$SIM" "$TMP/bu.bin" -threads 64 -cta -dump 0x60000,512,"$TMP/bu.d" "$@" >"$TMP/bu.log" 2>&1 \
      && [ -f "$TMP/bu.d" ] || { grep -m1 error "$TMP/bu.log" || head -1 "$TMP/bu.log"; return; }
    od -An -v -tu4 "$TMP/bu.d" | xargs echo -n; echo -n " "
  }
  got=$(bu_run); ctl=$(bu_run -ccv-test-wait-unarrived-blocks)
  if [ "$got" = "$want" ] && [ "$ctl" != "$want" ]; then
    echo "  PASS  bar.wait from a lane that never arrived passes at once, before and after another barrier completes, 128 words exact (O-99; control: ${ctl:0:60})"
  else
    echo "  FAIL  barwait-unarrived: got '${got:0:80}', want '${want:0:80}' (control: '${ctl:0:60}')"; return 1
  fi
}
run_syu_sa23() {
  # SA-23 (1), (2), (5) (TI-862 (3)): syu_barcount1, syu_initover and
  # syu_partexit, by hand. Each checks its words and its final epochs
  # (-bar-epochs, the core's barriers_end); each control must fail: a count
  # that drops an arrive's lanes past the nth changes barrier 1's epoch, an
  # init that does not re-check arrivals and an exit that re-checks no
  # barrier both deadlock.
  local k th nb want wepo got ctl extra l t ok=0
  sy_run() {  # kernel threads barriers dumps... -- flags
    local k=$1 th=$2 nb=$3; shift 3
    rm -f "${TMP:?}/sy.d" "${TMP:?}/sy.e"
    "$SIM" "$TMP/sy-$k.bin" -threads "$th" -cta -barriers "$nb" -shared-bytes 512 \
        -dump 0x60000,128,"$TMP/sy.d" -bar-epochs "$TMP/sy.e" "$@" >"$TMP/sy.log" 2>&1 \
      && [ -f "$TMP/sy.d" ] || { grep -m1 -o "deadlock" "$TMP/sy.log" || head -1 "$TMP/sy.log"; return; }
    echo -n "$(od -An -v -tu4 "$TMP/sy.d" | xargs) | $(xargs < "$TMP/sy.e")"
  }
  for k in barcount1 initover partexit; do
    python3 "$AS" "$JSON" "test/syu-$k.s" "$TMP/sy-$k.bin" >/dev/null || return 1
  done
  # (1): the first 32 words are warp 0's; barrier 1 ends at 128 phases.
  want="$(for t in $(seq 0 31); do echo -n "$((100 + t + 32)) "; done | xargs) | 0 0 0 0 1 128 0 2 1"
  got=$(sy_run barcount1 128 3); ctl=$(sy_run barcount1 128 3 -ccv-test-bar-count-drop)
  if [ "$got" = "$want" ] && [ "$ctl" != "$want" ] && [ "${ctl#* | }" != "${want#* | }" ]; then
    echo "  PASS  syu_barcount1: bar.init n = 1, 32 lanes in one arrive complete 32 phases, 4 warps end barrier 1 at epoch 128 (SA-23 (1); control: lanes past the nth dropped, epochs ${ctl#* | })"
  else
    echo "  FAIL  syu_barcount1: got '${got:0:60}... ${got#* | }', want '... ${want#* | }' (control: '${ctl#* | }')"; ok=1
  fi
  want="$(seq 100 131 | xargs) | 0 0 0 0 1 0 0 2 3 0 3 1 0 4 1"
  got=$(sy_run initover 64 5); ctl=$(sy_run initover 64 5 -ccv-test-bar-init-carry)
  local w1 ctl2
  ctl2=$(sy_run initover 64 5 -ccv-test-bar-init-no-recheck)
  w1=$("$SIM" "$TMP/sy-initover.bin" -threads 64 -cta -barriers 5 -dump 0x70000,128,"$TMP/sy.d1" >/dev/null 2>&1 \
       && od -An -v -tu4 "$TMP/sy.d1" | xargs)
  if [ "$got" = "$want" ] && [ "$w1" = "$(seq 100 131 | xargs)" ] && [ "$ctl" = deadlock ] && [ "$ctl2" = deadlock ]; then
    echo "  PASS  syu_initover: bar.init over 32 parked arrivals completes the phase at once with all 32 (O-102), an arrive past the count carries its later lanes and a second init over them completes with all 8, 64 words and 5 epochs exact (SA-23 (2); controls: init-carry $ctl, no re-check $ctl2)"
  else
    echo "  FAIL  syu_initover: got '${got:0:60}... ${got#* | }', out1 '${w1:0:40}', want '... ${want#* | }' (controls: '$ctl', '$ctl2')"; ok=1
  fi
  want="$(for l in $(seq 0 31); do echo -n "$((l < 16 ? 0 : 100 + l % 16)) "; done | xargs) | 0 0 1 0 1 1"
  got=$(sy_run partexit 64 2); ctl=$(sy_run partexit 64 2 -ccv-test-bar-no-exit)
  if [ "$got" = "$want" ] && [ "$ctl" = deadlock ]; then
    echo "  PASS  syu_partexit: lanes 0-15 of warp 0 exit while lanes 16-31 and warp 1 wait at the default barrier, and the exit completes the phase, words and epochs exact (SA-23 (5); control: bar-no-exit, $ctl)"
  else
    echo "  FAIL  syu_partexit: got '${got:0:60}... ${got#* | }', want '... ${want#* | }' (control: '$ctl')"; ok=1
  fi
  return $ok
}
run_bar_epochs() {
  # SA-22 (b), TI-859: -bar-epochs writes each allocated barrier's final
  # Epoch as '<ctaid> <id> <epoch>'. The control writes the launch state.
  python3 "$AS" "$JSON" test/barepochs.s "$TMP/be.bin" >/dev/null || return 1
  local want got ctl
  want="2 0 2 2 1 0 2 2 0 2 3 3 2 4 0 2 5 1 2 6 0 2 7 0"
  be_run() {
    rm -f "$TMP/be.txt"
    "$SIM" "$TMP/be.bin" -threads 64 -cta -barriers 8 -ctaid 2 -bar-epochs "$TMP/be.txt" "$@" >/dev/null 2>&1
    [ -f "$TMP/be.txt" ] && xargs < "$TMP/be.txt"
  }
  got=$(be_run); ctl=$(be_run -ccv-test-bar-epochs-launch)
  if [ "$got" = "$want" ] && [ -n "$ctl" ] && [ "$ctl" != "$want" ]; then
    echo "  PASS  -bar-epochs writes each allocated barrier's final epoch, 8 lines exact (SA-22 (b), TI-859; control: $ctl)"
  else
    echo "  FAIL  bar-epochs: got '$got', want '$want' (control: '$ctl')"; return 1
  fi
}
run_formatk_points() {
  # F-223 (IS rev 244, O-100): the eleven Format K points ISA v1.9 defines and
  # the compressor does not emit decode, disassemble and simulate; each result
  # beside its full-size twin or its value. Controls: min.s/max.s imm4
  # sign-extended changes max.s -5, 15; every new word with its opcode patched
  # to reserved point 29, and vote's [15:13] and ballot's [11] set, are
  # F-ILLEGAL.
  python3 "$AS" "$JSON" test/formatk-points.s "$TMP/fk.bin" >/dev/null || return 1
  local a peeks="" f got want ok=1 n=0 m off
  for a in 000 004 008 00c 010 014 018 01c 020 024 028 02c 030 404 408 40c; do peeks="$peeks -peek 0x90$a"; done
  for f in "" -ccv-test-k-signed-imm; do
    got=$("$SIM" "$TMP/fk.bin" $peeks $f 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
    case "$f" in
      "") want="57 57 44 44 4660 22136 4294967291 15 11 7 1 65535 4294901760 4294967295 0 4294967295 " ;;
      *)  want="57 57 44 44 4660 22136 4294967291 4294967295 11 7 1 65535 4294901760 4294967295 0 4294967295 " ;;
    esac
    [ "$got" = "$want" ] || { echo "  FAIL  formatk-points ${f:-(none)}: got '$got', want '$want'"; ok=0; }
  done
  python3 tools/ccv-dis.py "$JSON" "$TMP/fk.bin" --check >/dev/null 2>&1 || { echo "  FAIL  formatk-points: ccv-dis --check"; ok=0; }
  # Patch: opcode to 29 (|0x74 into [7:2], keeping [1:0]), or a spare bit.
  for m in "C_FADD_F1|op" "C_FMUL_F1|op" "C_LD_SHARED|op" "C_ST_SHARED|op" "C_MIN_SI|op" \
           "C_MAX_SI|op" "C_MOVI|op" "C_CALL|op" "C_VOTE_ANY|op" "C_VOTE_ALL|op" "C_BALLOT|op" \
           "C_VOTE_ANY|h:0x20" "C_VOTE_ALL|h:0x80" "C_BALLOT|h:0x08"; do
    off=$(python3 tools/ccv-dis.py "$JSON" "$TMP/fk.bin" | grep -m1 -P "^\S*\s+${m%%|*}\s" | grep -oP '# 0x\K[0-9a-f]+')
    [ -n "$off" ] || { echo "  FAIL  formatk-points: ${m%%|*} not in the listing"; ok=0; continue; }
    python3 -c "
import sys; d=bytearray(open(sys.argv[1],'rb').read()); o=int(sys.argv[3],16); k=sys.argv[4]
if k=='op': d[o]=(d[o]&3)|(29<<2)
else: d[o+1]|=int(k[2:],16)
open(sys.argv[2],'wb').write(d)" "$TMP/fk.bin" "$TMP/fkp.bin" "$off" "${m#*|}"
    got=$("$SIM" "$TMP/fkp.bin" 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
    [ "$got" = F-ILLEGAL ] || { echo "  FAIL  formatk-points: ${m%%|*} patched ${m#*|} got $got, want F-ILLEGAL"; ok=0; }
    n=$((n + 1))
  done
  [ $ok = 1 ] && echo "  PASS  the eleven Format K points decode, disassemble and simulate (F-223; controls: signed imm4, $n patched words F-ILLEGAL)"
  [ $ok = 1 ]
}
# --- O-112: every undefined opcode point is F-ILLEGAL at decode ---------------
run_undefined_points() {
  # Each template's opcode field ([10:6], or Format K's [7:2]) swept over its
  # range; the points that do not fault F-ILLEGAL must be exactly the defined
  # ones, so the defined points decoding is the sweep's other side.
  local t ok=1 n=0 got want r v
  for t in "ADDI R1, R2, 0|B|31|0 1 2 7 8 9 10 11 12 13 20 21 22" \
           "ADDI_P R5, 1, R5, 1|B|31|0 1 2 7 8 9 10 11 12 13" \
           "SETP_EQ_NPI P0, R9, R2, 1|B|31|0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15" \
           "MOVI R3, 1|B|31|0" "LD_GLOBAL_P R4, 0, R3, 0|B|31|0" \
           "C_EXIT 0|K|47|0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 32 33 34 35 36 37 38 39 40 41 42"; do
    IFS='|' read -r ins kind hi want <<< "$t"
    printf '        %s\n        C_EXIT       0\n' "$ins" > "$TMP/up.s"
    python3 "$AS" "$JSON" "$TMP/up.s" "$TMP/up.bin" >/dev/null || return 1
    python3 -c "
import sys; d=open(sys.argv[1],'rb').read(); k=sys.argv[2]
for v in range(int(sys.argv[3]) + 1):
    w=int.from_bytes(d[0:2],'little')
    w=(w & ~(0x1f<<6)) | (v<<6) if k=='B' else (w & ~(0x3f<<2)) | (v<<2)
    open('%s.%d' % (sys.argv[1], v),'wb').write(w.to_bytes(2,'little') + d[2:])" "$TMP/up.bin" "$kind" "$hi"
    got=""
    for v in $(seq 0 "$hi"); do
      r=$("$SIM" "$TMP/up.bin.$v" 2>&1 | grep -oP 'FAULT \K\S+'); [ "$r" = F-ILLEGAL ] || got="$got $v"
      n=$((n + 1))
    done
    [ "${got# }" = "$want" ] || { echo "  FAIL  undefined-points: '$ins' decodes at '${got# }', want '$want'"; ok=0; }
  done
  [ $ok = 1 ] && echo "  PASS  every undefined point of Formats B, B', C, F, D' and K is F-ILLEGAL at decode, and every defined one decodes ($n words; O-112)"
  [ $ok = 1 ]
}
run_reserved_illegal() {
  # FA-28 (2), §12.3: barrier IDs 16-63 (O-59), bar.wait's [15:14] and fence
  # scopes 3-7 (O-73) are F-ILLEGAL at decode, ahead of F-BARRIER; legal
  # neighbours are not. Run with -barriers 4. The control lets the reserved
  # ones through, to F-BARRIER or no fault.
  local ins want got ctl n=0 bad=0 i=0 ctlbad=0
  for ins in "C_BAR_ARRIVE 16|F-ILLEGAL|F-BARRIER" "C_BAR_WAIT 63|F-ILLEGAL|F-BARRIER" \
             "C_BAR_WAIT 64|F-ILLEGAL|none" "C_BAR_WAIT 128|F-ILLEGAL|none" \
             "BAR_INIT 16, 32|F-ILLEGAL|F-BARRIER" "BAR_WAIT_PHASE 1, 16, 1|F-ILLEGAL|F-BARRIER" \
             "C_FENCE 3|F-ILLEGAL|none" "C_FENCE 7|F-ILLEGAL|none" \
             "C_FENCE 2|none|none" "C_BAR_WAIT 15|F-BARRIER|F-BARRIER" "C_BAR_ARRIVE 3|none|none" \
             "PACKI R1, R2, 8|F-ILLEGAL|none" "PACKI_Z R1, R2, 4095|F-ILLEGAL|none" \
             "UNPACKI R1, R2, 9|F-ILLEGAL|none" "UNPACKI R1, R2, 7|none|none"; do
    i=$((i + 1))
    printf '        %s\n        C_EXIT 0\n' "${ins%%|*}" > "$TMP/ri.s"
    python3 "$AS" "$JSON" "$TMP/ri.s" "$TMP/ri.bin" >/dev/null || return 1
    want=${ins#*|}
    got=$("$SIM" "$TMP/ri.bin" -barriers 4 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
    ctl=$("$SIM" "$TMP/ri.bin" -barriers 4 -ccv-test-reserved-legal 2>&1 | grep -oP 'FAULT \K\S+'); ctl=${ctl:-none}
    n=$((n + 1))
    [ "$got" = "${want%%|*}" ] || { echo "  FAIL  reserved-illegal: '${ins%%|*}' got $got, want ${want%%|*}"; bad=1; }
    [ "$ctl" = "${want#*|}" ] || { echo "  FAIL  reserved-illegal control: '${ins%%|*}' got $ctl, want ${want#*|}"; bad=1; }
    [ "$got" != "$ctl" ] && ctlbad=$((ctlbad + 1))
  done
  [ $bad = 0 ] || return 1
  echo "  PASS  reserved barrier IDs, bar.wait [15:14], fence scopes 3-7 and packi/unpacki immediate bits above [2:0] are F-ILLEGAL, ahead of F-BARRIER, $n cases (FA-28 (2), O-111; control differs in $ctlbad)"
}
run_unread_illegal() {
  # O-100, FA-29 (1): a nonzero field the instruction never reads is
  # F-ILLEGAL, as are Format K's spare bits (bar.arrive [15:14], ret [11:8],
  # fence [15:13], exit [15:8]). ccv-as --raw-unread keeps the field as
  # written; without it ccv-as zeroes it, as the compiler's emitter does. The
  # control lets them through. chwidth [15:14] already fails to decode, so it
  # has no control; its unpatched word is the legal neighbour. Then the
  # compiler: integer-divide.ll ties ADD's unread rs2 to a source, and the
  # emitter's control (-ccv-test-keep-unread) encodes that copy again.
  local ins want got ctl n=0 bad=0 ctlbad=0
  for ins in "ADD R1, R2, R3, R4|F-ILLEGAL|none" "ADD R1, R2, R3, R0|none|none" \
             "FNEG_F0 R1, R2, R3, R0|F-ILLEGAL|none" "FNEG_F0 R1, R2, R0, R0|none|none" \
             "PMOV P1, P0, P2|F-ILLEGAL|none" "PMOV P1, P0, P0|none|none" \
             "C_BAR_ARRIVE 64|F-ILLEGAL|none" "C_FENCE 0x20|F-ILLEGAL|none" \
             "C_FENCE 0x18|none|none" "C_RET 1|F-ILLEGAL|F-FETCH" "C_RET 0x10|F-FETCH|F-FETCH"; do
    printf '        %s\n        C_EXIT 0\n' "${ins%%|*}" > "$TMP/ui.s"
    python3 "$AS" --raw-unread "$JSON" "$TMP/ui.s" "$TMP/ui.bin" >/dev/null || return 1
    want=${ins#*|}
    got=$("$SIM" "$TMP/ui.bin" -barriers 4 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
    ctl=$("$SIM" "$TMP/ui.bin" -barriers 4 -ccv-test-reserved-legal 2>&1 | grep -oP 'FAULT \K\S+'); ctl=${ctl:-none}
    n=$((n + 1))
    [ "$got" = "${want%%|*}" ] || { echo "  FAIL  unread-illegal: '${ins%%|*}' got $got, want ${want%%|*}"; bad=1; }
    [ "$ctl" = "${want#*|}" ] || { echo "  FAIL  unread-illegal control: '${ins%%|*}' got $ctl, want ${want#*|}"; bad=1; }
    [ "$got" != "$ctl" ] && ctlbad=$((ctlbad + 1))
  done
  # exit's payload: nonzero is F-ILLEGAL; ccv-as without --raw-unread zeroes it.
  printf '        C_EXIT 5\n' > "$TMP/ui.s"
  python3 "$AS" --raw-unread "$JSON" "$TMP/ui.s" "$TMP/ui.bin" >/dev/null || return 1
  got=$("$SIM" "$TMP/ui.bin" 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
  ctl=$("$SIM" "$TMP/ui.bin" -ccv-test-reserved-legal 2>&1 | grep -oP 'FAULT \K\S+'); ctl=${ctl:-none}
  [ "$got/$ctl" = "F-ILLEGAL/none" ] || { echo "  FAIL  unread-illegal: exit 5 got $got/$ctl, want F-ILLEGAL/none"; bad=1; }
  python3 "$AS" "$JSON" "$TMP/ui.s" "$TMP/ui.bin" >/dev/null || return 1
  got=$("$SIM" "$TMP/ui.bin" 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
  [ "$got" = none ] || { echo "  FAIL  unread-illegal: ccv-as did not zero exit's payload (got $got)"; bad=1; }
  n=$((n + 2))
  # chwidth [15:14]: patch bit 14 and bit 15 of the assembled word.
  printf '        C_CHWIDTH R2, 1\n        C_EXIT 0\n' > "$TMP/ui.s"
  python3 "$AS" "$JSON" "$TMP/ui.s" "$TMP/ui.bin" >/dev/null || return 1
  got=$("$SIM" "$TMP/ui.bin" 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
  [ "$got" = none ] || { echo "  FAIL  unread-illegal: chwidth R2, 1 got $got, want none"; bad=1; }
  for b in 0x40 0x80; do
    python3 -c "import sys; d=bytearray(open(sys.argv[1],'rb').read()); d[1]|=$b; open(sys.argv[2],'wb').write(d)" \
      "$TMP/ui.bin" "$TMP/uip.bin"
    got=$("$SIM" "$TMP/uip.bin" 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
    [ "$got" = F-ILLEGAL ] || { echo "  FAIL  unread-illegal: chwidth with bit $b<<8 got $got, want F-ILLEGAL"; bad=1; }
    n=$((n + 1))
  done
  # The compiler: zero unread fields, and the control that encodes the copy.
  if [ -x build/ccv-llc ]; then
    local f
    for f in "" -ccv-test-keep-unread; do
      build/ccv-llc test/accept/integer-divide.ll -o "$TMP/ui.o" -obj $f 2>/dev/null &&
        llvm-objcopy -O binary --only-section=.text "$TMP/ui.o" "$TMP/ui.bin" || return 1
      got=$("$SIM" "$TMP/ui.bin" -poke 0x20020=3 2>&1 | grep -oP 'FAULT \K\S+'); got=${got:-none}
      if [ -z "$f" ]; then
        [ "$got" = none ] || { echo "  FAIL  unread-illegal: integer-divide.ll got $got, want none"; bad=1; }
      else
        [ "$got" = F-ILLEGAL ] || { echo "  FAIL  unread-illegal control: integer-divide.ll $f got $got, want F-ILLEGAL"; bad=1; }
      fi
    done
    n=$((n + 1)); ctlbad=$((ctlbad + 1))
  fi
  [ $bad = 0 ] || return 1
  echo "  PASS  nonzero unread fields and Format K spare bits are F-ILLEGAL; ccv-as and the emitter zero them, $n cases (O-100, FA-29 (1); control differs in $ctlbad)"
}
run_pmov_merge() {
  # RA-19 (invariant 10, O-62): a diverged group's pmov #lanemask leaves the
  # other group's lanes alone. The control is the ungated write.
  python3 "$AS" "$JSON" test/pmov-merge.s "$TMP/pmv.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/pmv.bin" -peek 0x90040 2>&1 | grep -oP '\] = \K\d+')
  ctl=$("$SIM" "$TMP/pmv.bin" -peek 0x90040 -ccv-test-pmov-all-lanes 2>&1 | grep -oP '\] = \K\d+')
  if [ "$got" = 4294923605 ] && [ "$ctl" = 21845 ]; then
    echo "  PASS  pmov #lanemask writes only the issuing group's lanes (RA-19, invariant 10; control writes all 32)"
  else
    echo "  FAIL  pmov-merge: got '$got', want 4294923605 (control: '$ctl', want 21845)"; return 1
  fi
}
echo
echo "  --- predicate spill (IS-15) ---"
run_pred_spill || fail=1
run_pmov_merge || fail=1
run_collectives || fail=1
run_barphase || fail=1
run_formatk_points || fail=1
run_barwait_unarrived || fail=1
run_bar_epochs || fail=1
run_syu_sa23 || fail=1
run_reserved_illegal || fail=1
run_undefined_points || fail=1
run_unread_illegal || fail=1

# --- one warp of a CTA of several (TI-29) ----------------------------------
run_warp() {
  python3 "$AS" "$JSON" test/warp.s "$TMP/w.bin" >/dev/null || return 1
  local args="-threads 52 -poke 0x300d0=7 -peek 0x3007c -peek 0x30080 -peek 0x300cc -peek 0x300d0"
  local out ctl want="0 32 51 7"
  out=$("$SIM" "$TMP/w.bin" $args -warp 1 -oracle "$TMP/w.jsonl" 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: warp 0 of the same CTA stores threads 0-31, not 32-51.
  ctl=$("$SIM" "$TMP/w.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  local bar; bar=$(python3 "$AS" "$JSON" test/faults/barrier.s "$TMP/b.bin" >/dev/null &&
                   "$SIM" "$TMP/b.bin" -threads 52 2>&1)
  if [ "${out% }" = "$want" ] && [ "${ctl% }" != "$want" ] &&
     grep -q '"warp_in_cta":1,' "$TMP/w.jsonl" && grep -q "barrier in a CTA of 52" <<< "$bar"; then
    echo "  PASS  -warp 1 of a 52-thread CTA: threads 32-51 on lanes 0-19, warp_in_cta in the record, a barrier refused"
  else
    echo "  FAIL  -warp: got '$out' (warp 0: '$ctl'), want '$want'; barrier: $bar"; return 1
  fi
}
# --- O-69's interleaved spill space --------------------------------------------
run_local() {
  python3 "$AS" "$JSON" test/local.s "$TMP/lo.bin" >/dev/null || return 1
  # The addresses below are at CCV_LANE_CONTEXTS 1,024, one core's contexts.
  local args="-lane-contexts 1024 -poke 0x20018=256 -context 2 -peek 0x90000 -peek 0x9007c -peek 0x5800100
              -peek 0x580017c -peek 0x5800084 -peek 0x58000fc -peek 0x5800280
              -peek 0x90080 -peek 0x900bc -peek 0x900c0"
  local want="101 132 100 131 3203334144 3203334144 65535 7 7 0" got ctl
  got=$("$SIM" "$TMP/lo.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: CCV_LANE_CONTEXTS 0 moves the frame, so the cells are empty.
  ctl=$("$SIM" "$TMP/lo.bin" $args -lane-contexts 0 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${ctl% }" != "$want" ]; then
    echo "  PASS  ld.local/st.local and the .pred forms at O-69's interleaved addresses, a narrow store included"
  else
    echo "  FAIL  local: got '$got', want '$want' (control: '$ctl')"; return 1
  fi
}
# --- frame objects are disjoint (F-179) --------------------------------------
# A predicate's spill size was i1's one bit, zero bytes, so every predicate
# spill slot sat at one offset and a spilled predicate was overwritten by the
# next. The invariant, over every accepted kernel: no frame object is empty and
# no two overlap. The control is the checker on a frame that breaks it.
frames_disjoint() {   # stdin: -ccv-frame-stats output
  python3 -c '
import re, sys
objs = {}
for l in sys.stdin:
    m = re.match(r"\s*frame-object (\S+) \S+ (-?\d+) (-?\d+)", l)
    if m:
        objs.setdefault(m[1], []).append((int(m[2]), int(m[3])))
    m = re.match(r"\s*local-slot (\S+) (\d+) (\d+)", l)    # O-69
    if m:
        objs.setdefault("local " + m[1], []).append((int(m[2]), int(m[3])))
bad = [f"{f}: [{a},{b})" for f, o in objs.items() for a, b in o if b <= a]
for f, o in objs.items():
    o.sort()
    bad += [f"{f}: [{a},{b}) meets [{c},{d})" for (a, b), (c, d) in zip(o, o[1:]) if c < b]
print("\n".join(bad)); sys.exit(1 if bad else 0)'
}
run_frames() {
  local f all="" n=0
  for f in test/accept/*.ll; do
    all+=$(build/ccv-llc "$f" -o /dev/null -ccv-frame-stats 2>&1 | sed "s|frame-object |frame-object $(basename "$f"):|; s|local-slot |local-slot $(basename "$f"):|")$'\n'
  done
  n=$(grep -c "frame-object\|local-slot" <<< "$all")
  local np; np=$(build/ccv-llc test/accept/fdiv-all.ll -o - 2>/dev/null | grep -c "st.pred")
  if ! out=$(frames_disjoint <<< "$all"); then
    echo "  FAIL  frame objects overlap or are empty:"; echo "$out" | head -5; return 1
  fi
  if frames_disjoint <<< $'  frame-object k spill -4 0\n  frame-object k spill -4 0' >/dev/null; then
    echo "  FAIL  control: two objects at one offset were not caught"; return 1
  fi
  if [ "$np" -lt 2 ]; then
    echo "  FAIL  fdiv-all.ll spills $np predicates; the check needs two in memory at once"; return 1
  fi
  echo "  PASS  $n frame objects across test/accept are non-empty and disjoint ($np predicate spills in fdiv-all), and an overlap is caught"
}
# --- canonical NaN and the compare format bit (O-66, O-65) ------------------
run_fp_canon() {
  python3 "$AS" "$JSON" test/fp-canon.s "$TMP/fc.bin" >/dev/null || return 1
  local args="-peek 0x90000 -peek 0x90004 -peek 0x90008" want="2147483647 32767 6" got nan f0 ff
  got=$("$SIM" "$TMP/fc.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # Controls: the host's FP32 NaN; the format bit ignored (setp.eq.f for .f1);
  # and a format-1 compare at 32 bits, which is F-FORMAT.
  nan=$("$SIM" "$TMP/fc.bin" $args -ccv-test-fp-host-nan 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  sed 's/SETP_EQ_F1_NP/SETP_EQ_F_NP /' test/fp-canon.s > "$TMP/fc0.s"
  python3 "$AS" "$JSON" "$TMP/fc0.s" "$TMP/fc0.bin" >/dev/null || return 1
  f0=$("$SIM" "$TMP/fc0.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  sed '/C_CHWIDTH  R4, 2/d' test/fp-canon.s > "$TMP/fcw.s"
  python3 "$AS" "$JSON" "$TMP/fcw.s" "$TMP/fcw.bin" >/dev/null || return 1
  ff=$("$SIM" "$TMP/fcw.bin" 2>&1)
  if [ "${got% }" = "$want" ] && [ "${nan% }" != "$want" ] && [ "${f0% }" != "$want" ] &&
     grep -q "F-FORMAT" <<< "$ff"; then
    echo "  PASS  canonical NaN at FP32 and FP16 (O-66), the compare's format bit (O-65), F-FORMAT at 32 bits"
  else
    echo "  FAIL  fp-canon: got '$got', want '$want' (host NaN: '$nan', bit ignored: '$f0'); 32-bit .f1: $ff"; return 1
  fi
}
# --- Format M atomics (O-72) ---------------------------------------------------
run_atomics() {
  python3 "$AS" "$JSON" test/atomics.s "$TMP/at.bin" >/dev/null || return 1
  local args="-poke 0x90004=4294967196 -poke 0x90008=1000 -poke 0x9000c=90 -poke 0xa0000=7
              -peek 0x90000 -peek 0x90004 -peek 0x90008 -peek 0x9000c -peek 0x8007c -peek 0xa007c
              -peek 0xc007c -peek 0xc0000 -peek 0xb0000 -peek 0xb0004 -peek 0xb0100"
  local want="32 15 5 90 31 93 0 7 1 0 4294967295" got ctl
  got=$("$SIM" "$TMP/at.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: the index register ignored, as before O-72.
  ctl=$("$SIM" "$TMP/at.bin" $args -ccv-test-atomic-no-index 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${ctl% }" != "$want" ]; then
    echo "  PASS  atomics: add, max.s, min.u, xor and exch on .global, CAS and or on .shared, at base + index addresses (O-72)"
  else
    echo "  FAIL  atomics: got '$got', want '$want' (no index: '$ctl')"; return 1
  fi
}
# --- atom.add.f32 (O-76) -----------------------------------------------------
run_atomics_fadd() {
  python3 "$AS" "$JSON" test/atomics-fadd.s "$TMP/af.bin" >/dev/null || return 1
  local args="-poke 0xc0000=1266679808" l got ctl
  for l in $(seq 1 31); do args+=" -poke $(printf 0x%x $((0xc0000 + 4 * l)))=1065353216"; done
  args+=" -peek 0xd0000 -peek 0xd0004 -peek 0xe0000 -peek 0xe0004 -peek 0xe007c"
  local want="1266679808 1266679808 0 1266679808 1266679808"
  got=$("$SIM" "$TMP/af.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: the lanes in descending order, whose sum rounds differently.
  ctl=$("$SIM" "$TMP/af.bin" $args -ccv-test-atomic-fadd-descending 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${ctl% }" != "$want" ]; then
    echo "  PASS  atom.add.f32 on .global and .shared: lanes in ascending order, each add rounded, each lane's old value (O-76)"
  else
    echo "  FAIL  atom.add.f32: got '$got', want '$want' (descending: '$ctl')"; return 1
  fi
}
# --- the FP SFU's values (O-70) --------------------------------------------
run_sfu() {
  python3 "$AS" "$JSON" test/sfu.s "$TMP/sfu.bin" >/dev/null || return 1
  local args="" i got trunc moved
  for i in $(seq 0 11); do args+=" -peek $(printf 0x%x $((0x90000 + 4 * i)))"; done
  local want="1051372203 1058262330 1068827891 1068827891 362 1070260237 876128826 1041269187 3015425326 3209333168 3212836864 1065353216"
  got=$("$SIM" "$TMP/sfu.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # Controls: truncation instead of rounding; and -sfu-error-ulps must move
  # some of them (check-sfu-math holds the moved values to O-70's bound).
  trunc=$("$SIM" "$TMP/sfu.bin" $args -ccv-test-sfu-truncate 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  moved=$("$SIM" "$TMP/sfu.bin" $args -sfu-error-ulps 2 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${trunc% }" != "$want" ] && [ "${moved% }" != "$want" ]; then
    echo "  PASS  rcp, rsqrt, sqrt, ex2, lg2, sin and cos executed, correctly rounded (O-70), a subnormal and sin(1e30) included"
  else
    echo "  FAIL  sfu: got '$got', want '$want' (truncated: '$trunc', -sfu-error-ulps 2: '$moved')"; return 1
  fi
}
# --- the mixed-width rule (O-67) --------------------------------------------
run_mixed_width() {
  python3 "$AS" "$JSON" test/mixed-width.s "$TMP/mw.bin" >/dev/null || return 1
  local args="-peek 0x90000 -peek 0x90004 -peek 0x90008" want="564 5 15360" got ctl
  got=$("$SIM" "$TMP/mw.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: integer sources read by value, at their own width.
  ctl=$("$SIM" "$TMP/mw.bin" $args -ccv-test-mixed-by-value 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${ctl% }" != "$want" ]; then
    echo "  PASS  mixed widths read as raw fields at the operating width: shr, min.s, an FP16 add (O-67)"
  else
    echo "  FAIL  mixed-width: got '$got', want '$want' (by value: '$ctl')"; return 1
  fi
}
# --- a narrow address register (O-79) ---------------------------------------
run_addr_narrow() {
  python3 "$AS" "$JSON" test/addr-narrow.s "$TMP/an.bin" >/dev/null || return 1
  local args="-poke 0x80004=17 -poke 0x80704=34 -peek 0x90000" got ctl
  got=$("$SIM" "$TMP/an.bin" $args 2>&1 | grep -oP '\] = \K\d+')
  # The control: the index read at all 32 bits, as O-39 had it.
  ctl=$("$SIM" "$TMP/an.bin" $args -ccv-test-address-full-width 2>&1 | grep -oP '\] = \K\d+')
  if [ "$got" = 17 ] && [ "$ctl" = 34 ]; then
    echo "  PASS  a narrow index contributes only its element (O-79; control reads 32 bits)"
  else
    echo "  FAIL  addr-narrow: got '$got', want 17 (control: '$ctl', want 34)"; return 1
  fi
}
# --- F-WIDTH on ld/st.shared (Format K) and the atomics (IS-39) --------------
run_width_gaps() {
  local v got="" ctl=""
  for v in 'C_LD_SHARED  R4, R3' 'C_ST_SHARED  R4, R3' \
           'ATOM_ADD_S R4, R3, R0, 0, 0, R1' 'ATOM_EXCH_G R4, R3, R0, 0, 0, R1' \
           'CAS_G R4, P1, 3, R3, R0, 0, 0, R1, R1' 'CAS_S R4, P1, 3, R3, R0, 0, 0, R1, R1'; do
    sed "s/^\(        \).*# GAP\$/\1$v/" test/faults/width-gaps.s > "$TMP/wg.s"
    python3 "$AS" "$JSON" "$TMP/wg.s" "$TMP/wg.bin" >/dev/null || return 1
    got="$got $("$SIM" "$TMP/wg.bin" 2>&1 | grep -c 'FAULT F-WIDTH')"
    # The control: these execute at 4 bits, as before IS-39.
    ctl="$ctl $("$SIM" "$TMP/wg.bin" -ccv-test-width-gaps-legal 2>&1 | grep -c 'FAULT F-WIDTH')"
  done
  if [ "$got" = " 1 1 1 1 1 1" ] && [ "$ctl" = " 0 0 0 0 0 0" ]; then
    echo "  PASS  F-WIDTH at 4 bits on ld/st.shared (Format K) and the atomics and CAS (Formats M, M'; IS-39)"
  else
    echo "  FAIL  width-gaps: got '$got', want 1 each (control '$ctl', want 0 each)"; return 1
  fi
}
run_addi48_sign() {
  python3 "$AS" "$JSON" test/addi48-sign.s "$TMP/a48.bin" >/dev/null || return 1
  local args="-peek 0x90000 -peek 0x90004 -peek 0x90008" got ctl
  got=$("$SIM" "$TMP/a48.bin" $args 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: the 29 bits read unsigned, as the .td had them.
  ctl=$("$SIM" "$TMP/a48.bin" $args -ccv-test-b48-unsigned 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "4026531940 268435555 95" ] && [ "$ctl" = "268435556 268435555 536871007" ]; then
    echo "  PASS  add's 48-bit immediate is signed at bit 47 (IS-39)"
  else
    echo "  FAIL  addi48-sign: got '$got' (control '$ctl')"; return 1
  fi
}
# --- sized loads and stores (O-80) ------------------------------------------
run_sized() {
  python3 "$AS" "$JSON" test/sized.s "$TMP/sz.bin" >/dev/null || return 1
  python3 "$AS" "$JSON" test/faults/sized-width.s "$TMP/szw.bin" >/dev/null || return 1
  local args="-poke 0x80000=2155999487 -poke 0x90010=2863311530 -poke 0x90014=2863311530"
  local k got ctl fault
  for k in 0 4 8 12 16 20 24 28 32 36; do args="$args -peek $(printf 0x%x $((0x90000 + k)))"; done
  local want="255 4294967295 32897 4294934657 2863311480 2863289976 22136 86 32897 65535"
  got=$("$SIM" "$TMP/sz.bin" $args 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: ld.s8 and ld.s16 zero-extend.
  ctl=$("$SIM" "$TMP/sz.bin" $args -ccv-test-sized-no-sext 2>&1 | grep -oP '\] = \K\d+' | xargs)
  fault=$("$SIM" "$TMP/szw.bin" 2>&1 | grep -c 'FAULT F-WIDTH')
  if [ "$got" = "$want" ] && [ "$ctl" != "$want" ] && [ "$fault" = 1 ]; then
    echo "  PASS  sized loads and stores: u8, s8, u16, s16, st.8, st.16 on .global and .shared, scaled, into a narrow rdata, and F-WIDTH when the transfer is wider (O-80)"
  else
    echo "  FAIL  sized: got '$got', want '$want' (control '$ctl', F-WIDTH $fault)"; return 1
  fi
}
# --- -load and -dump (AR-24's L1 traces) ----------------------------------
run_load_dump() {
  printf 'C_EXIT 0\n' > "$TMP/ld.s"
  python3 "$AS" "$JSON" "$TMP/ld.s" "$TMP/ld.bin" >/dev/null || return 1
  python3 -c 'import struct, sys; open(sys.argv[1], "wb").write(struct.pack("<4I", 1, 2, 3, 0xdeadbeef))' "$TMP/w.bin"
  local got ctl
  got=$("$SIM" "$TMP/ld.bin" -load 0x200000="$TMP/w.bin" -peek 0x20000c -dump 0x200000,16,"$TMP/d.bin" \
        -oracle "$TMP/ld.jsonl" 2>&1 | grep -oP '\] = \K\d+')
  # The control: without -load the word is not there.
  ctl=$("$SIM" "$TMP/ld.bin" -peek 0x20000c 2>&1 | grep -oP '\] = \K\d+')
  if [ "$got" = 3735928559 ] && [ "$ctl" = 0 ] && cmp -s "$TMP/w.bin" "$TMP/d.bin" &&
     grep -q '\[2097164,3735928559\]' "$TMP/ld.jsonl"; then
    echo "  PASS  -load puts a file's words in memory and in the oracle's init record; -dump writes them back (control: without -load, 0)"
  else
    echo "  FAIL  -load/-dump: peek '$got' (control '$ctl')"; return 1
  fi
}
# --- interleaved per-thread memory (O-83) ----------------------------------
# --- ld.pred / st.pred on lane 0's rbase (O-109) ------------------------------
run_pred_lane0() {
  python3 "$AS" "$JSON" test/pred-lane0.s "$TMP/pl0.bin" >/dev/null || return 1
  local a="-lane-contexts 1024 -poke 0x20018=256 -peek 0xD010280 -peek 0xA0014 -peek 0x90000"
  local got ctl
  got=$("$SIM" "$TMP/pl0.bin" $a 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: decided on the lowest issuing lane, as before O-109.
  ctl=$("$SIM" "$TMP/pl0.bin" $a -ccv-test-pred-lane-d 2>&1 | grep -c 'FAULT F-ADDR')
  if [ "$got" = "30 0 30" ] && [ "$ctl" = 1 ]; then
    echo "  PASS  ld.pred/st.pred decide interleaving and address on lane 0's rbase, issuing or not (O-109)"
  else
    echo "  FAIL  pred-lane0: got '$got', want '30 0 30' (lane-d control F-ADDR $ctl, want 1)"; return 1
  fi
}
run_priv() {
  python3 "$AS" "$JSON" test/priv.s "$TMP/pv.bin" >/dev/null || return 1
  python3 "$AS" "$JSON" test/faults/priv-addr.s "$TMP/pva.bin" >/dev/null || return 1
  # An ordinary access into the run's own windows: base W - 1, offset 64 KiB + 8.
  sed 's/^        MOVI48       R8, 65536$/        ADDI         R5, R5, -1\n        MOVI48       R8, 65544/' \
    test/faults/priv-addr.s > "$TMP/pvu.s"
  python3 "$AS" "$JSON" "$TMP/pvu.s" "$TMP/pvu.bin" >/dev/null || return 1
  local a="-lane-contexts 1024 -poke 0x20018=256" p="" l want="" got ctl1 ctl2 f1 f2
  for l in 0 1 31; do
    p="$p -peek $(printf 0x%x $((0x90000 + 4 * l))) -peek $(printf 0x%x $((0xD010100 + 4 * l)))"
    p="$p -peek $(printf 0x%x $((0xD010180 + 4 * l))) -peek $(printf 0x%x $((0xA0000 + 4 * l)))"
    want="$want $((l + 100)) $((l + 100)) $(((l + 100) << 16)) $([ $l = 0 ] && echo 0 || echo $((l + 100)))"
  done
  got=$("$SIM" "$TMP/pv.bin" $a $p 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # Controls: the decision on lane 0's rbase faults lanes 1-31's store; a
  # contiguous layout leaves the interleaved cells empty.
  ctl1=$("$SIM" "$TMP/pv.bin" $a $p -ccv-test-priv-lane0 2>&1 | grep -c 'FAULT F-ADDR')
  ctl2=$("$SIM" "$TMP/pv.bin" $a $p -ccv-test-priv-contiguous 2>&1 | grep -oP '\] = \K\d+' | xargs)
  f1=$("$SIM" "$TMP/pva.bin" $a 2>&1 | grep -c 'FAULT F-ADDR  pc=0x1014  lanes=ffffffff  addr=0xd010000')
  f2=$("$SIM" "$TMP/pvu.bin" $a 2>&1 | grep -c 'FAULT F-ADDR')
  if [ "$got" = "${want# }" ] && [ "$ctl1" = 1 ] && [ "$ctl2" != "$got" ] && [ "$f1" = 1 ] && [ "$f2" = 1 ]; then
    echo "  PASS  interleaved per-thread memory: each lane's own bytes, one line a word, sized in its cell, decided on the lowest issuing lane; F-ADDR past L and in the run's windows (O-83)"
  else
    echo "  FAIL  priv: got '$got', want '${want# }' (lane-0 control faults $ctl1, contiguous '$ctl2', F-ADDR $f1 $f2)"; return 1
  fi
}
# --- mov across widths (O-82) ----------------------------------------------
run_mov_width() {
  python3 "$AS" "$JSON" test/mov-width.s "$TMP/mw.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/mw.bin" -peek 0x90000 2>&1 | grep -oP '\] = \K\d+')
  # The control: mov copies all 32 bits, as ccv-sim did before O-82.
  ctl=$("$SIM" "$TMP/mw.bin" -peek 0x90000 -ccv-test-mov-raw 2>&1 | grep -oP '\] = \K\d+')
  if [ "$got" = 63096 ] && [ "$ctl" = 305460856 ]; then
    echo "  PASS  mov across widths truncates to the element and zero-extends it (O-82; control copies 32 bits)"
  else
    echo "  FAIL  mov-width: got '$got', want 63096 (control: '$ctl', want 305460856)"; return 1
  fi
}
# --- Format A' two-source integer ops at width (O-67; LI-8 (b)) -------------
run_pred_alu_width() {
  python3 "$AS" "$JSON" test/pred-alu-width.s "$TMP/paw.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/paw.bin" -peek 0x90000 -peek 0x90004 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: the predicated forms read and write all 32 bits.
  ctl=$("$SIM" "$TMP/paw.bin" -peek 0x90000 -peek 0x90004 -ccv-test-pred-alu-raw 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "122 32768" ] && [ "$ctl" = "63098 1" ]; then
    echo "  PASS  add.p and min.s.p read sources at their width, extended to rd's, and write rd's element (O-67; control reads 32 bits)"
  else
    echo "  FAIL  pred-alu-width: got '$got', want '122 32768' (control '$ctl', want '63098 1')"; return 1
  fi
}
# --- mul.hi's high half at width (O-104; LI-8 (a)) --------------------------
run_mulhi_width() {
  python3 "$AS" "$JSON" test/mulhi-width.s "$TMP/mhw.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/mhw.bin" -peek 0x90000 -peek 0x90004 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: bits 63:32 of the product at every width, as before O-104.
  ctl=$("$SIM" "$TMP/mhw.bin" -peek 0x90000 -peek 0x90004 -ccv-test-mulhi-wide 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "65534 254" ] && [ "$ctl" = "0 255" ]; then
    echo "  PASS  mul.hi.u and mul.hi.s.p at 16 and 8 bits return bits 2w-1:w of the product (O-104; control takes 63:32)"
  else
    echo "  FAIL  mulhi-width: got '$got', want '65534 254' (control '$ctl', want '0 255')"; return 1
  fi
}
# --- mad.hi.s and mad.hi.u at narrow widths (O-105) ------------------------
run_madhi_width() {
  python3 "$AS" "$JSON" test/madhi-width.s "$TMP/mdh.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/mdh.bin" -peek 0x90000 -peek 0x90004 -peek 0x90008 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: the high half taken as bits 63:32, as before O-104.
  ctl=$("$SIM" "$TMP/mdh.bin" -peek 0x90000 -peek 0x90004 -peek 0x90008 -ccv-test-mulhi-wide 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "3 5 8" ] && [ "$ctl" = "5 6 7" ]; then
    echo "  PASS  mad.hi.u at 16 bits and mad.hi.s/.u at 8 bits add rs2 to bits 2w-1:w of the product, modulo 2^w (O-105; control takes 63:32)"
  else
    echo "  FAIL  madhi-width: got '$got', want '3 5 8' (control '$ctl', want '5 6 7')"; return 1
  fi
}
# --- O-114 (DA rev 195; AR 716): mad.lo zero-extends narrow sources --------
run_madlo_zext() {
  python3 "$AS" "$JSON" test/madlo-zext.s "$TMP/mz.bin" >/dev/null || return 1
  local pk="-peek 0x90000 -peek 0x90004 -peek 0x90008 -peek 0x9000c" got ctl
  got=$("$SIM" "$TMP/mz.bin" $pk 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control sign-extends a narrow source instead.
  ctl=$("$SIM" "$TMP/mz.bin" $pk -ccv-test-madlo-sext 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "762 8355841 762 30" ] && [ "$ctl" = "4294967290 32769 4294967290 65534" ]; then
    echo "  PASS  mad.lo and mad.lo.p zero-extend a narrow negative source at 8, 16 and 4 bits (O-114; control sign-extends)"
  else
    echo "  FAIL  madlo-zext: got '$got', want '762 8355841 762 30' (control '$ctl')"; return 1
  fi
}
# --- O-115 (LI-53, DA rev 196): a dot product with a narrow rd raises F-WIDTH -------
run_dp_width() {
  local op got ctl n=0 c=0
  for op in DP4_SS DP4_SU DP4_US DP4_UU DP8_SS DP8_SU DP8_US DP8_UU \
            DP2_BF16 DP2_F16 DP4_E4M3 DP4_E5M2; do
    sed "s/DP4_SS /$op /" test/faults/dp-width.s > "$TMP/dw.s"
    python3 "$AS" "$JSON" "$TMP/dw.s" "$TMP/dw.bin" >/dev/null || return 1
    case "$("$SIM" "$TMP/dw.bin" 2>&1)" in *"FAULT F-WIDTH"*) n=$((n+1)) ;; esac
    case "$("$SIM" "$TMP/dw.bin" -ccv-test-dp-narrow-rd 2>&1)" in *FAULT*) ;; *) c=$((c+1)) ;; esac
  done
  # dp4.acc (Format J) has no rs2; its addend is rd itself.
  sed "s/DP4_SS     R13, R5, R6, R12/DP4_ACC    R13, R5, R6/" test/faults/dp-width.s > "$TMP/dw.s"
  python3 "$AS" "$JSON" "$TMP/dw.s" "$TMP/dw.bin" >/dev/null || return 1
  case "$("$SIM" "$TMP/dw.bin" 2>&1)" in *"FAULT F-WIDTH"*) n=$((n+1)) ;; esac
  case "$("$SIM" "$TMP/dw.bin" -ccv-test-dp-narrow-rd 2>&1)" in *FAULT*) ;; *) c=$((c+1)) ;; esac
  python3 "$AS" "$JSON" test/faults/dp-width.s "$TMP/dw.bin" >/dev/null || return 1
  got=$("$SIM" "$TMP/dw.bin" -ccv-test-dp-narrow-rd -peek 0x90000 2>&1 | grep -oP '\] = \K\d+')
  if [ $n = 13 ] && [ $c = 13 ] && [ "$got" = 252 ]; then
    echo "  PASS  F-WIDTH for each of the 13 dot products with rd at 8 bits (O-115, LI-53, DA rev 196; control writes the low bits, dp4.ss 508 -> 252)"
  else
    echo "  FAIL  dp-width: $n of 13 faulted, control ran $c of 13 clean, dp4.ss gave '$got' (want 252)"; return 1
  fi
}
# --- LI-47: ccv-as refuses an immediate that does not fit its field ---------
run_as_range() {
  local l bad=0 ok=0 ctl=0
  # Each must be refused; --no-range-check (the control) cuts it silently.
  for l in "SETP_LT_U_I P2, R14, 1, R1, 0x111" "SETP_LT_U_I P2, R14, 1, R1, -129" \
           "ADDI R1, R2, 70000" "ADDI R1, R2, -4097"; do
    printf '%s\n' "$l" > "$TMP/rg.s"
    python3 "$AS" "$JSON" "$TMP/rg.s" "$TMP/rg.bin" >/dev/null 2>&1 || bad=$((bad+1))
    python3 "$AS" --no-range-check "$JSON" "$TMP/rg.s" "$TMP/rg.bin" >/dev/null 2>&1 && ctl=$((ctl+1))
  done
  # The field's edges, signed and unsigned, are taken.
  for l in "SETP_LT_U_I P2, R14, 1, R1, 255" "SETP_LT_U_I P2, R14, 1, R1, -128" \
           "ADDI R1, R2, 8191" "ADDI R1, R2, -4096"; do
    printf '%s\n' "$l" > "$TMP/rg.s"
    python3 "$AS" "$JSON" "$TMP/rg.s" "$TMP/rg.bin" >/dev/null 2>&1 && ok=$((ok+1))
  done
  if [ $bad = 4 ] && [ $ok = 4 ] && [ $ctl = 4 ]; then
    echo "  PASS  ccv-as refuses 4 immediates outside their field and takes its 4 edges (LI-47; control --no-range-check cuts all 4)"
  else
    echo "  FAIL  as-range: refused $bad of 4, took $ok of 4 edges, control cut $ctl of 4"; return 1
  fi
}
# --- LI-41: lane ops at width, packi, the integer dot products, prmt ---------
run_lane_ops() {
  python3 "$AS" "$JSON" test/lane-ops.s "$TMP/lo.bin" >/dev/null || return 1
  python3 "$AS" "$JSON" test/faults/prmt-width.s "$TMP/pw.bin" >/dev/null || return 1
  local args="" k got ctl fault
  for k in $(seq 0 4 100); do args="$args -peek $(printf 0x%x $((0x90000 + k)))"; done
  local want="8 128 251 5 8 240 128 296432452 43776 2952790016 287484740 51 4386 68 96 608 864 1376 96 128 144 176 1432778632 4278190097 305419896 2816"
  # O-111's control: a slot past 32 bits writes nothing and unpacki reads 0.
  local wpk="8 128 251 5 8 240 128 296432452 43776 2952790016 287454020 51 4386 0 96 608 864 1376 96 128 144 176 1432778632 4278190097 0 0"
  local pk
  got=$("$SIM" "$TMP/lo.bin" $args 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: the one-source ops at all 32 bits, as before LI-41.
  ctl=$("$SIM" "$TMP/lo.bin" $args -ccv-test-unary-wide 2>&1 | grep -oP '\] = \K\d+' | xargs)
  pk=$("$SIM" "$TMP/lo.bin" $args -ccv-test-packi-nowrap 2>&1 | grep -oP '\] = \K\d+' | xargs)
  fault=$("$SIM" "$TMP/pw.bin" 2>&1 | grep -c 'FAULT F-WIDTH')
  if [ "$got" = "$want" ] && [ "$ctl" != "$want" ] && [ "$pk" = "$wpk" ] && [ "$fault" = 1 ]; then
    echo "  PASS  neg/abs/not/popc/clz/brev at the destination's width, packi/packi.z/unpacki with the slot modulo the width ratio, dp4/dp8 at every signedness, prmt, and F-WIDTH for a narrow prmt (LI-41, O-107, O-111; controls work at 32 bits and drop a slot past the ratio)"
  else
    echo "  FAIL  lane-ops: got '$got', want '$want' (control '$ctl'; no-wrap '$pk', want '$wpk'; F-WIDTH $fault)"; return 1
  fi
}
# The rest of LI-41's list at a narrow width (rev 86): register shifts and
# andn, the _P forms, sel, mov.p, mad.lo, the integer dp and srd (O-67, O-15).
run_lane_ops_narrow() {
  python3 "$AS" "$JSON" test/lane-ops-narrow.s "$TMP/lon.bin" >/dev/null || return 1
  local args="" k got ctl
  for k in $(seq 0 4 72); do args="$args -peek $(printf 0x%x $((0x90000 + k)))"; done
  local want="64 192 240 228 248 52 9029 52 781 781 104 508 12288 2 1 1 0 15 13"
  local wctl="192 64 240 36 248 4660 9029 4660 1293 1293 1124 508 12288 2 0 0 1 5 9"
  got=$("$SIM" "$TMP/lon.bin" $args 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: these ops read and write all 32 bits raw, as before.
  ctl=$("$SIM" "$TMP/lon.bin" $args -ccv-test-lane-width-raw 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "$want" ] && [ "$ctl" = "$wctl" ]; then
    echo "  PASS  shifts and andn by register, the _P forms, sel, mov.p, mad.lo, dp4, srd and immediate compares, Format K min.s/max.s at 4 bits, at a narrow width (LI-41 rev 86, LI-43, O-67, O-15; control reads all 32 bits raw)"
  else
    echo "  FAIL  lane-ops-narrow: got '$got', want '$want' (control '$ctl', want '$wctl')"; return 1
  fi
}
# O-110 and O-113 (DA revs 193-194): an unsigned count, at w or above clamped.
run_shift_clamp() {
  python3 "$AS" "$JSON" test/shift-clamp.s "$TMP/sc.bin" >/dev/null || return 1
  local args="" k got ctl
  for k in $(seq 0 4 44); do args="$args -peek $(printf 0x%x $((0x90000 + k)))"; done
  local want="0 0 4294967295 0 255 0 0 4294967295 0 0 15 1"
  local wctl="129 1073741824 4286578688 32 192 2 258 4286578688 3 16384 15 1"
  got=$("$SIM" "$TMP/sc.bin" $args 2>&1 | grep -oP '\] = \K\d+' | xargs)
  # The control: the count modulo 32, as before O-110 and O-113.
  ctl=$("$SIM" "$TMP/sc.bin" $args -ccv-test-shift-mod32 2>&1 | grep -oP '\] = \K\d+' | xargs)
  if [ "$got" = "$want" ] && [ "$ctl" = "$wctl" ]; then
    echo "  PASS  shl/shr/sra by register (A, A', K) and immediate (B, B', K) take an unsigned count, and a count at or above w gives 0 or the sign (O-110, O-113; control takes the count modulo 32)"
  else
    echo "  FAIL  shift-clamp: got '$got', want '$want' (control '$ctl', want '$wctl')"; return 1
  fi
}
run_reserved_app() {
  # DA rev 192 (IS-37): every Format A'' (tag 0010) and B'' (tag 0101) point is
  # reserved for the first build, F-ILLEGAL at decode. Point 0 of each (the
  # retired ADD_PP/ADDI_PP) and a nonzero point, each with a predicate, ahead
  # of a store that would otherwise land. Control: the same program with the
  # word replaced by an ordinary Format A add runs to the store.
  local bad=0 out rc w
  printf 'C_EXIT 0\n' > "$TMP/ra.s"
  python3 "$AS" "$JSON" "$TMP/ra.s" "$TMP/ra-exit.bin" >/dev/null || return 1
  printf 'ADD R1, R1, R1, R1\nC_EXIT 0\n' > "$TMP/rc.s"
  python3 "$AS" "$JSON" "$TMP/rc.s" "$TMP/rc.bin" >/dev/null || return 1
  for w in 0x08 0x8848 0x14 0x9d454; do
    python3 -c "import struct,sys;open(sys.argv[1],'wb').write(struct.pack('<I',int(sys.argv[2],0))+open(sys.argv[3],'rb').read())" \
      "$TMP/ra.bin" "$w" "$TMP/ra-exit.bin" || return 1
    out=$("$SIM" "$TMP/ra.bin" 2>&1); rc=$?
    if [ $rc -ne 3 ] || ! grep -qF 'FAULT F-ILLEGAL  pc=0x1000' <<< "$out"; then
      echo "    reserved A''/B'' word $w: want F-ILLEGAL at 0x1000, got status $rc: $out"; bad=1
    fi
  done
  out=$("$SIM" "$TMP/rc.bin" 2>&1); rc=$?
  if [ $rc -ne 0 ] || grep -q FAULT <<< "$out"; then
    echo "    reserved A''/B'' control: an ordinary add faulted: $out"; bad=1; fi
  [ $bad -eq 0 ] && echo "  PASS  Format A''/B'' reserved, F-ILLEGAL at decode (DA rev 192, IS-37)"
  return $bad
}

# --- operations by class (CP-146, AR 656) -----------------------------------
run_op_classes() {
  python3 "$AS" "$JSON" test/op-classes.s "$TMP/oc.bin" >/dev/null || return 1
  python3 "$AS" "$JSON" test/narrow-fp.s "$TMP/ocnf.bin" >/dev/null || return 1
  local got nf ctl
  "$SIM" "$TMP/oc.bin" -op-classes="$TMP/oc.txt" >/dev/null 2>&1
  got=$(xargs < "$TMP/oc.txt")
  "$SIM" "$TMP/ocnf.bin" -op-classes="$TMP/ocnf.txt" >/dev/null 2>&1
  nf=$(xargs < "$TMP/ocnf.txt")
  # The control: issue lanes at weight 1, so an FMA, a mad and a dot product
  # count as one operation and a predicated-off lane still counts.
  "$SIM" "$TMP/oc.bin" -op-classes="$TMP/occ.txt" -ccv-test-op-classes-flat >/dev/null 2>&1
  ctl=$(xargs < "$TMP/occ.txt")
  local want="thread-instrs 688 int-ops 720 fp32-ops 96 fp16-ops 128 bf16-ops 0 fp8-ops 0 fp64-ops 0 fp-other 32 sfu 64"
  local wnf="thread-instrs 1840 int-ops 32 fp32-ops 0 fp16-ops 64 bf16-ops 64 fp8-ops 144 fp64-ops 0 fp-other 0 sfu 0"
  local wctl="thread-instrs 688 int-ops 224 fp32-ops 64 fp16-ops 32 bf16-ops 0 fp8-ops 0 fp64-ops 0 fp-other 32 sfu 64"
  if [ "$got" = "$want" ] && [ "$nf" = "$wnf" ] && [ "$ctl" = "$wctl" ]; then
    echo "  PASS  op classes: FMA 2, mad 2, dp4 8, dp2 4, by format, sel none, rcp.u32 sfu, predicated lanes only (CP-146, AR 659; control at weight 1 differs)"
  else
    echo "  FAIL  op-classes: got '$got' / '$nf' (control '$ctl')"; return 1
  fi
}
# --- a chwidth from a diverged warp (O-81) ----------------------------------
run_diverged_chwidth() {
  python3 "$AS" "$JSON" test/faults/diverged-chwidth.s "$TMP/dc.bin" >/dev/null || return 1
  local got ctl
  got=$("$SIM" "$TMP/dc.bin" 2>&1 | grep -c 'FAULT F-WIDTH  pc=0x100e  lanes=0000ffff')
  # The control: the diverged chwidth executes, as before O-81.
  ctl=$("$SIM" "$TMP/dc.bin" -ccv-test-diverged-chwidth 2>&1 | grep -c 'FAULT')
  if [ "$got" = 1 ] && [ "$ctl" = 0 ]; then
    echo "  PASS  a chwidth from a diverged warp raises F-WIDTH, a converged one does not (O-81)"
  else
    echo "  FAIL  diverged-chwidth: fault $got, want 1 (control faults $ctl, want 0)"; return 1
  fi
}
# --- srd #2, %lanectx (O-64) -----------------------------------------------
run_lanectx() {
  python3 "$AS" "$JSON" test/lanectx.s "$TMP/lc.bin" >/dev/null || return 1
  local args="-threads 52 -warp 1 -peek 0x30080 -peek 0x300cc" out ill
  out=$("$SIM" "$TMP/lc.bin" $args 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: selector 8 is still reserved, F-ILLEGAL (3 is O-83's, 4-7 O-97's).
  sed 's/SRD           R1, 2 /SRD           R1, 8 /' test/lanectx.s > "$TMP/lc3.s"
  python3 "$AS" "$JSON" "$TMP/lc3.s" "$TMP/lc3.bin" >/dev/null || return 1
  ill=$("$SIM" "$TMP/lc3.bin" $args 2>&1)
  # TI-35: -context names the warp's hardware context, here 3 for warp 0.
  local ctx="-threads 32 -context 3 -peek 0x30180 -peek 0x301fc -oracle $TMP/lc.jsonl"
  local c3; c3=$("$SIM" "$TMP/lc.bin" $ctx 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${out% }" = "32 51" ] && grep -q "F-ILLEGAL" <<< "$ill" && [ "${c3% }" = "96 127" ] &&
     grep -q '"lane_context":3,' "$TMP/lc.jsonl"; then
    echo "  PASS  srd #2 gives (context << 5) | lane, -context sets it (TI-35), and srd #8 is still F-ILLEGAL"
  else
    echo "  FAIL  srd #2: got '$out', want '32 51'; -context 3: '$c3', want '96 127'; srd #8: $ill"; return 1
  fi
}
# --- O-97's waits and clock selectors (§5.12; TI-802) -----------------------
# nanowait, monitor and mwait are hints, run as no-ops; srd 4-7 read 0. The
# kernel stores 7 + the four clock reads to words 0 and 31. The record names the
# three ops and gives each srd 4-7 a 0 destination. The control sets reserved
# bit 19 of the monitor word, which must fail decode as F-ILLEGAL.
run_wait() {
  python3 "$AS" "$JSON" test/wait.s "$TMP/wt.bin" >/dev/null || return 1
  local out ill ops zero
  out=$("$SIM" "$TMP/wt.bin" -peek 0x50000 -peek 0x5007c -oracle "$TMP/wt.jsonl" 2>&1 |
        grep -oP '\] = \K\d+' | tr '\n' ' ')
  ops=$(grep -oE '"op":"(NANOWAIT|MONITOR|MWAIT)"' "$TMP/wt.jsonl" | sort -u | wc -l)
  zero=$(grep -E '"op":"SRD".*"imms":\[[4-7]\]' "$TMP/wt.jsonl" |
         grep -c '"vals":\[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0\]')
  python3 - "$TMP/wt.bin" "$TMP/wr.bin" <<'PY'
import sys
d = bytearray(open(sys.argv[1], 'rb').read())
i = d.find(bytes.fromhex('a8990220'))   # MONITOR 4, R3, R5
assert i >= 0
w = int.from_bytes(d[i:i+4], 'little') | (1 << 19)
d[i:i+4] = w.to_bytes(4, 'little')
open(sys.argv[2], 'wb').write(d)
PY
  ill=$("$SIM" "$TMP/wr.bin" 2>&1)
  if [ "${out% }" = "7 7" ] && [ "$ops" = 3 ] && [ "$zero" = 4 ] &&
     grep -q "FAULT F-ILLEGAL  pc=0x1012" <<< "$ill"; then
    echo "  PASS  nanowait, monitor and mwait run as hints; srd 4-7 read 0; a reserved bit is F-ILLEGAL (O-97)"
  else
    echo "  FAIL  O-97: stored '$out', want '7 7'; ops $ops, want 3; zero srd $zero, want 4; reserved bit: $ill"; return 1
  fi
}
# --- narrow FP executed (CP-6) ----------------------------------------------
run_narrow_fp() {
  python3 "$AS" "$JSON" test/narrow-fp.s "$TMP/nf.bin" >/dev/null || return 1
  local peeks="" o
  for o in 0 4 8 12 16 20 24 64 124 128 188; do peeks="$peeks -peek $(printf 0x%x $((0x90000 + o)))"; done
  local want="60 57 7 16896 126 60 16608 60 60 17 17" got ctl
  got=$("$SIM" "$TMP/nf.bin" $peeks 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  # The control: narrow overflow to NaN, the rule O-56 rejected.
  ctl=$("$SIM" "$TMP/nf.bin" $peeks -ccv-test-fp-no-saturate 2>&1 | grep -oP '\] = \K\d+' | tr '\n' ' ')
  if [ "${got% }" = "$want" ] && [ "${ctl% }" != "$want" ]; then
    echo "  PASS  narrow FP in a kernel: E4M3, E5M2, E2M1, FP16 ffma, BF16 ffma.acc, a saturating conversion, compressed and predicated forms"
  else
    echo "  FAIL  narrow FP in a kernel: got '$got', want '$want' (control: '$ctl')"; return 1
  fi
}
echo
echo "  --- narrow FP (CP-6) ---"
run_narrow_fp || fail=1

echo
echo "  --- one warp of several (TI-29) ---"
run_warp || fail=1
echo
echo "  --- srd #2, %lanectx (O-64) ---"
run_lanectx || fail=1
run_wait || fail=1
echo
echo "  --- the interleaved spill space (O-69) ---"
run_local || fail=1
echo
echo "  --- frame objects disjoint (F-179) ---"
run_frames || fail=1
echo
echo "  --- canonical NaN, compare format (O-66, O-65) ---"
run_fp_canon || fail=1
run_sfu || fail=1
run_atomics || fail=1
run_atomics_fadd || fail=1
echo
echo "  --- the mixed-width rule (O-67) ---"
run_mixed_width || fail=1
run_addr_narrow || fail=1
run_sized || fail=1
run_width_gaps || fail=1
run_addi48_sign || fail=1
run_diverged_chwidth || fail=1
run_mov_width || fail=1
run_pred_alu_width || fail=1
run_mulhi_width || fail=1
run_madhi_width || fail=1
run_madlo_zext || fail=1
run_as_range || fail=1
run_dp_width || fail=1
run_lane_ops || fail=1
run_reserved_app || fail=1
run_lane_ops_narrow || fail=1
run_shift_clamp || fail=1
run_op_classes || fail=1
run_priv || fail=1
run_pred_lane0 || fail=1
run_load_dump || fail=1

# --- the fault model (ISA v1.9 section 12, O-57/O-58) ------------------------
# Each case names the record it must produce. A fault exits 3, distinct from a
# simulator error (1), so the status is checked too.
run_faults() {
  local bad=0 t want out rc extra
  for pair in "precise:FAULT F-ALIGN  pc=0x1018  lanes=aaaaaaaa  addr=0x50005" \
              "gated:" \
              "gated-on:FAULT F-ALIGN  pc=0x100c  lanes=ffffffff  addr=0x50001" \
              "width:FAULT F-WIDTH  pc=0x100e  lanes=ffffffff" \
              "illegal:FAULT F-ILLEGAL  pc=0x1000  lanes=ffffffff" \
              "format:FAULT F-FORMAT  pc=0x1004  lanes=ffffffff" \
              "fetch:FAULT F-FETCH  pc=0x1001  lanes=ffffffff" \
              "barrier:FAULT F-BARRIER  pc=0x1000  lanes=ffffffff" \
              "pred-frame:FAULT F-ALIGN  pc=0x1004  lanes=ffffffff  addr=0x50000" \
              "pred-frame-local:FAULT F-ALIGN  pc=0x1000  lanes=ffffffff  addr=0x10000080"; do
    t=${pair%%:*}; want=${pair#*:}
    python3 "$AS" "$JSON" "test/faults/$t.s" "$TMP/f.bin" >/dev/null || { bad=1; continue; }
    extra=; [ "$t" = barrier ] && extra="-barriers 15"
    out=$("$SIM" "$TMP/f.bin" $extra -poke 0x50000=57005 -peek 0x50000 2>&1); rc=$?
    if [ -z "$want" ]; then
      if [ $rc -ne 0 ] || grep -q FAULT <<< "$out"; then
        echo "    $t: faulted or failed where nothing executes the access: $out"; bad=1; fi
    elif [ $rc -ne 3 ] || ! grep -qF "$want" <<< "$out"; then
      echo "    $t: want '$want' (status 3), got status $rc: $out"; bad=1
    fi
    # Precision: the faulting instruction leaves no trace, its aligned lanes
    # included -- and nothing before it in these tests touches 0x50000.
    grep -q '\[0x50000\] = 57005' <<< "$out" || { echo "    $t: [0x50000] changed"; bad=1; }
  done
  # O-106's control: without the check, {P1,P2} at 0x4fffc stores P1 (zero)
  # over 0x50000, and the spill-space form runs.
  local ctl=0
  for t in pred-frame pred-frame-local; do
    python3 "$AS" "$JSON" "test/faults/$t.s" "$TMP/f.bin" >/dev/null || { bad=1; continue; }
    out=$("$SIM" "$TMP/f.bin" -ccv-test-pred-frame-any -poke 0x50000=57005 -peek 0x50000 2>&1)
    grep -q FAULT <<< "$out" && continue
    [ $t = pred-frame-local ] || grep -q '\[0x50000\] = 0$' <<< "$out" || continue
    ctl=$((ctl + 1))
  done
  [ $ctl -eq 2 ] || { echo "    O-106's control -ccv-test-pred-frame-any not caught: $ctl of 2"; bad=1; }
  [ $bad -eq 0 ] && echo "  PASS  faults: F-ALIGN precise and predicate-gated, a multi-predicate frame 16-byte aligned (O-106), F-WIDTH ignores the predicate, F-ILLEGAL, F-FETCH, F-BARRIER" \
                 || { echo "  FAIL  the fault model"; return 1; }
}
# O-98: code bounds are page-granular (64 KiB pages, the core's). An
# instruction whose end page lies past the image's is F-FETCH at its PC; one
# ending past the image within its last page decodes. An image outside one
# 2^24-aligned block is a launch error. The control decodes a straddling
# instruction from the image alone (F-ILLEGAL, as before O-98).
run_straddle() {
  local bad=0 out rc ctl=0 base want
  python3 "$AS" "$JSON" test/faults/straddle.s "$TMP/st.bin" >/dev/null || return 1
  head -c 6 "$TMP/st.bin" > "$TMP/st6.bin"
  for pair in "0xfffa:FAULT F-FETCH  pc=0xfffe  lanes=ffffffff" \
              "0x1000:FAULT F-FETCH  pc=0x1008  lanes=ffffffff"; do
    base=${pair%%:*}; want=${pair#*:}
    out=$("$SIM" "$TMP/st6.bin" -code-base=$base 2>&1); rc=$?
    [ $rc -eq 3 ] && grep -qF "$want" <<< "$out" \
      || { echo "    straddle at $base: want '$want' (status 3), got status $rc: $out"; bad=1; }
    out=$("$SIM" "$TMP/st6.bin" -code-base=$base -ccv-test-fetch-straddle-illegal 2>&1)
    grep -qF "$want" <<< "$out" || ctl=$((ctl + 1))
  done
  out=$("$SIM" "$TMP/st6.bin" -code-base=0xfffffc 2>&1); rc=$?
  [ $rc -eq 1 ] && grep -q "not in one 2^24-aligned block" <<< "$out" \
    || { echo "    an image across a 2^24 boundary launched: status $rc: $out"; bad=1; }
  out=$("$SIM" "$TMP/st6.bin" -code-base=0xfffffc -ccv-test-no-launch-limits 2>&1)
  grep -q "not in one" <<< "$out" || ctl=$((ctl + 1))
  [ $bad -eq 0 ] && echo "  PASS  O-98: a straddle past the last page is F-FETCH, within it decodes; an image across a 2^24 block is refused" \
                 || { echo "  FAIL  O-98's fetch bounds"; return 1; }
  [ $ctl -eq 3 ] && echo "  PASS  controls -ccv-test-fetch-straddle-illegal and -ccv-test-no-launch-limits are caught: 3 of 3" \
                 || { echo "  FAIL  O-98's controls: $ctl of 3 caught"; return 1; }
}
# F-RO (O-51, O-61; TI-26): a store any byte of which is read-only -- the
# .const range, here [0x50000, 0x50006) by -const-range, or the whole launch
# window -- faults per lane, gated, after F-ALIGN; loads, and a store starting
# at the limit, do not. Every faulting case must leave memory as poked.
run_ro() {
  local bad=0 t want out rc
  local mem="-poke 0x50000=57005 -poke 0x50004=48879 -poke 0x50008=4660 -peek 0x50000 -peek 0x50004 -peek 0x50008"
  for pair in "ro-const:FAULT F-RO  pc=0x1010  lanes=00000001  addr=0x50000" \
              "ro-straddle:FAULT F-RO  pc=0x100a  lanes=ffffffff  addr=0x50004" \
              "ro-launch:FAULT F-RO  pc=0x1008  lanes=ffffffff  addr=0x20040" \
              "ro-gated:FAULT F-RO  pc=0x1014  lanes=ffff0000  addr=0x50000" \
              "ro-pred:FAULT F-RO  pc=0x100e  lanes=ffff0000  addr=0x20040" \
              "ro-load:" "ro-limit:"; do
    t=${pair%%:*}; want=${pair#*:}
    python3 "$AS" "$JSON" "test/faults/$t.s" "$TMP/f.bin" >/dev/null || { bad=1; continue; }
    out=$("$SIM" "$TMP/f.bin" -const-range 0x50000:0x50006 $mem 2>&1); rc=$?
    if [ -z "$want" ]; then
      if [ $rc -ne 0 ] || grep -q FAULT <<< "$out"; then
        echo "    $t: faulted where nothing is read-only: $out"; bad=1; fi
    elif [ $rc -ne 3 ] || ! grep -qF "$want" <<< "$out"; then
      echo "    $t: want '$want' (status 3), got status $rc: $out"; bad=1
    else
      for w in "0x50000] = 57005" "0x50004] = 48879" "0x50008] = 4660"; do
        grep -qF "[$w" <<< "$out" || { echo "    $t: not precise, [$w changed"; bad=1; }
      done
    fi
  done
  # The control for ro-straddle: the store at the limit landed.
  python3 "$AS" "$JSON" test/faults/ro-limit.s "$TMP/f.bin" >/dev/null &&
    grep -qF "[0x50004] = 5095151" <<< "$("$SIM" "$TMP/f.bin" -const-range 0x50000:0x50006 $mem 2>&1)" ||
    { echo "    ro-limit: the store at const_limit did not land"; bad=1; }
  # The oracle's init record carries the range, for MIU's const_base and
  # const_limit (TI-26).
  "$SIM" "$TMP/f.bin" -const-range 0x50000:0x50006 -oracle "$TMP/ro.jsonl" >/dev/null 2>&1
  head -1 "$TMP/ro.jsonl" | grep -qF '"const":[327680,327686]' ||
    { echo "    the oracle's init record has no .const range"; bad=1; }
  # TI-28: a faulting kernel's oracle ends with the faulting instruction's
  # record (kind "fault", no defs, each executing lane's address and no
  # value), the fault, and the state the rollback left -- in which lane 1's
  # store to 0x50008, outside the range, did not land.
  python3 "$AS" "$JSON" test/faults/ro-const.s "$TMP/f.bin" >/dev/null &&
    "$SIM" "$TMP/f.bin" -const-range 0x50000:0x50006 -poke 0x50008=4660 \
      -oracle "$TMP/ro.jsonl" >/dev/null 2>&1
  python3 - "$TMP/ro.jsonl" <<'PY' || bad=1
import json, sys
r = [json.loads(l) for l in open(sys.argv[1])]
ins, flt, fin = r[-3], r[-2], r[-1]
ok = (ins.get("kind") == "fault" and ins.get("defs") == [] and len(ins["mem"]) == 32
      and all("val" not in m and m["w"] == 1 for m in ins["mem"])
      and ins["mem"][1]["addr"] == 0x50008
      and flt.get("fault", {}).get("cause") == "F-RO"
      and [0x50008, 4660] in fin.get("final", {}).get("mem", []))
if not ok:
    print("    the faulting kernel's oracle is not instruction, fault, final state (TI-28)")
sys.exit(0 if ok else 1)
PY
  [ $bad -eq 0 ] && echo "  PASS  F-RO: .const and the launch window, any byte, per lane and gated, precise; loads and the limit itself do not fault; the oracle records the faulting instruction and the state after it" \
                 || { echo "  FAIL  F-RO"; return 1; }
}

echo
echo "  --- the fault model (ISA v1.9 section 12) ---"
run_faults || fail=1
run_straddle || fail=1
run_ro || fail=1
# F-ADDR (O-75): a .global address is the exact sum, and one outside
# [0, 2^48) faults, per lane and precisely; the last word below 2^48 is
# mapped. (.shared wraps at 2^32 instead: tools/check-barcount.sh.)
run_addr() {
  local bad=0 t want out rc
  local mem="-poke 0xffffffffffc0=5 -poke 0xfffffffffffc=6 -peek 0xffffffffffc0 -peek 0xfffffffffffc"
  for pair in "addr-high:FAULT F-ADDR  pc=0x1016  lanes=ffff0000  addr=0x1000000000000" \
              "addr-neg:FAULT F-ADDR  pc=0x1004  lanes=ffffffff  addr=0xfffffffffffffffc" \
              "monitor-addr:FAULT F-ADDR  pc=0x100c  lanes=ffffffff  addr=0x1000000000000"; do
    t=${pair%%:*}; want=${pair#*:}
    python3 "$AS" "$JSON" "test/faults/$t.s" "$TMP/f.bin" >/dev/null || { bad=1; continue; }
    out=$("$SIM" "$TMP/f.bin" $mem 2>&1); rc=$?
    if [ $rc -ne 3 ] || ! grep -qF "$want" <<< "$out"; then
      echo "    $t: want '$want' (status 3), got status $rc: $out"; bad=1
    elif ! grep -qF "[0xffffffffffc0] = 5" <<< "$out"; then
      echo "    $t: not precise, a lane below 2^48 stored"; bad=1
    fi
  done
  # The control: 2^48 - 4 is mapped, and the store lands.
  python3 "$AS" "$JSON" test/faults/addr-limit.s "$TMP/f.bin" >/dev/null &&
    out=$("$SIM" "$TMP/f.bin" $mem 2>&1) &&
    grep -qF "[0xfffffffffffc] = 77" <<< "$out" ||
    { echo "    addr-limit: the store below 2^48 did not land: $out"; bad=1; }
  # monitor's control (O-97): guarded off, it forms no address and cannot fault.
  sed 's/MONITOR       4,/MONITOR       0,/' test/faults/monitor-addr.s > "$TMP/mg.s"
  python3 "$AS" "$JSON" "$TMP/mg.s" "$TMP/f.bin" >/dev/null &&
    out=$("$SIM" "$TMP/f.bin" 2>&1) && ! grep -q FAULT <<< "$out" ||
    { echo "    monitor-addr guarded off: faulted or failed: $out"; bad=1; }
  [ $bad -eq 0 ] && echo "  PASS  F-ADDR: a .global sum at or past 2^48, or below 0, faults per lane and precisely; 2^48 - 4 does not; so does monitor's line, guarded or not" \
                 || { echo "  FAIL  F-ADDR"; return 1; }
}
run_addr || fail=1

echo
echo "  --- call and ret (F-21) ---"
run_call || fail=1

# The compiler side: CCVInsertChwidth places the mode switches, and the two
# things that are easy to get wrong are both pinned here. Default code has no
# 16-bit integer width to place (F-199: i16 runs at 32 bits, narrow accesses
# are sized), so this runs the configuration that still has one.
chw=$(build/ccv-llc test/accept/chwidth-i16.ll -o - -ccv-test-i16-legal -ccv-test-no-sized -ccv-no-narrow-kernels 2>/dev/null)
if ! grep -q "chwidth r" <<< "$chw"; then
  echo "  FAIL  no chwidth emitted for a 16-bit kernel"
  fail=1
elif grep -qE "^	chwidth r1," <<< "$chw"; then
  # r1 is the store's base address. §3 takes transfer size from rdata's
  # chwidth alone, and invariant 11 says an address is never narrow. A
  # per-instruction width tag sets the mode here; a per-operand one does not.
  echo "  FAIL  chwidth set on the store's base address register"
  echo "$chw" | sed 's/^/        /'
  fail=1
else
  echo "  PASS  chwidth placed on data registers only ($(echo "$chw" | grep -c "chwidth") emitted, incl. chwidth.multi)"
fi

# F-111: the base+DISPLACEMENT form of a 16-bit global access. The base+index
# form has checked the memory type since a `short` kernel first clobbered its
# neighbour; this form did not, and selected the 32-bit instruction -- so the
# data register was 32 bits wide at the access and narrowed afterwards, which
# makes the transfer four bytes for a two-byte element. Both the load (reading
# past the end) and the store (writing over the next element) are wrong, and
# neither shows up in any value the kernel is asked about.
#
# The tell is a WIDENING chwidth: the whole kernel works at 16 bits, so every
# width change in it should be to width code 1. Selecting the wide form forces
# a `chwidth.multi <mask>, 0` back to 32 before the store.
bo=$(build/ccv-llc test/accept/base-offset-i16.ll -o - 2>/dev/null)
if [ -z "$bo" ]; then
  echo "  FAIL  base-offset-i16.ll did not compile"
  fail=1
elif grep -q "ld.global.u16" <<< "$bo" && grep -q "st.global.16" <<< "$bo" &&
     ! grep -qE "^	(ld|st)\.global r" <<< "$bo"; then
  # O-80: the sized forms name the transfer in the opcode, so a 16-bit access
  # cannot move four bytes whatever the data register's width.
  echo "  PASS  16-bit base+offset accesses take the sized forms ($(grep -cE 'global\.(u16|16)' <<< "$bo") accesses, O-80)"
elif grep -qE "chwidth(\.multi)? [^,]+, 0$" <<< "$bo"; then
  echo "  FAIL  16-bit base+offset access selected the 32-bit form"
  echo "        (a widening chwidth in an all-16-bit kernel means the"
  echo "         transfer is four bytes wide for a two-byte element)"
  echo "$bo" | sed 's/^/        /'
  fail=1
else
  echo "  PASS  16-bit base+offset access stays 16 bits ($(echo "$bo" | grep -c 'global') accesses, no widening)"
fi
# zext is free under O-38 -- widening clears the exposed bits, which IS the
# zero-extension. If a masking instruction ever appears in that path, either
# O-38 was reverted or the pattern stopped firing.
zx=$(echo "$chw" | sed -n '/zext_is_free:/,/exit/p')
if grep -qE "^	(and|f48) " <<< "$zx"; then
  echo "  FAIL  zext emitted a masking instruction; O-38 makes it free"
  echo "$zx" | sed 's/^/        /'
  fail=1
else
  echo "  PASS  zext costs no instruction beyond the width change (O-38)"
fi

# A 16-bit kernel end to end, including the bytes it must NOT touch.
./tools/check-divconst.sh || fail=1
./tools/check-narrow.sh || fail=1
# The same kernel with a loop. F-87 moved the width transitions onto the
# incoming edges, so the loop runs narrow for its whole lifetime and never
# re-establishes the mode -- which is the saving and also the risk.
./tools/check-narrow-loop.sh || fail=1

# --- select lowers to a predicated move, not `sel` (F-58) ------------------
# `sel` (§4 point 19) writes all 32 lanes and spends the qualifier on the
# selector; a predicated `mov` writes only the guarded lanes (invariant 10) and
# gives the same answer for the conditional-overwrite shape, which is every
# select the compiler has ever generated here. The difference is 31 lane
# activations and it is invisible in results, so nothing else would catch a
# regression.
echo
echo "  --- select lowering ---"
sel_out=$(build/ccv-llc test/accept/select-predicated.ll -o - 2>/dev/null)
if grep -qw sel <<< "$sel_out"; then
  echo "  FAIL  select lowered to \`sel\`, which activates all 32 lanes"
  echo "$sel_out" | grep -w sel | sed 's/^/        /'
  fail=1
elif grep -q "@p[0-9] mov" <<< "$sel_out"; then
  echo "  PASS  select lowers to a predicated move ($(echo "$sel_out" | grep -c "@p[0-9] mov") of them)"
else
  echo "  FAIL  select produced neither \`sel\` nor a predicated move"
  fail=1
fi

# --- backend: what it accepts, and what it refuses LOUDLY ------------------
# Invariant 11 means no register holds an address, so the backend consumes
# address arithmetic before type legalization (F-20). That combine is a
# whitelist; anything outside it used to reach the legalizer and crash with
# SIGSEGV or a stack-smash abort and no diagnostic. These assert that every
# such case is a diagnostic (exit 1) instead -- a crash is indistinguishable
# from a compiler bug and tells the user nothing.
echo
echo "  --- backend accept / reject ---"
# An empty suite must not pass. Every one of these files was gitignored by a
# stray *.ll rule, so a fresh clone would have run zero cases and said nothing.
for d in test/accept test/reject; do
  n=$(find "$d" -name '*.ll' 2>/dev/null | wc -l)
  if [ "$n" -eq 0 ]; then
    echo "  FAIL  $d is empty -- the suite is missing, not passing"; fail=1
  fi
done
if [ -x build/ccv-llc ]; then
  for f in test/accept/*.ll; do
    # An object, not a listing: the encoder checks every immediate fits its
    # field, and a listing never reaches it.
    if build/ccv-llc "$f" -o "$TMP/a.o" -obj >/dev/null 2>&1; then
      echo "  PASS  accepts $(basename "$f")"
    else
      echo "  FAIL  rejects $(basename "$f") -- should compile"; fail=1
    fi
  done
  # Each test names the diagnostic it exists for (`; expect:`), so a module
  # that several rules reject still proves its own one fires.
  for f in test/reject/*.ll; do
    out=$(build/ccv-llc "$f" -o "$TMP/r.s" 2>&1); rc=$?
    want=$(sed -n 's/^; expect: //p' "$f" | head -1)
    if [ -z "$want" ]; then
      echo "  FAIL  $(basename "$f") names no '; expect:' diagnostic"; fail=1
    elif [ $rc -eq 1 ] && grep -q "cannot be lowered" <<< "$out" &&
         grep -qF -- "- $want in @" <<< "$out"; then
      echo "  PASS  diagnoses $(basename "$f"): $want"
    elif [ $rc -eq 0 ]; then
      echo "  FAIL  $(basename "$f") compiled -- should be rejected"; fail=1
    elif [ $rc -eq 1 ] && grep -q "cannot be lowered" <<< "$out"; then
      echo "  FAIL  $(basename "$f") was rejected, but not with '$want'"; fail=1
    else
      echo "  FAIL  $(basename "$f") crashed (rc=$rc) instead of diagnosing"; fail=1
    fi
  done
else
  echo "  (ccv-llc not built; skipping)"
fi

# --- the whole pipeline: CUDA source -> executed result --------------------
echo
./tools/run-e2e.sh || fail=1

echo
./tools/run-reduce.sh || fail=1

# --- integer division: compiles AND computes -------------------------------
# Every primitive the expansion uses tested correct on its own; the kernel was
# still wrong. Only executing it finds that.
echo
echo "  --- integer division (expanded in IR) ---"
if [ -x build/ccv-llc ]; then
  if build/ccv-llc test/accept/integer-divide.ll -o "$TMP/dv.o" -obj 2>/dev/null &&
     llvm-objcopy -O binary --only-section=.text "$TMP/dv.o" "$TMP/dv.bin"; then
    dargs=(-poke 0x20020=3)
    for i in $(seq 0 15); do dargs+=(-peek $((0x30000 + i*4))); done
    dout=$("$SIM" "$TMP/dv.bin" "${dargs[@]}" 2>&1)
    dbad=0
    for i in $(seq 0 15); do
      got=$(echo "$dout" | grep -oP "\[0x$(printf %x $((0x30000 + i*4)))\] = \K\d+")
      want=$(( (i*7 + 13) / (i + 1) ))
      [ "$got" = "$want" ] || { echo "    lane $i: got $got, want $want"; dbad=1; }
    done
    [ $dbad -eq 0 ] && echo "  PASS  udiv by a runtime value, 16 lanes" \
                    || { echo "  FAIL  udiv results wrong"; fail=1; }
  else
    echo "  FAIL  integer-divide.ll did not compile"; fail=1
  fi
fi

# --- division exactness (F-48, O-31, O-35) ---------------------------------
echo
echo "  --- integer-reciprocal division ---"
./tools/check-div.sh 12 || fail=1

# The 16-bit figure in §4's `rcp.u32` contract is a measurement, and this is the
# measurement. It re-derives the minimum accuracy each candidate sequence needs,
# so nobody can quietly shorten the sequence past what the hardware promises.
python3 tools/model-rcp.py --samples 20000 || fail=1

# --- IEEE fp32 division, 1/x and sqrtf over an approximate SFU --------------
# (F-49, O-36, F-62, F-178, IS-12.) Two checks that catch different things:
# the model checks the ALGORITHM against exact rounding -- every reduced
# divisor and argument at every seed error up to 2 ulps, and sampled divides;
# `model-ieee-sfu --all` adds every float -- and the simulator run checks the
# MACHINE. The model's control drops the divide's residual check of the last
# bit and sqrt's refinement, which a correctly rounded SFU would have hidden.
echo
echo "  --- IEEE fp32 division, 1/x and sqrtf ---"
build/model-ieee-sfu --divs 500000 || fail=1
if build/model-ieee-sfu --divs 500000 --control >/dev/null; then
  echo "  FAIL  control: model-ieee-sfu --control still passed"; fail=1
else
  echo "  PASS  control: model-ieee-sfu --control fails, as an exact SFU would hide"
fi
./tools/check-fdiv.sh 20 || fail=1

# --- the FP SFU's values (O-70) --------------------------------------------
# ccv-sim's values are its own integer arithmetic (SfuMath.cpp). check-sfu-math
# holds them to the host's double functions, and to mpmath's judgement where a
# double is too near a midpoint (test/sfu-hard-cases.txt, every such input in
# FP32); and -sfu-error-ulps 2 to O-70's bound. The controls: truncation for
# rounding, and -sfu-error-ulps 3 against the same bound.
echo
echo "  --- the FP SFU's values (O-70) ---"
build/check-sfu-math --sample 4093 || fail=1
if build/check-sfu-math --sample 65521 --control >/dev/null; then
  echo "  FAIL  control: check-sfu-math --control (truncation) still passed"; fail=1
else
  echo "  PASS  control: truncating instead of rounding is caught"
fi
build/check-sfu-math --within 2 2 4093 || fail=1
if build/check-sfu-math --within 3 2 65521 >/dev/null; then
  echo "  FAIL  control: -sfu-error-ulps 3 still within O-70's bound"; fail=1
else
  echo "  PASS  control: -sfu-error-ulps 3 is caught outside O-70's bound"
fi

# --- lane-0 masking (O-33) -------------------------------------------------
echo
echo "  --- warp-uniform lane-0 masking ---"
./tools/check-mask.sh || fail=1

# --- uniformity-report buckets (F-57) --------------------------------------
# The report is evidence for a spec change, so a bucket that names an encoding
# limit must contain only that limit. See the header of the script.
echo
echo "  --- uniformity report buckets ---"
./tools/check-uniformity-buckets.sh || fail=1

# --- branch relaxation (F-28) ---------------------------------------------
# Neither direction is visible in the .s: it prints `bra.short` whether or not
# the assembler grew it. So check the objects. The short half is a diamond,
# which needs an unconditional branch in any block order (test/accept/
# branch-short.ll); reduce.cu was it until the reconvergence layout.
echo
echo "  --- branch relaxation ---"
if [ -x build/ccv-llc ]; then
  relax_ok=1
  build/ccv-llc test/accept/branch-short.ll -o "$TMP/rd.o" -obj &&
    llvm-objcopy -O binary --only-section=.text "$TMP/rd.o" "$TMP/short.bin" || relax_ok=0
  build/ccv-llc test/accept/branch-relax.ll -o "$TMP/rx.o" -obj &&
    llvm-objcopy -O binary --only-section=.text "$TMP/rx.o" "$TMP/relaxed.bin" || relax_ok=0
  if [ $relax_ok -eq 1 ]; then
    python3 tools/check-relaxation.py "$JSON" "$TMP/short.bin" "$TMP/relaxed.bin" || fail=1
  else
    echo "  FAIL  could not build the relaxation inputs"; fail=1
  fi
fi

# --- srd's destination is never narrow (F-157) -----------------------------
# srd truncates to its register's width (§5.3, invariant 3), so a narrow
# destination aliases every CTA above some index onto a lower one -- no fault,
# a plausible wrong answer at scale. The backend refuses it by name. Today no
# narrow srd can be built, so the refusal is proven by a mutation: pretend
# srd's destination is 16-bit, and the compile must fail naming F-157. The
# unmutated compile must still succeed and still emit srd.
echo
echo "  --- srd destination width ---"
if [ -x build/ccv-llc ]; then
  if grep -q "srd " <<< "$(build/ccv-llc test/accept/base-index.ll -o - 2>/dev/null)"; then
    echo "  PASS  srd compiles at 32 bits"
  else
    echo "  FAIL  base-index.ll no longer compiles to an srd"; fail=1
  fi
  # (A subshell, so the shell's own "Aborted" notice stays out of the log.)
  if ! (build/ccv-llc test/accept/base-index.ll -o /dev/null -ccv-test-narrow-srd \
       2>"$TMP/srd.err"; exit $?) 2>/dev/null && grep -q "srd's destination must be 32 bits wide.*F-157" "$TMP/srd.err"; then
    echo "  PASS  a narrow srd destination is refused, by name"
  else
    echo "  FAIL  a narrow srd destination was not refused"; fail=1
  fi
fi

# --- assembler / encoder cross-check --------------------------------------
# ccv-as.py encodes from the TableGen JSON; the C++ MCCodeEmitter encodes from
# gen-emitter. Two independent paths over one description (roadmap F-6).
echo
echo "  --- assembler vs generated encoder ---"
python3 "$AS" "$JSON" test/smoke.s "$TMP/smoke.bin" >/dev/null
if python3 tools/check-assembler.py "$JSON" test/smoke.s "$TMP/smoke.bin"; then
  echo "  PASS  independent encoders agree"
else
  echo "  FAIL  encoder disagreement"; fail=1
fi

echo
[ $fail -eq 0 ] && echo "  all simulator tests pass" || echo "  SIMULATOR TESTS FAILED"
exit $fail
