(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.AlgnA. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.AlgnA.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0eL.

Definition and_w_ruleL := ltac2:(sibling '(@Exp.AlgnA.and_w_rule)
  [('(@ProofKit.Reusable.YP0e.s_alu2), '(@YP0eL.s_alu2L))]).
Lemma and_w_ruleL_eq : @and_w_ruleL = @Exp.AlgnA.and_w_rule.
Proof. unfold and_w_ruleL.
  try rewrite YP0eL.s_alu2L_eq.
  reflexivity. Qed.

Definition a_opL := ltac2:(sibling '(@Exp.AlgnA.a_op)
  [('(@Exp.AlgnA.and_w_rule), '(@and_w_ruleL))]).
Lemma a_opL_eq : @a_opL = @Exp.AlgnA.a_op.
Proof. unfold a_opL.
  try rewrite and_w_ruleL_eq.
  reflexivity. Qed.
