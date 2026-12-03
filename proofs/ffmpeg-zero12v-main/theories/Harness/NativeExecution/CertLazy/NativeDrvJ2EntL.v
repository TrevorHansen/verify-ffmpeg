(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.DrvJ2Ent. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.DrvJ2Ent.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDrvPEntL.

Definition p_entryJL := ltac2:(sibling '(@NativeWorld.Exp.DrvJ2Ent.p_entryJ)
  [('(@NativeWorld.Exp.DrvPEnt.p_imem), '(@NativeDrvPEntL.p_imemL))]).
Lemma p_entryJL_eq : @p_entryJL = @NativeWorld.Exp.DrvJ2Ent.p_entryJ.
Proof. unfold p_entryJL.
  try rewrite NativeDrvPEntL.p_imemL_eq.
  reflexivity. Qed.
