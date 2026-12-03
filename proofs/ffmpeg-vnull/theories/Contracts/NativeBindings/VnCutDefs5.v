From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWG.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.Exp.VLU.
Require NativeWorld.Exp.VLU1.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnRules.
Require NativeWorld.FnPc.FnRulesA.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteA.
Require NativeWorld.FnPc.FnSiteF.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.FnPc.FnTable5.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation fr_nxV := (@NativeWorld.Exp.DrvWG.fr_nxV native_image_ctx) (only parsing).
Local Notation genWW := (@NativeWorld.Exp.DrvWG.genWW native_image_ctx) (only parsing).
Local Notation mc_nxV := (@NativeWorld.Exp.DrvWG.mc_nxV native_image_ctx) (only parsing).
Local Notation ms_nxV := (@NativeWorld.Exp.DrvWG.ms_nxV native_image_ctx) (only parsing).
Local Notation pm_nxV := (@NativeWorld.Exp.DrvWG.pm_nxV native_image_ctx) (only parsing).
Local Notation rn_nxV := (@NativeWorld.Exp.DrvWG.rn_nxV native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld.Lib.Reusable Require Import YL0g.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import DrvLDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep.
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs BigV.
From NativeWorld.Exp Require Import DrvUDefs.
From NativeWorld.Exp Require Import VLDefs DrvWDefs DrvWG.
From NativeWorld.Exp Require VLU.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import VLInv DrvPEnt VnEnt DrvPDefs VLU1 DrvWG.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvLRDefs.
From NativeWorld.VSkel Require Import VsBridgeA.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnSiteG FnSiteF FnRules FnSiteA FnRulesA FnTable5.
Import ListNotations.
Open Scope Z_scope.
(* VnCutDefs5 (2026-11-13, site-alloc job): VnCutDefs4 over FnRulesA.srule2 (FnTable5).
   VnCutDefs4 (2026-11-13, site-rules job): VnCutDefs2 for a LIST OF RULES (FnRules.srule): the run stops at the entry
   of every rule's callee; an arrival is a site of the first rule at that pc whose check passes; a segment in which
   some arrival passes no rule's check is generated without cuts (the callee's code is walked there).
   VnCutDefs2: computation only (untrusted generators; FnTable2.all_ok checks what they produce).
   The call table of VNULL's n = 0 half for av_freep's contract with BOTH kinds of site: an arrival at av_freep is a
   NULL site (freepN_check) or a real-free site (freepR_check: the slot holds a live ghost block); a segment in
   which some arrival passes neither check is generated without cuts.  The explorer also follows memcpy, realloc
   and the zero-length split, so the cut continues past the first memcpy (where FnTable's generator stopped). *)
Definition XS0 : list Z := [VL_SCAN; 0x7cb28; RA_LIB].
Definition ra_of (s : sstate) : Z := match sr_get (ss_regs s) 1 with SLit z => z | _ => 0 end.
Definition arr : Type := (nat * sstate * nat * list (nat * sv))%type.
Fixpoint find_rule (i : nat) (l : list srule2) (ss : sstate) (gs : list (nat * sv)) (k : nat) : option nat :=
  match l with
  | [] => None
  | R :: t => if (ss_pc ss =? r2_pc R) && r2_check R ss gs (ra_of ss) k then Some i else find_rule (S i) t ss gs k
  end.
Section d. Context {fx : FPState}.
Variable rules : list srule2.
Variables (lin : bool) (thr thrc N : Z).
Fixpoint expl (dp : nat) (acc : list arr) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : certU * list arr * bool :=
match dp with O => (CULeaf, acc, false) | S d' =>
  let '(s1, st) := run_stopsU lin FUEL (stopV thr thrc (map r2_pc rules ++ XS0) []) (coalesce_ss ss0) in
  let pc := ss_pc s1 in
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) :=
    match r with
    | Some (s2, k2, g2) => let '(c, a, b) := expl d' acc s2 k2 g2 in (mk c, a, b)
    | None => (mk CULeaf, acc, false)
    end in
  match st with
  | RS_stopped (SR_branch bc a b) =>
    let '(ct, a1, b1) := expl d' acc (add_cond s1 (mkAC bc a b)) k gs in
    let '(cf, a2, b2) := expl d' a1 (add_cond s1 (mkAC (neg_bc bc) a b)) k gs in
    (CUBranch ct cf, a2, b1 && b2)
  | RS_running =>
    if existsb (fun R => pc =? r2_pc R) rules then
      let fr := find_rule O rules s1 gs k in
      (CUGoto (length acc) (fst (ren_by_au (NativeWorld.Exp.VLU.utgt_fixed (TJU s1 k gs)) s1 (reord s1 s1))),
       acc ++ [(match fr with Some i => i | None => O end, s1, k, gs)],
       match fr with Some _ => true | None => false end)
    else if pc =? PM_ENTRY then nxt (pm_nxV N s1 k gs) CUPm
    else if pc =? REA_PC then nxt (rn_nxV N s1 k gs) CUReallocNull
    else if pc =? FREE_PC then
      if fnull_check s1 then nxt (Some (fnull_state s1, k, gs)) CUFreeNull else nxt (fr_nxV s1 k gs) CUFree
    else if pc =? MEMSET_PC then nxt (ms_nxV N s1 k gs) CUMemset
    else if pc =? MEMCPY_PC then
      if maybe0 s1 then
        let '(ct, a1, b1) := expl d' acc (a2_zero s1 BC_EQ) k gs in
        let '(cf, a2, b2) := expl d' a1 (a2_zero s1 BC_NE) k gs in
        (CUSplit0 ct cf, a2, b1 && b2)
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then nxt (mc0_nxV s1 k gs) CUMemcpy0
      else nxt (mc_nxV N s1 k gs) CUMemcpy
    else (CULeaf, acc, false)
  | _ => (CULeaf, acc, false)
  end
end.
Fixpoint build (fuel : nat) (n0 : nat) (ss : sstate) (k : nat) (gs : list (nat * sv)) : certU * list nat * list site :=
match fuel with
| O => (genWW lin thr thrc N XS0 400 [] ss k gs, [], [])
| S f =>
  let '(c, ar, ok) := expl 40 [] ss k gs in
  if ok && negb (Nat.eqb (length ar) 0) then
    let m := length ar in
    let '(recs, extra, _) :=
      fold_left (fun (st : list site * list site * nat) (a : arr) =>
        let '(recs, extra, nx) := st in
        let '(r, J, kJ, gJ) := a in
        let '(cj, nextj, newj) := build f nx (s_ret rules r J (ra_of J) kJ) (s_k rules r kJ) (s_g rules r J (ra_of J) kJ gJ) in
        (recs ++ [(r, J, kJ, gJ, ra_of J, cj, nextj)], extra ++ newj, (nx + length newj)%nat)) ar ([], [], (n0 + m)%nat) in
    (c, seq n0 m, recs ++ extra)
  else (genWW lin thr thrc N XS0 400 [] ss k gs, [], [])
end.
End d.
Definition site_sum (s : site) := let '(r, J, k, g, ra, c, nx) := s in (r, sr_get (ss_regs J) 10, ra, k, length g, ushape c, nx).

End NativeWorldImage.
