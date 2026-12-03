(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.VnEnt. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.VnEnt.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeDrvPEntL.

Definition v_first0L := ltac2:(sibling '(@NativeWorld.Exp.VnEnt.v_first0)
  [('(@NativeWorld.Exp.DrvPEnt.p_entryG), '(@NativeDrvPEntL.p_entryGL))]).
Lemma v_first0L_eq : @v_first0L = @NativeWorld.Exp.VnEnt.v_first0.
Proof. unfold v_first0L.
  try rewrite NativeDrvPEntL.p_entryGL_eq.
  reflexivity. Qed.

Definition v_later0L := ltac2:(sibling '(@NativeWorld.Exp.VnEnt.v_later0)
  [('(@NativeWorld.Exp.DrvPEnt.p_entryG), '(@NativeDrvPEntL.p_entryGL))]).
Lemma v_later0L_eq : @v_later0L = @NativeWorld.Exp.VnEnt.v_later0.
Proof. unfold v_later0L.
  try rewrite NativeDrvPEntL.p_entryGL_eq.
  reflexivity. Qed.
