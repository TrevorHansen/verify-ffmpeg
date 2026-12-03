(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvPEnt. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvPEnt.
Set Default Proof Mode "Classic".

Definition p_imemL := ltac2:(sibling '(@NativeWorld.Exp.DrvPEnt.p_imem)
  []).
Lemma p_imemL_eq : @p_imemL = @NativeWorld.Exp.DrvPEnt.p_imem.
Proof. reflexivity. Qed.

Definition p_entryGL := ltac2:(sibling '(@NativeWorld.Exp.DrvPEnt.p_entryG)
  [('(@NativeWorld.Exp.DrvPEnt.p_imem), '(@p_imemL))]).
Lemma p_entryGL_eq : @p_entryGL = @NativeWorld.Exp.DrvPEnt.p_entryG.
Proof. unfold p_entryGL.
  try rewrite p_imemL_eq.
  reflexivity. Qed.
