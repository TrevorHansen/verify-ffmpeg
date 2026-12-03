(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvRDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvRDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require FoldBytesL NativeDrvDefsL SupportYL01L.

Definition rn_hintsL := ltac2:(sibling '(@NativeWorld.Exp.DrvRDefs.rn_hints)
  [('(@Exp.FoldBytes.fold_bytes), '(@FoldBytesL.fold_bytesL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.precall), '(@SupportYL01L.precallL));
   ('(@NativeWorld.Exp.DrvDefs.DKEEP), '(@NativeDrvDefsL.DKEEPL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.drv_add_statics), '(@SupportYL01L.drv_add_staticsL));
   ('(@NativeWorld.Exp.DrvDefs.add_tabs), '(@NativeDrvDefsL.add_tabsL))]).
Lemma rn_hintsL_eq : @rn_hintsL = @NativeWorld.Exp.DrvRDefs.rn_hints.
Proof. unfold rn_hintsL.
  try rewrite FoldBytesL.fold_bytesL_eq.
  try rewrite SupportYL01L.precallL_eq.
  try rewrite NativeDrvDefsL.DKEEPL_eq.
  try rewrite SupportYL01L.drv_add_staticsL_eq.
  try rewrite NativeDrvDefsL.add_tabsL_eq.
  reflexivity. Qed.
