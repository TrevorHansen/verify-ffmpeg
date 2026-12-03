(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.LeafDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.LeafDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP0mL.

Definition leaf3L := ltac2:(sibling '(@NativeWorld.Exp.LeafDefs.leaf3)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL))]).
Lemma leaf3L_eq : @leaf3L = @NativeWorld.Exp.LeafDefs.leaf3.
Proof. unfold leaf3L.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite LazyBody.forallbL_eq.
  reflexivity. Qed.

Definition glob_chkL := ltac2:(sibling '(@NativeWorld.Exp.LeafDefs.glob_chk)
  []).
Lemma glob_chkL_eq : @glob_chkL = @NativeWorld.Exp.LeafDefs.glob_chk.
Proof. reflexivity. Qed.

Definition leaf3gL := ltac2:(sibling '(@NativeWorld.Exp.LeafDefs.leaf3g)
  [('(@NativeWorld.Exp.LeafDefs.leaf3), '(@leaf3L));
   ('(@NativeWorld.Exp.LeafDefs.glob_chk), '(@glob_chkL))]).
Lemma leaf3gL_eq : @leaf3gL = @NativeWorld.Exp.LeafDefs.leaf3g.
Proof. unfold leaf3gL.
  try rewrite leaf3L_eq.
  try rewrite glob_chkL_eq.
  reflexivity. Qed.
