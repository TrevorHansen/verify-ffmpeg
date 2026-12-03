(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.PmSiteB. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.PmSiteB.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeAvSiteL NativePmSiteAL SupportYL07L YP06L YP0mL.

Definition site_check_ksL := ltac2:(sibling '(@NativeWorld.Exp.PmSiteB.site_check_ks)
  [('(@NativeWorld.Exp.AvSite.site_check_k), '(@NativeAvSiteL.site_check_kL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.relayout_ok), '(@SupportYL07L.relayout_okL));
   ('(@ProofKit.Reusable.YP06.mem_atoms_lt), '(@YP06L.mem_atoms_ltL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_lt), '(@YP06L.ss_atoms_ltL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.call_frame_check), '(@SupportYL07L.call_frame_checkL));
   ('(@NativeWorld.Exp.PmSiteA.slot_avoid_check), '(@NativePmSiteAL.slot_avoid_checkL));
   ('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma site_check_ksL_eq : @site_check_ksL = @NativeWorld.Exp.PmSiteB.site_check_ks.
Proof. unfold site_check_ksL.
  try rewrite NativeAvSiteL.site_check_kL_eq.
  try rewrite SupportYL07L.relayout_okL_eq.
  try rewrite YP06L.mem_atoms_ltL_eq.
  try rewrite YP06L.ss_atoms_ltL_eq.
  try rewrite SupportYL07L.call_frame_checkL_eq.
  try rewrite NativePmSiteAL.slot_avoid_checkL_eq.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.
