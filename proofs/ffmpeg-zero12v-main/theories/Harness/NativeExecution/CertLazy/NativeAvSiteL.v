(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.AvSite. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.AvSite.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeCallKL SupportYL01L SupportYL07L YP06L YP0mL.

Definition site_check_kL := ltac2:(sibling '(@NativeWorld.Exp.AvSite.site_check_k)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@NativeWorld.Exp.CallK.call_pre_check_k), '(@NativeCallKL.call_pre_check_kL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.keep_check), '(@SupportYL01L.keep_checkL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.relayout_ok), '(@SupportYL07L.relayout_okL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_lt), '(@YP06L.ss_atoms_ltL));
   ('(@ProofKit.Reusable.YP06.mem_atoms_lt), '(@YP06L.mem_atoms_ltL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.call_frame_check), '(@SupportYL07L.call_frame_checkL))]).
Lemma site_check_kL_eq : @site_check_kL = @NativeWorld.Exp.AvSite.site_check_k.
Proof. unfold site_check_kL.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite NativeCallKL.call_pre_check_kL_eq.
  try rewrite SupportYL01L.keep_checkL_eq.
  try rewrite SupportYL07L.relayout_okL_eq.
  try rewrite YP06L.ss_atoms_ltL_eq.
  try rewrite YP06L.mem_atoms_ltL_eq.
  try rewrite SupportYL07L.call_frame_checkL_eq.
  reflexivity. Qed.
