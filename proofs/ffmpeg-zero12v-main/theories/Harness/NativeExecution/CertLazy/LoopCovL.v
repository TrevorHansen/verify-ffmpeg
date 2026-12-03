(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.LoopCov. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.LoopCov.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP09L YP0eL YP0mL.

Definition mk_ren_lL := ltac2:(sibling '(@Exp.LoopCov.mk_ren_l)
  [('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma mk_ren_lL_eq : @mk_ren_lL = @Exp.LoopCov.mk_ren_l.
Proof. unfold mk_ren_lL.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.

Definition mk_renL := ltac2:(sibling '(@Exp.LoopCov.mk_ren)
  [('(@Exp.LoopCov.mk_ren_l), '(@mk_ren_lL))]).
Lemma mk_renL_eq : @mk_renL = @Exp.LoopCov.mk_ren.
Proof. unfold mk_renL.
  try rewrite mk_ren_lL_eq.
  reflexivity. Qed.

Definition sv_eqvL := ltac2:(sibling '(@Exp.LoopCov.sv_eqv)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma sv_eqvL_eq : @sv_eqvL = @Exp.LoopCov.sv_eqv.
Proof. unfold sv_eqvL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition lst_covL := ltac2:(sibling '(@Exp.LoopCov.lst_cov)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.LoopCov.sv_eqv), '(@sv_eqvL))]).
Lemma lst_covL_eq : @lst_covL = @Exp.LoopCov.lst_cov.
Proof. unfold lst_covL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite sv_eqvL_eq.
  reflexivity. Qed.

Definition resv_covL := ltac2:(sibling '(@Exp.LoopCov.resv_cov)
  [('(@Exp.LoopCov.sv_eqv), '(@sv_eqvL))]).
Lemma resv_covL_eq : @resv_covL = @Exp.LoopCov.resv_cov.
Proof. unfold resv_covL.
  try rewrite sv_eqvL_eq.
  reflexivity. Qed.

Definition cv_covL := ltac2:(sibling '(@Exp.LoopCov.cv_cov)
  [('(@Exp.LoopCov.sv_eqv), '(@sv_eqvL))]).
Lemma cv_covL_eq : @cv_covL = @Exp.LoopCov.cv_cov.
Proof. unfold cv_covL.
  try rewrite sv_eqvL_eq.
  reflexivity. Qed.

Definition chunk_covL := ltac2:(sibling '(@Exp.LoopCov.chunk_cov)
  [('(@Exp.LoopCov.cv_cov), '(@cv_covL))]).
Lemma chunk_covL_eq : @chunk_covL = @Exp.LoopCov.chunk_cov.
Proof. unfold chunk_covL.
  try rewrite cv_covL_eq.
  reflexivity. Qed.

Definition region_covL := ltac2:(sibling '(@Exp.LoopCov.region_cov)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL));
   ('(@Exp.LoopCov.chunk_cov), '(@chunk_covL))]).
Lemma region_covL_eq : @region_covL = @Exp.LoopCov.region_cov.
Proof. unfold region_covL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite LazyBody.existsbL_eq.
  try rewrite chunk_covL_eq.
  reflexivity. Qed.

Definition mem_covL := ltac2:(sibling '(@Exp.LoopCov.mem_cov)
  [('(@Exp.LoopCov.region_cov), '(@region_covL))]).
Lemma mem_covL_eq : @mem_covL = @Exp.LoopCov.mem_cov.
Proof. unfold mem_covL.
  try rewrite region_covL_eq.
  reflexivity. Qed.

Definition range_okL := ltac2:(sibling '(@Exp.LoopCov.range_ok)
  [('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL));
   ('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L))]).
Lemma range_okL_eq : @range_okL = @Exp.LoopCov.range_ok.
Proof. unfold range_okL.
  try rewrite YP0mL.sv_rangeL_eq.
  try rewrite YP0eL.decide_cond2L_eq.
  reflexivity. Qed.

Definition atom_covL := ltac2:(sibling '(@Exp.LoopCov.atom_cov)
  [('(@Exp.LoopCov.range_ok), '(@range_okL))]).
Lemma atom_covL_eq : @atom_covL = @Exp.LoopCov.atom_cov.
Proof. unfold atom_covL.
  try rewrite range_okL_eq.
  reflexivity. Qed.

Definition cond_covL := ltac2:(sibling '(@Exp.LoopCov.cond_cov)
  [('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L))]).
Lemma cond_covL_eq : @cond_covL = @Exp.LoopCov.cond_cov.
Proof. unfold cond_covL.
  try rewrite YP0eL.decide_cond2L_eq.
  reflexivity. Qed.

Definition alias_covL := ltac2:(sibling '(@Exp.LoopCov.alias_cov)
  [('(@Exp.LoopCov.sv_eqv), '(@sv_eqvL));
   ('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L))]).
Lemma alias_covL_eq : @alias_covL = @Exp.LoopCov.alias_cov.
Proof. unfold alias_covL.
  try rewrite sv_eqvL_eq.
  try rewrite YP0eL.decide_cond2L_eq.
  reflexivity. Qed.

Definition ss_coversL := ltac2:(sibling '(@Exp.LoopCov.ss_covers)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.LoopCov.lst_cov), '(@lst_covL));
   ('(@Exp.LoopCov.resv_cov), '(@resv_covL));
   ('(@ProofKit.Reusable.YP09.regions_wf), '(@YP09L.regions_wfL));
   ('(@Exp.LoopCov.mem_cov), '(@mem_covL));
   ('(@Exp.LoopCov.atom_cov), '(@atom_covL));
   ('(@Exp.LoopCov.cond_cov), '(@cond_covL));
   ('(@Exp.LoopCov.alias_cov), '(@alias_covL))]).
Lemma ss_coversL_eq : @ss_coversL = @Exp.LoopCov.ss_covers.
Proof. unfold ss_coversL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite lst_covL_eq.
  try rewrite resv_covL_eq.
  try rewrite YP09L.regions_wfL_eq.
  try rewrite mem_covL_eq.
  try rewrite atom_covL_eq.
  try rewrite cond_covL_eq.
  try rewrite alias_covL_eq.
  reflexivity. Qed.
