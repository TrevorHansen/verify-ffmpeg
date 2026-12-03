(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.ExtLoop. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.ExtLoop.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require ExtLinL LoopCovL YP09L.

Definition al_okL := ltac2:(sibling '(@Exp.ExtLoop.al_ok)
  []).
Lemma al_okL_eq : @al_okL = @Exp.ExtLoop.al_ok.
Proof. reflexivity. Qed.

Definition range_okXL := ltac2:(sibling '(@Exp.ExtLoop.range_okX)
  [('(@Exp.LoopCov.range_ok), '(@LoopCovL.range_okL));
   ('(@Exp.ExtLin.vbnd), '(@ExtLinL.vbndL));
   ('(@Exp.ExtLoop.al_ok), '(@al_okL))]).
Lemma range_okXL_eq : @range_okXL = @Exp.ExtLoop.range_okX.
Proof. unfold range_okXL.
  try rewrite LoopCovL.range_okL_eq.
  try rewrite ExtLinL.vbndL_eq.
  try rewrite al_okL_eq.
  reflexivity. Qed.

Definition atom_covXL := ltac2:(sibling '(@Exp.ExtLoop.atom_covX)
  [('(@Exp.LoopCov.atom_cov), '(@LoopCovL.atom_covL));
   ('(@Exp.ExtLoop.range_okX), '(@range_okXL))]).
Lemma atom_covXL_eq : @atom_covXL = @Exp.ExtLoop.atom_covX.
Proof. unfold atom_covXL.
  try rewrite LoopCovL.atom_covL_eq.
  try rewrite range_okXL_eq.
  reflexivity. Qed.

Definition ss_coversAL := ltac2:(sibling '(@Exp.ExtLoop.ss_coversA)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.LoopCov.lst_cov), '(@LoopCovL.lst_covL));
   ('(@Exp.LoopCov.resv_cov), '(@LoopCovL.resv_covL));
   ('(@ProofKit.Reusable.YP09.regions_wf), '(@YP09L.regions_wfL));
   ('(@Exp.LoopCov.mem_cov), '(@LoopCovL.mem_covL));
   ('(@Exp.ExtLoop.atom_covX), '(@atom_covXL));
   ('(@Exp.LoopCov.cond_cov), '(@LoopCovL.cond_covL));
   ('(@Exp.LoopCov.alias_cov), '(@LoopCovL.alias_covL))]).
Lemma ss_coversAL_eq : @ss_coversAL = @Exp.ExtLoop.ss_coversA.
Proof. unfold ss_coversAL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite LoopCovL.lst_covL_eq.
  try rewrite LoopCovL.resv_covL_eq.
  try rewrite YP09L.regions_wfL_eq.
  try rewrite LoopCovL.mem_covL_eq.
  try rewrite atom_covXL_eq.
  try rewrite LoopCovL.cond_covL_eq.
  try rewrite LoopCovL.alias_covL_eq.
  reflexivity. Qed.

Definition lf_covL := ltac2:(sibling '(@Exp.ExtLoop.lf_cov)
  [('(@Exp.ExtLin.lsubst), '(@ExtLinL.lsubstL));
   ('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL))]).
Lemma lf_covL_eq : @lf_covL = @Exp.ExtLoop.lf_cov.
Proof. unfold lf_covL.
  try rewrite ExtLinL.lsubstL_eq.
  try rewrite ExtLinL.lin_leL_eq.
  reflexivity. Qed.

Definition lsub_eqL := ltac2:(sibling '(@Exp.ExtLoop.lsub_eq)
  [('(@Exp.ExtLin.lsubst), '(@ExtLinL.lsubstL))]).
Lemma lsub_eqL_eq : @lsub_eqL = @Exp.ExtLoop.lsub_eq.
Proof. unfold lsub_eqL.
  try rewrite ExtLinL.lsubstL_eq.
  reflexivity. Qed.

Definition xc_covL := ltac2:(sibling '(@Exp.ExtLoop.xc_cov)
  [('(@Exp.ExtLin.lsubst), '(@ExtLinL.lsubstL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL));
   ('(@Exp.ExtLin.lin_le), '(@ExtLinL.lin_leL))]).
Lemma xc_covL_eq : @xc_covL = @Exp.ExtLoop.xc_cov.
Proof. unfold xc_covL.
  try rewrite ExtLinL.lsubstL_eq.
  try rewrite LazyBody.existsbL_eq.
  try rewrite ExtLinL.lin_leL_eq.
  reflexivity. Qed.

Definition xr_covL := ltac2:(sibling '(@Exp.ExtLoop.xr_cov)
  [('(@Exp.ExtLoop.lsub_eq), '(@lsub_eqL));
   ('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.ExtLoop.xc_cov), '(@xc_covL))]).
Lemma xr_covL_eq : @xr_covL = @Exp.ExtLoop.xr_cov.
Proof. unfold xr_covL.
  try rewrite lsub_eqL_eq.
  try rewrite LazyBody.forallbL_eq.
  try rewrite xc_covL_eq.
  reflexivity. Qed.

Definition xrs_covL := ltac2:(sibling '(@Exp.ExtLoop.xrs_cov)
  [('(@Exp.ExtLoop.xr_cov), '(@xr_covL))]).
Lemma xrs_covL_eq : @xrs_covL = @Exp.ExtLoop.xrs_cov.
Proof. unfold xrs_covL.
  try rewrite xr_covL_eq.
  reflexivity. Qed.

Definition x_covL := ltac2:(sibling '(@Exp.ExtLoop.x_cov)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.ExtLoop.lf_cov), '(@lf_covL));
   ('(@Exp.ExtLoop.xrs_cov), '(@xrs_covL))]).
Lemma x_covL_eq : @x_covL = @Exp.ExtLoop.x_cov.
Proof. unfold x_covL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite lf_covL_eq.
  try rewrite xrs_covL_eq.
  reflexivity. Qed.
