(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.Drv6S1. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.Drv6S1.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP06L.

Definition gs_atoms_ltL := ltac2:(sibling '(@NativeWorld.Exp.Drv6S1.gs_atoms_lt)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@ProofKit.Reusable.YP06.sv_atoms_lt), '(@YP06L.sv_atoms_ltL))]).
Lemma gs_atoms_ltL_eq : @gs_atoms_ltL = @NativeWorld.Exp.Drv6S1.gs_atoms_lt.
Proof. unfold gs_atoms_ltL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite YP06L.sv_atoms_ltL_eq.
  reflexivity. Qed.
