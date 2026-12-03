From Exp Require Import SmallMapBudget.
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.CfgRun.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer, after DrvKNum.v.  The numeric
   side conditions of DrvJ2Top2.vnull_big_postKJ at the net contract's allocator parameters (RIa = RK 8000 (2 ^ 28 + 8192) 2 _ 0):
   hmax = 8000, Lm = (2 ^ 28 + 8192), sb = 6, Ub = 2, with Mg = 21 (certB_live of the >1024 certificates FULL / FULLL) and
   N = CfgRun.NMAX = 2 ^ 28 + 64 (the checked verdicts' N). *)
From Stdlib Require Import ZArith List Bool Lia.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK15 YM06 YM02 YM05.
From ProofKit.Reusable Require Import YO0i YO0f YO0g YO0q YO0x YO0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d YO05 YO02 YO03 YO0p YO0j YO0m YO0l YO0n YO0k YO0o.
From Exp Require Import ResA ResB Bal7a.
From NativeWorld.Exp Require CfgRun.
Local Open Scope Z_scope.

Lemma vnull_side_okJ :
  2 ^ 20 <= (2 ^ 28 + 8192) /\ page_round (NativeWorld.Exp.CfgRun.NMAX + IB + UNIT) <= (2 ^ 28 + 8192) /\ 0 <= 6 /\ 8000 < 101 * (2 ^ (6 + 1) - 2 - 6) /\
  Z.of_nat (64 * (S (2 + 21) + 48) + 130) <= 8000 /\ room (SmallMapBudget.bnd_small (2 + 21) 8000 ((2 ^ 28 + 8192)) 6) NativeWorld.Exp.CfgRun.NMAX.
Proof.
unfold room, SmallMapBudget.bnd_small, SmallMapBudget.SMALL_LIMIT, bnd, brkb, shcap, page_round, NativeWorld.Exp.CfgRun.NMAX, MG_LIVE, MG_SLOTS, MG_REQ, MMAX, PGSZ, IB, UNIT, METAS_PER_AREA.
repeat split; unfold Z.le, Z.lt; vm_compute; first [reflexivity | discriminate].
Qed.
Print Assumptions vnull_side_okJ.

End NativeWorldImage.
