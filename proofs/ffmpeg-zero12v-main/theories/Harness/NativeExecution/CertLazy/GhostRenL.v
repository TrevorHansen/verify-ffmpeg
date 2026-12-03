(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.GhostRen. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.GhostRen.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require JoinCovL LinFML LoopCovL DrvJCXL NativeDrvSDefsL NativeDrvUDefsL NativeJoinDefsL YP09L YP0mL.

Definition atom_renL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.atom_ren)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma atom_renL_eq : @atom_renL = @NativeWorld.Exp.GhostRen.atom_ren.
Proof. unfold atom_renL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition gs_ren1L := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.gs_ren1)
  [('(@NativeWorld.Exp.GhostRen.atom_ren), '(@atom_renL));
   ('(@Exp.LoopCov.sv_eqv), '(@LoopCovL.sv_eqvL))]).
Lemma gs_ren1L_eq : @gs_ren1L = @NativeWorld.Exp.GhostRen.gs_ren1.
Proof. unfold gs_ren1L.
  try rewrite atom_renL_eq.
  try rewrite LoopCovL.sv_eqvL_eq.
  reflexivity. Qed.

Definition gs_renbL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.gs_renb)
  [('(@NativeWorld.Exp.DrvSDefs.all2), '(@NativeDrvSDefsL.all2L));
   ('(@NativeWorld.Exp.GhostRen.gs_ren1), '(@gs_ren1L))]).
Lemma gs_renbL_eq : @gs_renbL = @NativeWorld.Exp.GhostRen.gs_renb.
Proof. unfold gs_renbL.
  try rewrite NativeDrvSDefsL.all2L_eq.
  try rewrite gs_ren1L_eq.
  reflexivity. Qed.

Definition base_renL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.base_ren)
  [('(@NativeWorld.Exp.GhostRen.atom_ren), '(@atom_renL))]).
Lemma base_renL_eq : @base_renL = @NativeWorld.Exp.GhostRen.base_ren.
Proof. unfold base_renL.
  try rewrite atom_renL_eq.
  reflexivity. Qed.

Definition region_cov3RL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.region_cov3R)
  [('(@NativeWorld.Exp.GhostRen.base_ren), '(@base_renL));
   ('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.JoinCov.ex_cov3), '(@JoinCovL.ex_cov3L))]).
Lemma region_cov3RL_eq : @region_cov3RL = @NativeWorld.Exp.GhostRen.region_cov3R.
Proof. unfold region_cov3RL.
  try rewrite base_renL_eq.
  try rewrite LazyBody.forallbL_eq.
  try rewrite JoinCovL.ex_cov3L_eq.
  reflexivity. Qed.

Definition mem_cov3RL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.mem_cov3R)
  [('(@NativeWorld.Exp.GhostRen.region_cov3R), '(@region_cov3RL))]).
Lemma mem_cov3RL_eq : @mem_cov3RL = @NativeWorld.Exp.GhostRen.mem_cov3R.
Proof. unfold mem_cov3RL.
  try rewrite region_cov3RL_eq.
  reflexivity. Qed.

Definition atom_fact_leL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.atom_fact_le)
  []).
Lemma atom_fact_leL_eq : @atom_fact_leL = @NativeWorld.Exp.GhostRen.atom_fact_le.
Proof. reflexivity. Qed.

Definition atom_covRL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.atom_covR)
  [('(@Exp.LoopCov.atom_cov), '(@LoopCovL.atom_covL));
   ('(@NativeWorld.Exp.GhostRen.atom_fact_le), '(@atom_fact_leL))]).
Lemma atom_covRL_eq : @atom_covRL = @NativeWorld.Exp.GhostRen.atom_covR.
Proof. unfold atom_covRL.
  try rewrite LoopCovL.atom_covL_eq.
  try rewrite atom_fact_leL_eq.
  reflexivity. Qed.

Definition ss_covers3RL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.ss_covers3R)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.LoopCov.lst_cov), '(@LoopCovL.lst_covL));
   ('(@Exp.LoopCov.resv_cov), '(@LoopCovL.resv_covL));
   ('(@ProofKit.Reusable.YP09.regions_wf), '(@YP09L.regions_wfL));
   ('(@NativeWorld.Exp.GhostRen.mem_cov3R), '(@mem_cov3RL));
   ('(@NativeWorld.Exp.GhostRen.atom_covR), '(@atom_covRL));
   ('(@Exp.LoopCov.cond_cov), '(@LoopCovL.cond_covL));
   ('(@Exp.LoopCov.alias_cov), '(@LoopCovL.alias_covL))]).
Lemma ss_covers3RL_eq : @ss_covers3RL = @NativeWorld.Exp.GhostRen.ss_covers3R.
Proof. unfold ss_covers3RL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite LoopCovL.lst_covL_eq.
  try rewrite LoopCovL.resv_covL_eq.
  try rewrite YP09L.regions_wfL_eq.
  try rewrite mem_cov3RL_eq.
  try rewrite atom_covRL_eq.
  try rewrite LoopCovL.cond_covL_eq.
  try rewrite LoopCovL.alias_covL_eq.
  reflexivity. Qed.

Definition ss_covers3RXL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.ss_covers3RX)
  [('(@NativeWorld.Exp.GhostRen.ss_covers3R), '(@ss_covers3RL));
   ('(@NativeWorld.Exp.DrvJCX.strengthen3X), '(@DrvJCXL.strengthen3XL));
   ('(@Exp.LinFM.lin_unsat), '(@LinFML.lin_unsatL))]).
Lemma ss_covers3RXL_eq : @ss_covers3RXL = @NativeWorld.Exp.GhostRen.ss_covers3RX.
Proof. unfold ss_covers3RXL.
  try rewrite ss_covers3RL_eq.
  try rewrite DrvJCXL.strengthen3XL_eq.
  try rewrite LinFML.lin_unsatL_eq.
  reflexivity. Qed.

Definition rkeyRL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.rkeyR)
  [('(@NativeWorld.Exp.GhostRen.base_ren), '(@base_renL))]).
Lemma rkeyRL_eq : @rkeyRL = @NativeWorld.Exp.GhostRen.rkeyR.
Proof. unfold rkeyRL.
  try rewrite base_renL_eq.
  reflexivity. Qed.

Definition reordRL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.reordR)
  [('(@NativeWorld.Exp.GhostRen.rkeyR), '(@rkeyRL))]).
Lemma reordRL_eq : @reordRL = @NativeWorld.Exp.GhostRen.reordR.
Proof. unfold reordRL.
  try rewrite rkeyRL_eq.
  reflexivity. Qed.

Definition gotoR_okL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.gotoR_ok)
  [('(@NativeWorld.Exp.GhostRen.ss_covers3RX), '(@ss_covers3RXL));
   ('(@NativeWorld.Exp.GhostRen.reordR), '(@reordRL));
   ('(@NativeWorld.Exp.JoinDefs.anch_sub), '(@NativeJoinDefsL.anch_subL))]).
Lemma gotoR_okL_eq : @gotoR_okL = @NativeWorld.Exp.GhostRen.gotoR_ok.
Proof. unfold gotoR_okL.
  try rewrite ss_covers3RXL_eq.
  try rewrite reordRL_eq.
  try rewrite NativeJoinDefsL.anch_subL_eq.
  reflexivity. Qed.

Definition goto_chkRnL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.goto_chkRn)
  [('(@NativeWorld.Exp.DrvUDefs.gs_lt), '(@NativeDrvUDefsL.gs_ltL));
   ('(@NativeWorld.Exp.GhostRen.gs_renb), '(@gs_renbL));
   ('(@NativeWorld.Exp.GhostRen.gotoR_ok), '(@gotoR_okL));
   ('(@NativeWorld.Exp.DrvJCX.meas_decDX), '(@DrvJCXL.meas_decDXL))]).
Lemma goto_chkRnL_eq : @goto_chkRnL = @NativeWorld.Exp.GhostRen.goto_chkRn.
Proof. unfold goto_chkRnL.
  try rewrite NativeDrvUDefsL.gs_ltL_eq.
  try rewrite gs_renbL_eq.
  try rewrite gotoR_okL_eq.
  try rewrite DrvJCXL.meas_decDXL_eq.
  reflexivity. Qed.

Definition goto_chkRL := ltac2:(sibling '(@NativeWorld.Exp.GhostRen.goto_chkR)
  [('(@NativeWorld.Exp.DrvJCX.goto_chkX), '(@DrvJCXL.goto_chkXL));
   ('(@NativeWorld.Exp.GhostRen.goto_chkRn), '(@goto_chkRnL))]).
Lemma goto_chkRL_eq : @goto_chkRL = @NativeWorld.Exp.GhostRen.goto_chkR.
Proof. unfold goto_chkRL.
  try rewrite DrvJCXL.goto_chkXL_eq.
  try rewrite goto_chkRnL_eq.
  reflexivity. Qed.
