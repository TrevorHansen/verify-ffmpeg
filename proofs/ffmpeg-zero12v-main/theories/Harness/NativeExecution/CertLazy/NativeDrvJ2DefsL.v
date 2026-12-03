(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvJ2Defs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvJ2Defs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDrv6DefsL NativeDrvDefsL SupportYL01L YP0mL.

Definition is_end_condL := ltac2:(sibling '(@NativeWorld.Exp.DrvJ2Defs.is_end_cond)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma is_end_condL_eq : @is_end_condL = @NativeWorld.Exp.DrvJ2Defs.is_end_cond.
Proof. unfold is_end_condL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition cfg_ins_okPL := ltac2:(sibling '(@NativeWorld.Exp.DrvJ2Defs.cfg_ins_okP)
  [('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.block_sep_check), '(@SupportYL01L.block_sep_checkL));
   ('(@NativeWorld.Exp.DrvJ2Defs.is_end_cond), '(@is_end_condL))]).
Lemma cfg_ins_okPL_eq : @cfg_ins_okPL = @NativeWorld.Exp.DrvJ2Defs.cfg_ins_okP.
Proof. unfold cfg_ins_okPL.
  try rewrite LazyBody.existsbL_eq.
  try rewrite SupportYL01L.block_sep_checkL_eq.
  try rewrite is_end_condL_eq.
  reflexivity. Qed.

Definition runJL := ltac2:(sibling '(@NativeWorld.Exp.DrvJ2Defs.runJ)
  [('(@NativeWorld.Exp.DrvDefs.anch_eqb), '(@NativeDrvDefsL.anch_eqbL));
   ('(@NativeWorld.Exp.DrvJ2Defs.cfg_ins_okP), '(@cfg_ins_okPL));
   ('(@NativeWorld.Exp.Drv6Defs.gbL), '(@NativeDrv6DefsL.gbLL));
   ('(@NativeWorld.Exp.DrvDefs.coalesce_ss), '(@NativeDrvDefsL.coalesce_ssL));
   ('(@NativeWorld.Exp.DrvDefs.wr_checkb), '(@NativeDrvDefsL.wr_checkbL));
   ('(@NativeWorld.Exp.DrvDefs.DKEEP), '(@NativeDrvDefsL.DKEEPL))]).
Lemma runJL_eq : @runJL = @NativeWorld.Exp.DrvJ2Defs.runJ.
Proof. unfold runJL.
  try rewrite NativeDrvDefsL.anch_eqbL_eq.
  try rewrite cfg_ins_okPL_eq.
  try rewrite NativeDrv6DefsL.gbLL_eq.
  try rewrite NativeDrvDefsL.coalesce_ssL_eq.
  try rewrite NativeDrvDefsL.wr_checkbL_eq.
  try rewrite NativeDrvDefsL.DKEEPL_eq.
  reflexivity. Qed.
