(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.CallK. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.CallK.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition call_pre_check_kL := ltac2:(sibling '(@NativeWorld.Exp.CallK.call_pre_check_k)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@Stdlib.Lists.List.existsb), '(@LazyBody.existsbL))]).
Lemma call_pre_check_kL_eq : @call_pre_check_kL = @NativeWorld.Exp.CallK.call_pre_check_k.
Proof. unfold call_pre_check_kL.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite LazyBody.existsbL_eq.
  reflexivity. Qed.
