(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvPDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvPDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require DrvSFrL ExtBDefL LinFML LoopCovL NativeDrv6DefsL NativeDrvDefsL NativeDrvSDefsL NativeDrvWDefsL NativeLeafDefsL SupportYL01L YP06L.

Definition addr_srcPL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.addr_srcP)
  [('(@NativeWorld.Exp.DrvWDefs.addr_src), '(@NativeDrvWDefsL.addr_srcL));
   ('(@NativeWorld.Exp.DrvWDefs.src_blk), '(@NativeDrvWDefsL.src_blkL))]).
Lemma addr_srcPL_eq : @addr_srcPL = @NativeWorld.Exp.DrvPDefs.addr_srcP.
Proof. unfold addr_srcPL.
  try rewrite NativeDrvWDefsL.addr_srcL_eq.
  try rewrite NativeDrvWDefsL.src_blkL_eq.
  reflexivity. Qed.

Definition src_ofPL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.src_ofP)
  [('(@NativeWorld.Exp.DrvPDefs.addr_srcP), '(@addr_srcPL))]).
Lemma src_ofPL_eq : @src_ofPL = @NativeWorld.Exp.DrvPDefs.src_ofP.
Proof. unfold src_ofPL.
  try rewrite addr_srcPL_eq.
  reflexivity. Qed.

Definition mcP_hintsL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.mcP_hints)
  [('(@NativeWorld.Exp.DrvPDefs.src_ofP), '(@src_ofPL));
   ('(@NativeWorld.Exp.DrvWDefs.rngV), '(@NativeDrvWDefsL.rngVL));
   ('(@NativeWorld.Exp.Drv6Defs.addr_blk6), '(@NativeDrv6DefsL.addr_blk6L))]).
Lemma mcP_hintsL_eq : @mcP_hintsL = @NativeWorld.Exp.DrvPDefs.mcP_hints.
Proof. unfold mcP_hintsL.
  try rewrite src_ofPL_eq.
  try rewrite NativeDrvWDefsL.rngVL_eq.
  try rewrite NativeDrv6DefsL.addr_blk6L_eq.
  reflexivity. Qed.

Definition mcP_checkL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.mcP_check)
  [('(@NativeWorld.Exp.DrvWDefs.mcV_check), '(@NativeDrvWDefsL.mcV_checkL))]).
Lemma mcP_checkL_eq : @mcP_checkL = @NativeWorld.Exp.DrvPDefs.mcP_check.
Proof. unfold mcP_checkL.
  try rewrite NativeDrvWDefsL.mcV_checkL_eq.
  reflexivity. Qed.

Definition pl_fixedL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.pl_fixed)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma pl_fixedL_eq : @pl_fixedL = @NativeWorld.Exp.DrvPDefs.pl_fixed.
Proof. unfold pl_fixedL.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.

Definition scan_prePL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.scan_preP)
  [('(@Exp.LoopCov.mk_ren), '(@LoopCovL.mk_renL));
   ('(@Exp.ExtBDef.bcovers), '(@ExtBDefL.bcoversL));
   ('(@NativeWorld.Exp.DrvWDefs.scan_fx), '(@NativeDrvWDefsL.scan_fxL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_ltF), '(@YP06L.ss_atoms_ltFL));
   ('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@NativeWorld.Exp.DrvDefs.wr_checkb), '(@NativeDrvDefsL.wr_checkbL));
   ('(@NativeWorld.Exp.DrvDefs.DKEEP), '(@NativeDrvDefsL.DKEEPL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL01.block_sep_check), '(@SupportYL01L.block_sep_checkL));
   ('(@NativeWorld.Exp.DrvSDefs.skl_eqb), '(@NativeDrvSDefsL.skl_eqbL));
   ('(@Exp.DrvSFr.bases_lt), '(@DrvSFrL.bases_ltL));
   ('(@Exp.ExtBDef.loop_check_b), '(@ExtBDefL.loop_check_bL))]).
Lemma scan_prePL_eq : @scan_prePL = @NativeWorld.Exp.DrvPDefs.scan_preP.
Proof. unfold scan_prePL.
  try rewrite LoopCovL.mk_renL_eq.
  try rewrite ExtBDefL.bcoversL_eq.
  try rewrite NativeDrvWDefsL.scan_fxL_eq.
  try rewrite YP06L.ss_atoms_ltFL_eq.
  try rewrite LazyBody.forallbL_eq.
  try rewrite NativeDrvDefsL.wr_checkbL_eq.
  try rewrite NativeDrvDefsL.DKEEPL_eq.
  try rewrite SupportYL01L.block_sep_checkL_eq.
  try rewrite NativeDrvSDefsL.skl_eqbL_eq.
  try rewrite DrvSFrL.bases_ltL_eq.
  try rewrite ExtBDefL.loop_check_bL_eq.
  reflexivity. Qed.

Definition leafPL := ltac2:(sibling '(@NativeWorld.Exp.DrvPDefs.leafP)
  [('(@NativeWorld.Exp.LeafDefs.leaf3g), '(@NativeLeafDefsL.leaf3gL));
   ('(@Exp.LinFM.lin_unsat), '(@LinFML.lin_unsatL));
   ('(@NativeWorld.Exp.DrvWDefs.cond_refuted), '(@NativeDrvWDefsL.cond_refutedL))]).
Lemma leafPL_eq : @leafPL = @NativeWorld.Exp.DrvPDefs.leafP.
Proof. unfold leafPL.
  try rewrite NativeLeafDefsL.leaf3gL_eq.
  try rewrite LinFML.lin_unsatL_eq.
  try rewrite NativeDrvWDefsL.cond_refutedL_eq.
  reflexivity. Qed.
