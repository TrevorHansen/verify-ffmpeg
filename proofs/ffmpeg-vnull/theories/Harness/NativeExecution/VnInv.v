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
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvPG.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvVInv.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWG.
Require NativeWorld.Exp.DrvWInv.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.Exp.VLU.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnI1.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvPInv.v (the ANULL run dir's tmp/t) for VNULL's kit: the invariant rebuilt from VnI1 (the arrivals from VnEnt.v_first) in place of DrvPI1; two diagnostic evaluations dropped. *)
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
From NativeWorld.Exp Require Import VLInv DrvPEnt VnEnt VnI1 DrvPDefs DrvPG.
From NativeWorld.Exp Require DrvVInv DrvWInv.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
(* DrvPInv: computation only.  VLInv / DrvVInv / DrvWInv's loop-head invariant rebuilt from DrvPI1's join PJ3 (the
   arrivals from VnEnt.v_first): VLInv.mk_inv with the end in + n of PJ3 (PEND), then the end as the atom AE (246) with
   AE = in + n a condition, then the 104-byte blocks' zero chunks in 4-byte pieces.  No region on atom 10 and no
   ghost entry for it: the payload is atoms 10 / 11 only. *)
Definition PEND : sv := nth 9 (ss_regs PJ3) (SLit 0).
Definition pinv_facts (L : sstate) : facts :=
  let G := ss_facts L in
  mkFacts ((AD, mkAF 4096 (2 ^ 47 + 1024) 0) :: (AIT, mkAF 0 8095 0) :: (AEC, mkAF 0 MAXPIX 0) :: f_atoms G)
          (mkAC BC_LTU (SOff AD 0) PEND :: mkAC BC_GEU (SOff AD 0) (SOff 10 0) :: f_conds G) (f_alias G).
Definition pmk_inv (L : sstate) : sstate :=
  mkSST VL_LOOP (inv_regs L) (ss_fregs L) (map inv_region (ss_mem L)) None (pinv_facts L).
Definition PINV0 : sstate := Eval vm_compute in pmk_inv PJ3.
Definition AE : nat := 246.
Fixpoint prep_end (v : sv) : sv :=
  if sv_eqb v PEND then SOff AE 0 else
  match v with
  | SAlu op a b => SAlu op (prep_end a) (prep_end b)
  | SAluw op a b => SAluw op (prep_end a) (prep_end b)
  | SMd op a b => SMd op (prep_end a) (prep_end b)
  | SMdw op a b => SMdw op (prep_end a) (prep_end b)
  | SExt sg w a => SExt sg w (prep_end a)
  | _ => v
  end.
Definition prep_cond (c : acond) : acond := mkAC (ac_c c) (prep_end (ac_a c)) (prep_end (ac_b c)).
Definition PINV1 : sstate := Eval vm_compute in
  let G := ss_facts PINV0 in
  mkSST (ss_pc PINV0) (map prep_end (ss_regs PINV0)) (ss_fregs PINV0) (ss_mem PINV0) (ss_resv PINV0)
    (mkFacts (f_atoms G) (mkAC BC_EQ (SOff AE 0) PEND :: map prep_cond (f_conds G)) (f_alias G)).
Definition PM_E1 : meas := MDown (SAlu ALU_SUB (SOff AE 0) (SOff AD 0)).
Definition prep_cv (c : cval) : cval := match c with CVal w v => CVal w (prep_end v) | _ => c end.
Definition pinv2_region (r : YP09.region) : YP09.region :=
  let cs := map (fun c => mkChunk (c_off c) (prep_cv (c_val c))) (r_chunks r) in
  let cs' := match r_base r with
             | Some n => if (r_lo r =? 0) && (r_hi r =? 104) && negb (Nat.eqb n 0) then flat_map NativeWorld.Exp.DrvWInv.split_ch cs else cs
             | None => cs end in
  YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) cs'.
Definition PINV2 : sstate := Eval vm_compute in
  mkSST (ss_pc PINV1) (ss_regs PINV1) (ss_fregs PINV1) (map pinv2_region (ss_mem PINV1)) (ss_resv PINV1) (ss_facts PINV1).
Definition pfixed : list nat := map fst PGSI ++ [0%nat; 10%nat; 11%nat].
Time Eval vm_compute in map (fun L => let L' := reord PINV2 L in let '(s, bad) := ren_by_au pfixed PINV2 L' in
   (bad, ss_covers3W (map fst PGSI) s PINV2 L')) PARR.
(* the old INV2 against the new one, regions (base, lo, hi, chunks) *)
(* the invariant for both calls: the first call writes 0x2031f0 (8 bytes, 1922624) before the loop, the later call
   arrives with it unknown (the l_entry pattern gives no bytes there), so its chunk is dropped *)
Definition drop_chunk_at (o : Z) (r : YP09.region) : YP09.region :=
  match r_base r with
  | None => YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) (List.filter (fun c => negb (c_off c =? o)) (r_chunks r))
  | Some _ => r end.
Definition PINV2W : sstate := Eval vm_compute in
  mkSST (ss_pc PINV2) (ss_regs PINV2) (ss_fregs PINV2) (map (drop_chunk_at 0x2031f0) (ss_mem PINV2)) (ss_resv PINV2) (ss_facts PINV2).
Time Eval vm_compute in map (fun L => let L' := reord PINV2W L in let '(s, bad) := ren_by_au pfixed PINV2W L' in
   (bad, ss_covers3W (map fst PGSI) s PINV2W L')) PARR.

End NativeWorldImage.
