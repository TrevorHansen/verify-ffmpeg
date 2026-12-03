(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require NativeZ12WalkDefsL.

Definition v_entryL := ltac2:(sibling '(@NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_entry)
  [('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.entry_onA), '(@NativeZ12WalkDefsL.entry_onAL));
   ('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.sideA), '(@NativeZ12WalkDefsL.sideAL))]).
Lemma v_entryL_eq : @v_entryL = @NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_entry.
Proof. unfold v_entryL.
  try rewrite NativeZ12WalkDefsL.entry_onAL_eq.
  try rewrite NativeZ12WalkDefsL.sideAL_eq.
  reflexivity. Qed.

Definition v_heldL := ltac2:(sibling '(@NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_held)
  [('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.z12_walk_on), '(@NativeZ12WalkDefsL.z12_walk_onL));
   ('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.sideA), '(@NativeZ12WalkDefsL.sideAL))]).
Lemma v_heldL_eq : @v_heldL = @NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_held.
Proof. unfold v_heldL.
  try rewrite NativeZ12WalkDefsL.z12_walk_onL_eq.
  try rewrite NativeZ12WalkDefsL.sideAL_eq.
  reflexivity. Qed.

Definition v_short_entryL := ltac2:(sibling '(@NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_short_entry)
  [('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.z12_short_on), '(@NativeZ12WalkDefsL.z12_short_onL));
   ('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.sideA), '(@NativeZ12WalkDefsL.sideAL))]).
Lemma v_short_entryL_eq : @v_short_entryL = @NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_short_entry.
Proof. unfold v_short_entryL.
  try rewrite NativeZ12WalkDefsL.z12_short_onL_eq.
  try rewrite NativeZ12WalkDefsL.sideAL_eq.
  reflexivity. Qed.

Definition v_short_bodyL := ltac2:(sibling '(@NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_short_body)
  [('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.z12_short_on), '(@NativeZ12WalkDefsL.z12_short_onL));
   ('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.sideA), '(@NativeZ12WalkDefsL.sideAL))]).
Lemma v_short_bodyL_eq : @v_short_bodyL = @NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_short_body.
Proof. unfold v_short_bodyL.
  try rewrite NativeZ12WalkDefsL.z12_short_onL_eq.
  try rewrite NativeZ12WalkDefsL.sideAL_eq.
  reflexivity. Qed.

Definition v_emptyL := ltac2:(sibling '(@NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_empty)
  [('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.z12_empty_on), '(@NativeZ12WalkDefsL.z12_empty_onL));
   ('(@NativeWorld.ZERO12V.Composition.Z12WalkDefs.z12_zero_side), '(@NativeZ12WalkDefsL.z12_zero_sideL))]).
Lemma v_emptyL_eq : @v_emptyL = @NativeWorld.ZERO12V.Composition.ZERO12VVerdictDefs.v_empty.
Proof. unfold v_emptyL.
  try rewrite NativeZ12WalkDefsL.z12_empty_onL_eq.
  try rewrite NativeZ12WalkDefsL.z12_zero_sideL_eq.
  reflexivity. Qed.
