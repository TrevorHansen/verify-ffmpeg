(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.EngBr. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.EngBr.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require LpsDecodeCL YP0eL YP0mL.

Definition lit_otherL := ltac2:(sibling '(@Exp.EngBr.lit_other)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma lit_otherL_eq : @lit_otherL = @Exp.EngBr.lit_other.
Proof. unfold lit_otherL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition refineL := ltac2:(sibling '(@Exp.EngBr.refine)
  [('(@Exp.EngBr.lit_other), '(@lit_otherL))]).
Lemma refineL_eq : @refineL = @Exp.EngBr.refine.
Proof. unfold refineL.
  try rewrite lit_otherL_eq.
  reflexivity. Qed.

Definition umaskL := ltac2:(sibling '(@Exp.EngBr.umask)
  [('(@ProofKit.Reusable.YP0e.sv_urange), '(@YP0eL.sv_urangeL))]).
Lemma umaskL_eq : @umaskL = @Exp.EngBr.umask.
Proof. unfold umaskL.
  try rewrite YP0eL.sv_urangeL_eq.
  reflexivity. Qed.

Definition kbL := ltac2:(sibling '(@Exp.EngBr.kb)
  [('(@Exp.EngBr.umask), '(@umaskL))]).
Lemma kbL_eq : @kbL = @Exp.EngBr.kb.
Proof. unfold kbL.
  try rewrite umaskL_eq.
  reflexivity. Qed.

Definition kb_itv_uL := ltac2:(sibling '(@Exp.EngBr.kb_itv_u)
  [('(@Exp.EngBr.kb), '(@kbL))]).
Lemma kb_itv_uL_eq : @kb_itv_uL = @Exp.EngBr.kb_itv_u.
Proof. unfold kb_itv_uL.
  try rewrite kbL_eq.
  reflexivity. Qed.

Definition kb_itv_sL := ltac2:(sibling '(@Exp.EngBr.kb_itv_s)
  [('(@Exp.EngBr.kb), '(@kbL))]).
Lemma kb_itv_sL_eq : @kb_itv_sL = @Exp.EngBr.kb_itv_s.
Proof. unfold kb_itv_sL.
  try rewrite kbL_eq.
  reflexivity. Qed.

Definition rngYL := ltac2:(sibling '(@Exp.EngBr.rngY)
  [('(@Exp.EngBr.refine), '(@refineL));
   ('(@ProofKit.Reusable.YP0e.sv_urange), '(@YP0eL.sv_urangeL));
   ('(@Exp.EngBr.kb_itv_u), '(@kb_itv_uL));
   ('(@ProofKit.Reusable.YP0e.sv_srange), '(@YP0eL.sv_srangeL));
   ('(@Exp.EngBr.kb_itv_s), '(@kb_itv_sL))]).
Lemma rngYL_eq : @rngYL = @Exp.EngBr.rngY.
Proof. unfold rngYL.
  try rewrite refineL_eq.
  try rewrite YP0eL.sv_urangeL_eq.
  try rewrite kb_itv_uL_eq.
  try rewrite YP0eL.sv_srangeL_eq.
  try rewrite kb_itv_sL_eq.
  reflexivity. Qed.

Definition decideYL := ltac2:(sibling '(@Exp.EngBr.decideY)
  [('(@Exp.EngBr.rngY), '(@rngYL));
   ('(@ProofKit.Reusable.YP0e.itv_disjoint), '(@YP0eL.itv_disjointL))]).
Lemma decideYL_eq : @decideYL = @Exp.EngBr.decideY.
Proof. unfold decideYL.
  try rewrite rngYL_eq.
  try rewrite YP0eL.itv_disjointL_eq.
  reflexivity. Qed.

Definition decide_addL := ltac2:(sibling '(@Exp.EngBr.decide_add)
  [('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L));
   ('(@Exp.EngBr.decideY), '(@decideYL))]).
Lemma decide_addL_eq : @decide_addL = @Exp.EngBr.decide_add.
Proof. unfold decide_addL.
  try rewrite YP0eL.decide_cond2L_eq.
  try rewrite decideYL_eq.
  reflexivity. Qed.

Definition br_preL := ltac2:(sibling '(@Exp.EngBr.br_pre)
  [('(@LinuxProcessSemantics.Riscv.DecodeC.decode_any), '(@LpsDecodeCL.decode_anyL));
   ('(@Exp.EngBr.decide_add), '(@decide_addL))]).
Lemma br_preL_eq : @br_preL = @Exp.EngBr.br_pre.
Proof. unfold br_preL.
  try rewrite LpsDecodeCL.decode_anyL_eq.
  try rewrite decide_addL_eq.
  reflexivity. Qed.
