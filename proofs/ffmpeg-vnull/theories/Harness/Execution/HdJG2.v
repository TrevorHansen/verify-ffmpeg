(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJG2.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJG2: computation only (untrusted).  HdJG with a load stop (SR_load (Some a) off) kept as an arrival tagged -15 and counted as 2^40 + 2^20 a + off (diagnostics).  HdJG:  DrvJ2G4.genJ4 with the FUZZ_TAG scan: a run that stops at VLDefs.VL_SCAN
   (0x7cf3c, which must be in xs) becomes CUScan (DrvPG.mk_scP), one child per exit of scan_preP, as DrvPG.genP does;
   decJ6 / fillH6 also walk CUScan's children.  fillH6 fills the head placeholders (tag 1) in order with given
   (offset, renaming) pairs: CUGoto (i + offset) renaming. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import
  BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import
  YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import
  YH00 YH02 YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04 YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZImage.
From Exp Require Import StepX CallF CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB AlgnB FoldBytes DrvDefs
  ResB Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a YL0o YL02.
From Exp Require Import LoopCov LoopX JoinCov DrvLDefs.
From Exp Require JoinDefs JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep Drv6Defs Drv6S2 Drv6SDefs BigV.
From Exp Require Import DrvUDefs DrvWDefs CfgDefs.
From Exp Require DrvGen JoinTab.
From Exp Require Import VLDefs DrvWG.
From Exp Require VLU DrvST.
From Exp Require Import DrvWE2 DrvPDefs DrvPG DrvJG.
From Exp Require DrvJG2 DrvJG3.
From Exp Require Import DrvJ2Defs DrvJ2LDefs.
Import ListNotations.
Open Scope Z_scope.

From Exp Require Import VLDefs.
Import DrvJG2.
Fixpoint decJ6 (d : Z) (c : certU) : certU :=
match c with
| CUGoto i s => match tag_of s with Some z => if z <? d then CUGoto (pred i) s else c | None => c end
| CUBranch t e => CUBranch (decJ6 d t) (decJ6 d e)
| CUSplit0 t e => CUSplit0 (decJ6 d t) (decJ6 d e)
| CUJoin J k g t e => CUJoin J k g (decJ6 d t) (decJ6 d e)
| CUPm s => CUPm (decJ6 d s)
| CUFree s => CUFree (decJ6 d s)
| CUFreeNull s => CUFreeNull (decJ6 d s)
| CUReallocNull s => CUReallocNull (decJ6 d s)
| CUMemset s => CUMemset (decJ6 d s)
| CUMemcpy s => CUMemcpy (decJ6 d s)
| CUMemcpy0 s => CUMemcpy0 (decJ6 d s)
| CUScan sc cs => CUScan sc (map (decJ6 d) cs)
| _ => c
end.
Fixpoint fillH6 (c : certU) (sigs : list (nat * ren)) : certU * list (nat * ren) :=
match c with
| CUGoto i s => match tag_of s with
                | Some z => if z =? 1 then match sigs with (o, s') :: t => (CUGoto (i + o) s', t) | [] => (c, []) end else (c, sigs)
                | None => (c, sigs) end
| CUBranch t e => let '(t', s1) := fillH6 t sigs in let '(e', s2) := fillH6 e s1 in (CUBranch t' e', s2)
| CUSplit0 t e => let '(t', s1) := fillH6 t sigs in let '(e', s2) := fillH6 e s1 in (CUSplit0 t' e', s2)
| CUJoin J k g t e => let '(t', s1) := fillH6 t sigs in let '(e', s2) := fillH6 e s1 in (CUJoin J k g t' e', s2)
| CUPm s => let '(s', r) := fillH6 s sigs in (CUPm s', r)
| CUFree s => let '(s', r) := fillH6 s sigs in (CUFree s', r)
| CUFreeNull s => let '(s', r) := fillH6 s sigs in (CUFreeNull s', r)
| CUReallocNull s => let '(s', r) := fillH6 s sigs in (CUReallocNull s', r)
| CUMemset s => let '(s', r) := fillH6 s sigs in (CUMemset s', r)
| CUMemcpy s => let '(s', r) := fillH6 s sigs in (CUMemcpy s', r)
| CUMemcpy0 s => let '(s', r) := fillH6 s sigs in (CUMemcpy0 s', r)
| CUScan sc cs => let '(cs', r) := fold_left (fun acc c' => let '(l, sg) := acc in let '(c'', sg') := fillH6 c' sg in (l ++ [c''], sg')) cs ([], sigs) in (CUScan sc cs', r)
| _ => (c, sigs)
end.
Section g. Context {fx : FPState}.
Variable runf : nat -> (sstate -> bool) -> sstate -> sstate * run_status.
Variable thr thrc : Z.
Variable NJ : Z.
Variable xs : list Z.
Variable jl : list (Z * Z).
Variable B : N.
Local Notation cnt0 := DrvJG3.cnt0.

Fixpoint genJ6 (dp : nat) (jo : list Z) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) (st : list (Z * N)) : grT :=
match dp with O => GRT CULeaf [] (bumpJ st 99) | S d' =>
  if (B <=? cnt0 st)%N then GRT CULeaf [] (bumpJ st 98) else let st := bumpJ st 0 in
  let ss := coalesce_ss ss0 in
  match runJ runf (DrvJG2.stopT thr thrc xs jo) gs ss with
  | None => GRT CULeaf [] (bumpJ (bumpJ st 15) (2 ^ 39 + ss_pc ss))
  | Some (s1r, rs) =>
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) (code : Z) :=
    match r with
    | Some (s2, k2, g2) => let g := genJ6 d' jo s2 k2 g2 (bumpJ st code) in GRT (mk (t_c g)) (t_arr g) (t_st g)
    | None => GRT (mk CULeaf) [] (bumpJ (bumpJ st (100 + code)) (2 ^ 38 + match lit_of (sr_get (ss_regs s1r) 1) with Some r => r | None => 0 end))
    end in
  match rs with
  | RS_stopped (SR_load (Some a) off) => GRT CULeaf [(-15, (s1r, k, gs))] (bumpJ (bumpJ (bumpJ st 14) (2 ^ 32 + ss_pc s1r)) (2 ^ 40 + 2 ^ 20 * Z.of_nat a + off))
  | RS_stopped (SR_branch bc a b) =>
    let t1 := add_cond s1r (mkAC bc a b) in let t0 := add_cond s1r (mkAC (neg_bc bc) a b) in
    let side (jo' : list Z) (s : sstate) (st' : list (Z * N)) : grT :=
      if lin_unsat (ss_facts s) || ne_refuted (ss_facts s) then GRT CULeaf [] (bumpJ (bumpJ st' 16) (2 ^ 35 + ss_pc s1r)) else genJ6 d' jo' s k gs st' in
    let pair (jo' : list Z) (st' : list (Z * N)) : grT :=
      let g1 := side jo' t1 (bumpJ (bumpJ st' 20) (ss_pc s1r)) in let g0 := side jo' t0 (t_st g1) in
      GRT (CUBranch (t_c g1) (t_c g0)) (t_arr g1 ++ t_arr g0) (t_st g0) in
    match match jlook jl (ss_pc s1r) with
          | Some j => if j =? -1 then lit_of (sr_get (ss_regs s1r) 1) else Some j
          | None => None end with
    | Some j =>
      if existsb (Z.eqb j) jo then pair jo st else
      let '(s1', st1) := match runJ runf (DrvJG2.stopT thr thrc xs (j :: jo)) gs ss with Some r => r | None => (ss, RS_ecall) end in
      if negb ((ss_pc s1' =? ss_pc s1r) && is_brJ st1) then pair jo st else
      let dz := Z.of_nat (S (length jo)) in
      let g := pair (j :: jo) st in
      let own := map snd (List.filter (fun x => fst x =? dz) (t_arr g)) in
      let others := List.filter (fun x => negb (fst x =? dz)) (t_arr g) in
      match own with
      | [] => GRT (decJ6 dz (t_c g)) others (bumpJ (t_st g) 63)
      | (L1, _, gs1) :: _ =>
        if negb (forallb (fun x => let '(_, _, g') := x in gs_eqb g' gs1) own) then pair jo (bumpJ (bumpJ st 61) (2 ^ 36 + j)) else
        let nx := S (fold_left (fun m x => let '(_, k', _) := x in Nat.max m k') own k) in
        let Ls := map (fun x => let '(L, _, _) := x in reord L1 L) own in
        match JoinAU.au_many nx L1 [[]] (tl Ls) with
        | Some (J0, sigs, kJ) =>
          let J := (let J2 := add_ne_bug J0 sigs in
                    if forallb (fun p => gotoW_ok (fst p) J2 (snd p) gs1 []) (combine sigs Ls) then J2 else J0) in
          if forallb (fun p => gotoW_ok (fst p) J (snd p) gs1 []) (combine sigs Ls) then
            let sub := fst (fillJ2 dz (t_c g) sigs) in
            let r := genJ6 d' jo J kJ gs1 (bumpJ (bumpJ (t_st g) 60) (2 ^ 37 + j)) in
            GRT (CUJoin J kJ gs1 sub (t_c r)) (others ++ t_arr r) (t_st r)
          else pair jo (bumpJ (bumpJ st 62) (2 ^ 36 + j))
        | None => pair jo (bumpJ (bumpJ st 62) (2 ^ 36 + j))
        end
      end
    | None => pair jo st
    end
  | RS_running =>
    let s1 := s1r in let pc := ss_pc s1 in
    match posZ pc jo 0 with
    | Some i => let dz := Z.of_nat (length jo - i) in GRT (CUGoto i [(PHA, SLit dz)]) [(dz, (s1, k, gs))] st
    | None =>
    if pc =? VL_SCAN then
      let sc := mk_scP s1 k in
      match scan_preP sc s1 k (gbL (ss_facts s1) gs) with
      | Some EX =>
        let '(cs, ar, st') := fold_left (fun acc L => let '(cs, ar, st0) := acc in
                    let L' := scan_exitP L in
                    let g := genJ6 d' jo (exit_stateU L') (Nat.max k (fresh L')) gs st0 in
                    (cs ++ [t_c g], ar ++ t_arr g, t_st g)) EX ([], [], bumpJ st 21) in
        GRT (CUScan sc cs) ar st'
      | None => GRT (CUScan sc []) [] (bumpJ st 121)
      end
    else if pc =? RET_PC then GRT CULeaf [] (bumpJ st 1)
    else if existsb (Z.eqb pc) xs then GRT CULeaf [] (bumpJ st (if pc =? 0x7cf2c then 2 else 3))
    else if pc =? PM_ENTRY then nxt (pm_nxJ NJ s1 k gs) CUPm 4
    else if pc =? REA_PC then nxt (rn_nxJ NJ s1 k gs) CUReallocNull 7
    else if pc =? FREE_PC then
      if fnull_check s1 then nxt (Some (fnull_state s1, k, gs)) CUFreeNull 6 else nxt (fr_nxJ s1 k gs) CUFree 5
    else if pc =? MEMSET_PC then nxt (ms_nxJ NJ s1 k gs) CUMemset 8
    else if pc =? MEMCPY_PC then
      if maybe0J s1 then
        let g1 := genJ6 d' jo (a2_zero s1 BC_EQ) k gs (bumpJ st 10) in let g0 := genJ6 d' jo (a2_zero s1 BC_NE) k gs (t_st g1) in
        GRT (CUSplit0 (t_c g1) (t_c g0)) (t_arr g1 ++ t_arr g0) (t_st g0)
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then nxt (mc0_nxJ s1 k gs) CUMemcpy0 11
      else nxt (mc_nxP NJ s1 k gs) CUMemcpy 9
    else GRT CULeaf [] (bumpJ (bumpJ st 17) (2 ^ 34 + pc))
    end
  | RS_ecall => GRT CULeaf [] (bumpJ st 13)
  | RS_stopped _ => GRT CULeaf [(-14, (s1r, k, gs))] (bumpJ (bumpJ st 14) (2 ^ 33 + ss_pc s1r))
  end
end
end.
End g.
