(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.ZERO12V.Codec.Link.PatFacts. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.ZERO12V.Codec.Link.PatFacts.
Set Default Proof Mode "Classic".

Definition in_cellL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.in_cell)
  []).
Lemma in_cellL_eq : @in_cellL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.in_cell.
Proof. reflexivity. Qed.

Definition pcell_wfL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pcell_wf)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.in_cell), '(@in_cellL))]).
Lemma pcell_wfL_eq : @pcell_wfL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.pcell_wf.
Proof. unfold pcell_wfL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite in_cellL_eq.
  reflexivity. Qed.

Definition rhasL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.rhas)
  []).
Lemma rhasL_eq : @rhasL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.rhas.
Proof. reflexivity. Qed.

Definition cell_outL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.cell_out)
  []).
Lemma cell_outL_eq : @cell_outL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.cell_out.
Proof. reflexivity. Qed.

Definition rputL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.rput)
  [('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.cell_out), '(@cell_outL))]).
Lemma rputL_eq : @rputL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.rput.
Proof. unfold rputL.
  try rewrite cell_outL_eq.
  reflexivity. Qed.

Definition pwriteL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pwrite)
  [('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.rhas), '(@rhasL));
   ('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.rput), '(@rputL))]).
Lemma pwriteL_eq : @pwriteL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.pwrite.
Proof. unfold pwriteL.
  try rewrite rhasL_eq.
  try rewrite rputL_eq.
  reflexivity. Qed.

Definition pforgetsL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pforgets)
  [('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pwrite), '(@pwriteL))]).
Lemma pforgetsL_eq : @pforgetsL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.pforgets.
Proof. unfold pforgetsL.
  try rewrite pwriteL_eq.
  reflexivity. Qed.

Definition paddsL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.padds)
  [('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pwrite), '(@pwriteL))]).
Lemma paddsL_eq : @paddsL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.padds.
Proof. unfold paddsL.
  try rewrite pwriteL_eq.
  reflexivity. Qed.

Definition patsL := ltac2:(sibling '(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pats)
  [('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.pforgets), '(@pforgetsL));
   ('(@NativeWorld.ZERO12V.Codec.Link.PatFacts.padds), '(@paddsL))]).
Lemma patsL_eq : @patsL = @NativeWorld.ZERO12V.Codec.Link.PatFacts.pats.
Proof. unfold patsL.
  try rewrite pforgetsL_eq.
  try rewrite paddsL_eq.
  reflexivity. Qed.
