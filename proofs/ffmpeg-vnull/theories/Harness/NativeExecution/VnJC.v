From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgRun.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.HdJBA6.
Require NativeWorld.Exp.HdJPA6.
Require NativeWorld.Exp.VnJ_L1.
Require NativeWorld.Exp.VnJ_L2n.
Require NativeWorld.Exp.VnJ_L2z.
Require NativeWorld.Exp.VnJ_pre.
Require NativeWorld.Exp.VnJ_preL.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation J3 := (@NativeWorld.Exp.VLInv.J3 native_image_ctx) (only parsing).
Local Notation XS := (@NativeWorld.Exp.ReaX01.XS native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation vnullJ_L1_ok := (@NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok native_image_ctx) (only parsing).
Local Notation vnullJ_L2n_ok := (@NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok native_image_ctx) (only parsing).
Local Notation vnullJ_L2z_ok := (@NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok native_image_ctx) (only parsing).
Local Notation vnullJ_preL_ok := (@NativeWorld.Exp.VnJ_preL.vnullJ_preL_ok native_image_ctx) (only parsing).
Local Notation vnullJ_pre_ok := (@NativeWorld.Exp.VnJ_pre.vnullJ_pre_ok native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.  The >1024 verdicts on the
   whole certificates HdJBA6.FULL (first call, from DrvJ2Ent.pj_first) and HdJBA6.FULLL (a later call, from
   pj_later): CUJoin's unfolding of DrvJ2Defs.driveJ_ok (driveJ_join) splits each into the three join fz_lt checks,
   the three loop conjuncts (VnJ_L1 / VnJ_L2z / VnJ_L2n, shared by FULL and FULLL) and the pre-open conjunct (VnJ_pre /
   VnJ_preL).  Also certLR_ok and certB_live 0 <= 21 of both certificates. *)
From Stdlib Require Import ZArith NArith List Bool Lia.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJ2Ent DrvJ2Defs DrvJ2LDefs.
From Exp Require Import LoopCov.
From NativeWorld.Exp Require Import DrvLDefs DrvLRDefs DrvBDefs HdJPA6 HdJBA6.
From NativeWorld.Exp Require DrvGen CfgRun VnJ_pre VnJ_preL VnJ_L1 VnJ_L2z VnJ_L2n.
Import ListNotations. Open Scope Z_scope.

Lemma driveJ_join : forall {fx : FPState} runf lc thr thrc N xs d ts J kJ gsJ sub rest ss0 k gs,
  (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) fx runf lc thr thrc N xs d ts (CUJoin J kJ gsJ sub rest) ss0 k gs =
  fz_lt (tfzU ts) kJ && driveJ_ok runf lc thr thrc N xs d ts rest J kJ gsJ &&
  driveJ_ok runf lc thr thrc N xs d (TJU J kJ gsJ :: ts) sub ss0 k gs.
Proof. reflexivity. Qed.

Lemma driveJ_join3 : forall {fx : FPState} runf lc thr thrc N xs d J1 k1 g1 J2 k2 g2 J3 k3 g3 pre l3 l2 l1 ss k gs,
  fz_lt (tfzU []) k1 = true -> (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) fx runf lc thr thrc N xs d [] l1 J1 k1 g1 = true ->
  fz_lt (tfzU [TJU J1 k1 g1]) k2 = true -> driveJ_ok runf lc thr thrc N xs d [TJU J1 k1 g1] l2 J2 k2 g2 = true ->
  fz_lt (tfzU [TJU J2 k2 g2; TJU J1 k1 g1]) k3 = true ->
  driveJ_ok runf lc thr thrc N xs d [TJU J2 k2 g2; TJU J1 k1 g1] l3 J3 k3 g3 = true ->
  driveJ_ok runf lc thr thrc N xs d [TJU J3 k3 g3; TJU J2 k2 g2; TJU J1 k1 g1] pre ss k gs = true ->
  driveJ_ok runf lc thr thrc N xs d [] (CUJoin J1 k1 g1 (CUJoin J2 k2 g2 (CUJoin J3 k3 g3 pre l3) l2) l1) ss k gs = true.
Proof.
intros fx runf lc thr thrc N xs d J1 k1 g1 J2 k2 g2 J3 k3 g3 pre l3 l2 l1 ss k gs F1 D1 F2 D2 F3 D3 D4.
rewrite !driveJ_join. rewrite F1, D1, F2, D2, F3, D3, D4. reflexivity.
Qed.

Lemma vnullJ_fz1 : fz_lt (tfzU []) K1 = true. Proof. vm_compute. reflexivity. Qed.
Lemma vnullJ_fz2 : fz_lt (tfzU [T1]) K2z = true. Proof. vm_compute. reflexivity. Qed.
Lemma vnullJ_fz3 : fz_lt (tfzU [T2z; T1]) K2n = true. Proof. vm_compute. reflexivity. Qed.

Theorem vnullJ_first_ok : forall fx : FPState,
  (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) fx (run_stopsU true) leafJ 64 128 NativeWorld.Exp.CfgRun.NMAX XS 8 [] FULL pj_first NativeWorld.Exp.DrvGen.K0 [] = true.
Proof.
intros fx. exact (driveJ_join3 _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  vnullJ_fz1 (NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok fx) vnullJ_fz2 (NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok fx) vnullJ_fz3 (NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok fx)
  (NativeWorld.Exp.VnJ_pre.vnullJ_pre_ok fx)).
Qed.
Theorem vnullJ_later_ok : forall fx : FPState,
  (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) fx (run_stopsU true) leafJ 64 128 NativeWorld.Exp.CfgRun.NMAX XS 8 [] FULLL pj_later NativeWorld.Exp.DrvGen.K0 [] = true.
Proof.
intros fx. exact (driveJ_join3 _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  vnullJ_fz1 (NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok fx) vnullJ_fz2 (NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok fx) vnullJ_fz3 (NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok fx)
  (NativeWorld.Exp.VnJ_preL.vnullJ_preL_ok fx)).
Qed.

Lemma vnullJ_first_lr : certLR_ok FULL = true. Proof. vm_compute. reflexivity. Qed.
Lemma vnullJ_later_lr : certLR_ok FULLL = true. Proof. vm_compute. reflexivity. Qed.
Lemma vnullJ_live_first : (certB_live 0 FULL <= 21)%nat. Proof. apply Nat.leb_le. vm_compute. reflexivity. Qed.
Lemma vnullJ_live_later : (certB_live 0 FULLL <= 21)%nat. Proof. apply Nat.leb_le. vm_compute. reflexivity. Qed.

Print Assumptions vnullJ_first_ok.
Print Assumptions vnullJ_later_ok.
Print Assumptions vnullJ_first_lr.
Print Assumptions vnullJ_later_lr.
Print Assumptions vnullJ_live_first.
Print Assumptions vnullJ_live_later.

End NativeWorldImage.
