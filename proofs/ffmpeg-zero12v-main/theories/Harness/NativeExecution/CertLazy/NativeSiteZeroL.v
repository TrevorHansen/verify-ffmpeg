(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.ZERO12V.Codec.Link.SiteZero. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.ZERO12V.Codec.Link.SiteZero.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeCallKL NativeDrv6DefsL NativeDrv6S1L NativeDrvDefsL SupportYL01L SupportYL07L YP06L YP0mL.

Definition z_l1L := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteZero.z_l1)
  [('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.precall), '(@SupportYL01L.precallL));
   ('(@NativeWorld.Exp.DrvDefs.DKEEP), '(@NativeDrvDefsL.DKEEPL))]).
Lemma z_l1L_eq : @z_l1L = @NativeWorld.ZERO12V.Codec.Link.SiteZero.z_l1.
Proof. unfold z_l1L.
  try rewrite SupportYL01L.precallL_eq.
  try rewrite NativeDrvDefsL.DKEEPL_eq.
  reflexivity. Qed.

Definition zcheckL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zcheck)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@NativeWorld.Exp.CallK.call_pre_check_k), '(@NativeCallKL.call_pre_check_kL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_lt), '(@YP06L.ss_atoms_ltL));
   ('(@ProofKit.Reusable.YP06.regs_atoms_lt), '(@YP06L.regs_atoms_ltL));
   ('(@NativeWorld.Exp.Drv6S1.gs_atoms_lt), '(@NativeDrv6S1L.gs_atoms_ltL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.keep_check), '(@SupportYL01L.keep_checkL));
   ('(@NativeWorld.Exp.DrvDefs.DKEEP), '(@NativeDrvDefsL.DKEEPL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.relayout_ok), '(@SupportYL07L.relayout_okL));
   ('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.z_l1), '(@z_l1L));
   ('(@ProofKit.Reusable.YP06.mem_atoms_lt), '(@YP06L.mem_atoms_ltL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL07.call_frame_check), '(@SupportYL07L.call_frame_checkL));
   ('(@NativeWorld.Exp.Drv6Defs.gbL), '(@NativeDrv6DefsL.gbLL));
   ('(@ProofKit.Reusable.YP06.sv_atoms_lt), '(@YP06L.sv_atoms_ltL));
   ('(@NativeWorld.Exp.DrvDefs.wr_checkb), '(@NativeDrvDefsL.wr_checkbL))]).
Lemma zcheckL_eq : @zcheckL = @NativeWorld.ZERO12V.Codec.Link.SiteZero.zcheck.
Proof. unfold zcheckL.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite NativeCallKL.call_pre_check_kL_eq.
  try rewrite YP06L.ss_atoms_ltL_eq.
  try rewrite YP06L.regs_atoms_ltL_eq.
  try rewrite NativeDrv6S1L.gs_atoms_ltL_eq.
  try rewrite SupportYL01L.keep_checkL_eq.
  try rewrite NativeDrvDefsL.DKEEPL_eq.
  try rewrite SupportYL07L.relayout_okL_eq.
  try rewrite z_l1L_eq.
  try rewrite YP06L.mem_atoms_ltL_eq.
  try rewrite SupportYL07L.call_frame_checkL_eq.
  try rewrite NativeDrv6DefsL.gbLL_eq.
  try rewrite YP06L.sv_atoms_ltL_eq.
  try rewrite NativeDrvDefsL.wr_checkbL_eq.
  reflexivity. Qed.

Definition zstateL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zstate)
  [('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.z_l1), '(@z_l1L))]).
Lemma zstateL_eq : @zstateL = @NativeWorld.ZERO12V.Codec.Link.SiteZero.zstate.
Proof. unfold zstateL.
  try rewrite z_l1L_eq.
  reflexivity. Qed.

Definition zruleL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zrule)
  [('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zcheck), '(@zcheckL));
   ('(@NativeWorld.ZERO12V.Codec.Link.SiteZero.zstate), '(@zstateL))]).
Lemma zruleL_eq : @zruleL = @NativeWorld.ZERO12V.Codec.Link.SiteZero.zrule.
Proof. unfold zruleL.
  try rewrite zcheckL_eq.
  try rewrite zstateL_eq.
  reflexivity. Qed.
