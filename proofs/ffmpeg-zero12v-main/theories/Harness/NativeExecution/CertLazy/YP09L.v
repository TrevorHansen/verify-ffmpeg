(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for ProofKit.Reusable.YP09. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require ProofKit.Reusable.YP09.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require LpsPropExecL YP0eL YP0mL.

Definition chunk_insideL := ltac2:(sibling '(@ProofKit.Reusable.YP09.chunk_inside)
  []).
Lemma chunk_insideL_eq : @chunk_insideL = @ProofKit.Reusable.YP09.chunk_inside.
Proof. reflexivity. Qed.

Definition img_byteL := ltac2:(sibling '(@ProofKit.Reusable.YP09.img_byte)
  [('(@LinuxProcessSemantics.Common.PropExec.seg_rom), '(@LpsPropExecL.seg_romL))]).
Lemma img_byteL_eq : @img_byteL = @ProofKit.Reusable.YP09.img_byte.
Proof. unfold img_byteL.
  try rewrite LpsPropExecL.seg_romL_eq.
  reflexivity. Qed.

Definition find_regionL := ltac2:(sibling '(@ProofKit.Reusable.YP09.find_region)
  []).
Lemma find_regionL_eq : @find_regionL = @ProofKit.Reusable.YP09.find_region.
Proof. reflexivity. Qed.

Definition region_wfL := ltac2:(sibling '(@ProofKit.Reusable.YP09.region_wf)
  [('(@Stdlib.Lists.List.forallb), '(@LazyBody.forallbL));
   ('(@ProofKit.Reusable.YP09.chunk_inside), '(@chunk_insideL))]).
Lemma region_wfL_eq : @region_wfL = @ProofKit.Reusable.YP09.region_wf.
Proof. unfold region_wfL.
  try rewrite LazyBody.forallbL_eq.
  try rewrite chunk_insideL_eq.
  reflexivity. Qed.

Definition regions_wfL := ltac2:(sibling '(@ProofKit.Reusable.YP09.regions_wf)
  [('(@ProofKit.Reusable.YP09.region_wf), '(@region_wfL))]).
Lemma regions_wfL_eq : @regions_wfL = @ProofKit.Reusable.YP09.regions_wf.
Proof. unfold regions_wfL.
  try rewrite region_wfL_eq.
  reflexivity. Qed.

Definition find_chunkL := ltac2:(sibling '(@ProofKit.Reusable.YP09.find_chunk)
  []).
Lemma find_chunkL_eq : @find_chunkL = @ProofKit.Reusable.YP09.find_chunk.
Proof. reflexivity. Qed.

Definition loadresL := ltac2:(sibling '(@ProofKit.Reusable.YP09.loadres)
  [('(@ProofKit.Reusable.YP0e.s_ext2), '(@YP0eL.s_ext2L))]).
Lemma loadresL_eq : @loadresL = @ProofKit.Reusable.YP09.loadres.
Proof. unfold loadresL.
  try rewrite YP0eL.s_ext2L_eq.
  reflexivity. Qed.

Definition img_bytesL := ltac2:(sibling '(@ProofKit.Reusable.YP09.img_bytes)
  [('(@ProofKit.Reusable.YP09.img_byte), '(@img_byteL))]).
Lemma img_bytesL_eq : @img_bytesL = @ProofKit.Reusable.YP09.img_bytes.
Proof. unfold img_bytesL.
  try rewrite img_byteL_eq.
  reflexivity. Qed.

Definition sloadL := ltac2:(sibling '(@ProofKit.Reusable.YP09.sload)
  [('(@ProofKit.Reusable.YP09.find_region), '(@find_regionL));
   ('(@ProofKit.Reusable.YP09.find_chunk), '(@find_chunkL));
   ('(@ProofKit.Reusable.YP09.loadres), '(@loadresL));
   ('(@ProofKit.Reusable.YP0m.s_alu), '(@YP0mL.s_aluL));
   ('(@ProofKit.Reusable.YP09.img_bytes), '(@img_bytesL))]).
Lemma sloadL_eq : @sloadL = @ProofKit.Reusable.YP09.sload.
Proof. unfold sloadL.
  try rewrite find_regionL_eq.
  try rewrite find_chunkL_eq.
  try rewrite loadresL_eq.
  try rewrite YP0mL.s_aluL_eq.
  try rewrite img_bytesL_eq.
  reflexivity. Qed.

Definition cut_chunksL := ltac2:(sibling '(@ProofKit.Reusable.YP09.cut_chunks)
  []).
Lemma cut_chunksL_eq : @cut_chunksL = @ProofKit.Reusable.YP09.cut_chunks.
Proof. reflexivity. Qed.

Definition store_regionL := ltac2:(sibling '(@ProofKit.Reusable.YP09.store_region)
  [('(@ProofKit.Reusable.YP09.cut_chunks), '(@cut_chunksL))]).
Lemma store_regionL_eq : @store_regionL = @ProofKit.Reusable.YP09.store_region.
Proof. unfold store_regionL.
  try rewrite cut_chunksL_eq.
  reflexivity. Qed.

Definition sstoreL := ltac2:(sibling '(@ProofKit.Reusable.YP09.sstore)
  [('(@ProofKit.Reusable.YP09.store_region), '(@store_regionL))]).
Lemma sstoreL_eq : @sstoreL = @ProofKit.Reusable.YP09.sstore.
Proof. unfold sstoreL.
  try rewrite store_regionL_eq.
  reflexivity. Qed.
