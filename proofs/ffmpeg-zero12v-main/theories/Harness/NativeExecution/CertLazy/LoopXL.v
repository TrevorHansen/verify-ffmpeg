(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.LoopX. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.LoopX.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0eL YP0mL.

Definition meas_decL := ltac2:(sibling '(@Exp.LoopX.meas_dec)
  [('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L));
   ('(@ProofKit.Reusable.YP0m.sv_range), '(@YP0mL.sv_rangeL))]).
Lemma meas_decL_eq : @meas_decL = @Exp.LoopX.meas_dec.
Proof. unfold meas_decL.
  try rewrite YP0eL.decide_cond2L_eq.
  try rewrite YP0mL.sv_rangeL_eq.
  reflexivity. Qed.
