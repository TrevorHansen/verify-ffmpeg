(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.LinStep. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.LinStep.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require EngBrL EngYL LinFML LpsDecodeCL YP0eL.

Definition decide_addLL := ltac2:(sibling '(@Exp.LinStep.decide_addL)
  [('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L));
   ('(@Exp.EngBr.decideY), '(@EngBrL.decideYL));
   ('(@Exp.LinFM.decideL), '(@LinFML.decideLL))]).
Lemma decide_addLL_eq : @decide_addLL = @Exp.LinStep.decide_addL.
Proof. unfold decide_addLL.
  try rewrite YP0eL.decide_cond2L_eq.
  try rewrite EngBrL.decideYL_eq.
  try rewrite LinFML.decideLL_eq.
  reflexivity. Qed.

Definition br_preLL := ltac2:(sibling '(@Exp.LinStep.br_preL)
  [('(@LinuxProcessSemantics.Riscv.DecodeC.decode_any), '(@LpsDecodeCL.decode_anyL));
   ('(@Exp.LinStep.decide_addL), '(@decide_addLL))]).
Lemma br_preLL_eq : @br_preLL = @Exp.LinStep.br_preL.
Proof. unfold br_preLL.
  try rewrite LpsDecodeCL.decode_anyL_eq.
  try rewrite decide_addLL_eq.
  reflexivity. Qed.

Definition sym_stepLL := ltac2:(sibling '(@Exp.LinStep.sym_stepL)
  [('(@Exp.EngY.sym_stepY), '(@EngYL.sym_stepYL));
   ('(@Exp.LinStep.br_preL), '(@br_preLL))]).
Lemma sym_stepLL_eq : @sym_stepLL = @Exp.LinStep.sym_stepL.
Proof. unfold sym_stepLL.
  try rewrite EngYL.sym_stepYL_eq.
  try rewrite br_preLL_eq.
  reflexivity. Qed.
