(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.Drv6S2. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.Drv6S2.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP06L YP0mL.

Definition memcpy0_checkL := ltac2:(sibling '(@NativeWorld.Exp.Drv6S2.memcpy0_check)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_lt), '(@YP06L.ss_atoms_ltL))]).
Lemma memcpy0_checkL_eq : @memcpy0_checkL = @NativeWorld.Exp.Drv6S2.memcpy0_check.
Proof. unfold memcpy0_checkL.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite YP06L.ss_atoms_ltL_eq.
  reflexivity. Qed.
