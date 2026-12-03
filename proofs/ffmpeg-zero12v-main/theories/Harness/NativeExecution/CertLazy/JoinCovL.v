(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.JoinCov. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.JoinCov.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require LoopCovL YP09L.

Definition chunk_cov3L := ltac2:(sibling '(@Exp.JoinCov.chunk_cov3)
  [('(@Exp.LoopCov.sv_eqv), '(@LoopCovL.sv_eqvL))]).
Lemma chunk_cov3L_eq : @chunk_cov3L = @Exp.JoinCov.chunk_cov3.
Proof. unfold chunk_cov3L.
  try rewrite LoopCovL.sv_eqvL_eq.
  reflexivity. Qed.

Definition ex_cov3L := ltac2:(sibling '(@Exp.JoinCov.ex_cov3)
  [('(@Exp.JoinCov.chunk_cov3), '(@chunk_cov3L))]).
Lemma ex_cov3L_eq : @ex_cov3L = @Exp.JoinCov.ex_cov3.
Proof. unfold ex_cov3L.
  try rewrite chunk_cov3L_eq.
  reflexivity. Qed.

Definition region_cov3L := ltac2:(sibling '(@Exp.JoinCov.region_cov3)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.JoinCov.ex_cov3), '(@ex_cov3L))]).
Lemma region_cov3L_eq : @region_cov3L = @Exp.JoinCov.region_cov3.
Proof. unfold region_cov3L.
  try rewrite LazyBody.forallbL_eq.
  try rewrite ex_cov3L_eq.
  reflexivity. Qed.

Definition mem_cov3L := ltac2:(sibling '(@Exp.JoinCov.mem_cov3)
  [('(@Exp.JoinCov.region_cov3), '(@region_cov3L))]).
Lemma mem_cov3L_eq : @mem_cov3L = @Exp.JoinCov.mem_cov3.
Proof. unfold mem_cov3L.
  try rewrite region_cov3L_eq.
  reflexivity. Qed.

Definition ss_covers3L := ltac2:(sibling '(@Exp.JoinCov.ss_covers3)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@Exp.LoopCov.lst_cov), '(@LoopCovL.lst_covL));
   ('(@Exp.LoopCov.resv_cov), '(@LoopCovL.resv_covL));
   ('(@ProofKit.Reusable.YP09.regions_wf), '(@YP09L.regions_wfL));
   ('(@Exp.JoinCov.mem_cov3), '(@mem_cov3L));
   ('(@Exp.LoopCov.atom_cov), '(@LoopCovL.atom_covL));
   ('(@Exp.LoopCov.cond_cov), '(@LoopCovL.cond_covL));
   ('(@Exp.LoopCov.alias_cov), '(@LoopCovL.alias_covL))]).
Lemma ss_covers3L_eq : @ss_covers3L = @Exp.JoinCov.ss_covers3.
Proof. unfold ss_covers3L.
  try rewrite LazyBody.forallbL_eq.
  try rewrite LoopCovL.lst_covL_eq.
  try rewrite LoopCovL.resv_covL_eq.
  try rewrite YP09L.regions_wfL_eq.
  try rewrite mem_cov3L_eq.
  try rewrite LoopCovL.atom_covL_eq.
  try rewrite LoopCovL.cond_covL_eq.
  try rewrite LoopCovL.alias_covL_eq.
  reflexivity. Qed.
