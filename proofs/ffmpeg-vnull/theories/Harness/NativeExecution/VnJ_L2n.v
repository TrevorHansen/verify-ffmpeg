From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgRun.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.HdJBA6.
Require NativeWorld.Exp.HdJPA6.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation XS := (@NativeWorld.Exp.ReaX01.XS native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer, after HdJZ6_pre.v / HdJW6_1.v
   (the ANULL run dir's tmp/t).  The loop conjunct of the >1024 certificates FULL / FULLL for head I2n (HdJBA6.L2n from P2n, under the targets [T2z; T1]), stated as a lemma over DrvUDefs.run_stopsU true (DrvJ2Sound's run, on
   VNULL's own zsegs) and checked by the kernel. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJ2Ent DrvJ2Defs DrvJ2LDefs.
From Exp Require Import LoopCov.
From NativeWorld.Exp Require Import DrvLDefs HdJPA6 HdJBA6.
From NativeWorld.Exp Require DrvGen CfgRun.
Import ListNotations. Open Scope Z_scope.
Time Lemma vnullJ_L2n_ok : forall fx : FPState,
  (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) fx (run_stopsU true) leafJ 64 128 NativeWorld.Exp.CfgRun.NMAX XS 8 [T2z; T1] L2n P2n K2n GS2n = true.
Proof. intros fx. vm_cast_no_check (eq_refl true). Time Qed.
Print Assumptions vnullJ_L2n_ok.

End NativeWorldImage.
