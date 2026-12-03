(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for ProofKit.Reusable.YP0e. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require ProofKit.Reusable.YP0e.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition itv_withinL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.itv_within)
  []).
Lemma itv_withinL_eq : @itv_withinL = @ProofKit.Reusable.YP0e.itv_within.
Proof. reflexivity. Qed.

Definition rng_aluL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.rng_alu)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL))]).
Lemma rng_aluL_eq : @rng_aluL = @ProofKit.Reusable.YP0e.rng_alu.
Proof. unfold rng_aluL.
  try rewrite itv_withinL_eq.
  reflexivity. Qed.

Definition rng_aluwL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.rng_aluw)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL))]).
Lemma rng_aluwL_eq : @rng_aluwL = @ProofKit.Reusable.YP0e.rng_aluw.
Proof. unfold rng_aluwL.
  try rewrite itv_withinL_eq.
  reflexivity. Qed.

Definition rng_mdL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.rng_md)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL))]).
Lemma rng_mdL_eq : @rng_mdL = @ProofKit.Reusable.YP0e.rng_md.
Proof. unfold rng_mdL.
  try rewrite itv_withinL_eq.
  reflexivity. Qed.

Definition rng_mdwL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.rng_mdw)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL))]).
Lemma rng_mdwL_eq : @rng_mdwL = @ProofKit.Reusable.YP0e.rng_mdw.
Proof. unfold rng_mdwL.
  try rewrite itv_withinL_eq.
  reflexivity. Qed.

Definition rng_extL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.rng_ext)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL))]).
Lemma rng_extL_eq : @rng_extL = @ProofKit.Reusable.YP0e.rng_ext.
Proof. unfold rng_extL.
  try rewrite itv_withinL_eq.
  reflexivity. Qed.

Definition sv_rangesL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.sv_ranges)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL));
   ('(@ProofKit.Reusable.YP0e.rng_alu), '(@rng_aluL));
   ('(@ProofKit.Reusable.YP0e.rng_aluw), '(@rng_aluwL));
   ('(@ProofKit.Reusable.YP0e.rng_md), '(@rng_mdL));
   ('(@ProofKit.Reusable.YP0e.rng_mdw), '(@rng_mdwL));
   ('(@ProofKit.Reusable.YP0e.rng_ext), '(@rng_extL))]).
Lemma sv_rangesL_eq : @sv_rangesL = @ProofKit.Reusable.YP0e.sv_ranges.
Proof. unfold sv_rangesL.
  try rewrite itv_withinL_eq.
  try rewrite rng_aluL_eq.
  try rewrite rng_aluwL_eq.
  try rewrite rng_mdL_eq.
  try rewrite rng_mdwL_eq.
  try rewrite rng_extL_eq.
  reflexivity. Qed.

Definition sv_urangeL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.sv_urange)
  [('(@ProofKit.Reusable.YP0e.sv_ranges), '(@sv_rangesL))]).
Lemma sv_urangeL_eq : @sv_urangeL = @ProofKit.Reusable.YP0e.sv_urange.
Proof. unfold sv_urangeL.
  try rewrite sv_rangesL_eq.
  reflexivity. Qed.

Definition sv_srangeL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.sv_srange)
  [('(@ProofKit.Reusable.YP0e.sv_ranges), '(@sv_rangesL))]).
Lemma sv_srangeL_eq : @sv_srangeL = @ProofKit.Reusable.YP0e.sv_srange.
Proof. unfold sv_srangeL.
  try rewrite sv_rangesL_eq.
  reflexivity. Qed.

Definition itv_disjointL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.itv_disjoint)
  []).
Lemma itv_disjointL_eq : @itv_disjointL = @ProofKit.Reusable.YP0e.itv_disjoint.
Proof. reflexivity. Qed.

Definition decide_eq2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.decide_eq2)
  [('(@ProofKit.Reusable.YP0m.decide_eq), '(@YP0mL.decide_eqL));
   ('(@ProofKit.Reusable.YP0e.sv_ranges), '(@sv_rangesL));
   ('(@ProofKit.Reusable.YP0e.itv_disjoint), '(@itv_disjointL))]).
Lemma decide_eq2L_eq : @decide_eq2L = @ProofKit.Reusable.YP0e.decide_eq2.
Proof. unfold decide_eq2L.
  try rewrite YP0mL.decide_eqL_eq.
  try rewrite sv_rangesL_eq.
  try rewrite itv_disjointL_eq.
  reflexivity. Qed.

Definition decide_ltu2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.decide_ltu2)
  [('(@ProofKit.Reusable.YP0m.decide_ltu), '(@YP0mL.decide_ltuL));
   ('(@ProofKit.Reusable.YP0e.sv_urange), '(@sv_urangeL))]).
Lemma decide_ltu2L_eq : @decide_ltu2L = @ProofKit.Reusable.YP0e.decide_ltu2.
Proof. unfold decide_ltu2L.
  try rewrite YP0mL.decide_ltuL_eq.
  try rewrite sv_urangeL_eq.
  reflexivity. Qed.

Definition decide_lts2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.decide_lts2)
  [('(@ProofKit.Reusable.YP0m.decide_lts), '(@YP0mL.decide_ltsL));
   ('(@ProofKit.Reusable.YP0e.sv_srange), '(@sv_srangeL))]).
Lemma decide_lts2L_eq : @decide_lts2L = @ProofKit.Reusable.YP0e.decide_lts2.
Proof. unfold decide_lts2L.
  try rewrite YP0mL.decide_ltsL_eq.
  try rewrite sv_srangeL_eq.
  reflexivity. Qed.

Definition decide_cond2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.decide_cond2)
  [('(@ProofKit.Reusable.YP0m.cond_assumed), '(@YP0mL.cond_assumedL));
   ('(@ProofKit.Reusable.YP0e.decide_eq2), '(@decide_eq2L));
   ('(@ProofKit.Reusable.YP0e.decide_ltu2), '(@decide_ltu2L));
   ('(@ProofKit.Reusable.YP0e.decide_lts2), '(@decide_lts2L))]).
Lemma decide_cond2L_eq : @decide_cond2L = @ProofKit.Reusable.YP0e.decide_cond2.
Proof. unfold decide_cond2L.
  try rewrite YP0mL.cond_assumedL_eq.
  try rewrite decide_eq2L_eq.
  try rewrite decide_ltu2L_eq.
  try rewrite decide_lts2L_eq.
  reflexivity. Qed.

Definition lin_divisibleL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.lin_divisible)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma lin_divisibleL_eq : @lin_divisibleL = @ProofKit.Reusable.YP0e.lin_divisible.
Proof. unfold lin_divisibleL.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.

Definition srl_linL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.srl_lin)
  [('(@ProofKit.Reusable.YP0e.lin_divisible), '(@lin_divisibleL));
   ('(@ProofKit.Reusable.YP0e.sv_ranges), '(@sv_rangesL))]).
Lemma srl_linL_eq : @srl_linL = @ProofKit.Reusable.YP0e.srl_lin.
Proof. unfold srl_linL.
  try rewrite lin_divisibleL_eq.
  try rewrite sv_rangesL_eq.
  reflexivity. Qed.

Definition lin_eqbL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.lin_eqb)
  []).
Lemma lin_eqbL_eq : @lin_eqbL = @ProofKit.Reusable.YP0e.lin_eqb.
Proof. reflexivity. Qed.

Definition alias_lin_lookupL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.alias_lin_lookup)
  [('(@ProofKit.Reusable.YP0e.lin_eqb), '(@lin_eqbL))]).
Lemma alias_lin_lookupL_eq : @alias_lin_lookupL = @ProofKit.Reusable.YP0e.alias_lin_lookup.
Proof. unfold alias_lin_lookupL.
  try rewrite lin_eqbL_eq.
  reflexivity. Qed.

Definition aliased2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.aliased2)
  [('(@ProofKit.Reusable.YP0m.alias_lookup), '(@YP0mL.alias_lookupL));
   ('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@ProofKit.Reusable.YP0e.alias_lin_lookup), '(@alias_lin_lookupL))]).
Lemma aliased2L_eq : @aliased2L = @ProofKit.Reusable.YP0e.aliased2.
Proof. unfold aliased2L.
  try rewrite YP0mL.alias_lookupL_eq.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite alias_lin_lookupL_eq.
  reflexivity. Qed.

Definition s_alu2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.s_alu2)
  [('(@ProofKit.Reusable.YP0m.s_alu), '(@YP0mL.s_aluL));
   ('(@ProofKit.Reusable.YP0e.decide_ltu2), '(@decide_ltu2L));
   ('(@ProofKit.Reusable.YP0e.decide_lts2), '(@decide_lts2L));
   ('(@ProofKit.Reusable.YP0e.srl_lin), '(@srl_linL));
   ('(@ProofKit.Reusable.YP0e.aliased2), '(@aliased2L))]).
Lemma s_alu2L_eq : @s_alu2L = @ProofKit.Reusable.YP0e.s_alu2.
Proof. unfold s_alu2L.
  try rewrite YP0mL.s_aluL_eq.
  try rewrite decide_ltu2L_eq.
  try rewrite decide_lts2L_eq.
  try rewrite srl_linL_eq.
  try rewrite aliased2L_eq.
  reflexivity. Qed.

Definition ext_is_idL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.ext_is_id)
  [('(@ProofKit.Reusable.YP0e.itv_within), '(@itv_withinL));
   ('(@ProofKit.Reusable.YP0e.sv_urange), '(@sv_urangeL));
   ('(@ProofKit.Reusable.YP0e.sv_srange), '(@sv_srangeL))]).
Lemma ext_is_idL_eq : @ext_is_idL = @ProofKit.Reusable.YP0e.ext_is_id.
Proof. unfold ext_is_idL.
  try rewrite itv_withinL_eq.
  try rewrite sv_urangeL_eq.
  try rewrite sv_srangeL_eq.
  reflexivity. Qed.

Definition s_ext2L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.s_ext2)
  [('(@ProofKit.Reusable.YP0e.ext_is_id), '(@ext_is_idL))]).
Lemma s_ext2L_eq : @s_ext2L = @ProofKit.Reusable.YP0e.s_ext2.
Proof. unfold s_ext2L.
  try rewrite ext_is_idL_eq.
  reflexivity. Qed.

Definition aluw_is_aluL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.aluw_is_alu)
  [('(@ProofKit.Reusable.YP0e.rng_aluw), '(@rng_aluwL));
   ('(@ProofKit.Reusable.YP0e.sv_ranges), '(@sv_rangesL))]).
Lemma aluw_is_aluL_eq : @aluw_is_aluL = @ProofKit.Reusable.YP0e.aluw_is_alu.
Proof. unfold aluw_is_aluL.
  try rewrite rng_aluwL_eq.
  try rewrite sv_rangesL_eq.
  reflexivity. Qed.

Definition s_aluw3_genL := ltac2:(sibling '(@ProofKit.Reusable.YP0e.s_aluw3_gen)
  [('(@ProofKit.Reusable.YP0e.aluw_is_alu), '(@aluw_is_aluL));
   ('(@ProofKit.Reusable.YP0e.s_alu2), '(@s_alu2L))]).
Lemma s_aluw3_genL_eq : @s_aluw3_genL = @ProofKit.Reusable.YP0e.s_aluw3_gen.
Proof. unfold s_aluw3_genL.
  try rewrite aluw_is_aluL_eq.
  try rewrite s_alu2L_eq.
  reflexivity. Qed.

Definition s_aluw3L := ltac2:(sibling '(@ProofKit.Reusable.YP0e.s_aluw3)
  [('(@ProofKit.Reusable.YP0e.s_alu2), '(@s_alu2L));
   ('(@ProofKit.Reusable.YP0e.s_aluw3_gen), '(@s_aluw3_genL))]).
Lemma s_aluw3L_eq : @s_aluw3L = @ProofKit.Reusable.YP0e.s_aluw3.
Proof. unfold s_aluw3L.
  try rewrite s_alu2L_eq.
  try rewrite s_aluw3_genL_eq.
  reflexivity. Qed.
