(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for Exp.EngChunk. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require Exp.EngChunk.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require ChunkNormL YP09L YP0eL YP0mL.

Definition unshiftL := ltac2:(sibling '(@Exp.EngChunk.unshift)
  []).
Lemma unshiftL_eq : @unshiftL = @Exp.EngChunk.unshift.
Proof. reflexivity. Qed.

Definition split_oneL := ltac2:(sibling '(@Exp.EngChunk.split_one)
  [('(@Exp.EngChunk.unshift), '(@unshiftL))]).
Lemma split_oneL_eq : @split_oneL = @Exp.EngChunk.split_one.
Proof. unfold split_oneL.
  try rewrite unshiftL_eq.
  reflexivity. Qed.

Definition sym_splitL := ltac2:(sibling '(@Exp.EngChunk.sym_split)
  [('(@Exp.EngChunk.split_one), '(@split_oneL))]).
Lemma sym_splitL_eq : @sym_splitL = @Exp.EngChunk.sym_split.
Proof. unfold sym_splitL.
  try rewrite split_oneL_eq.
  reflexivity. Qed.

Definition walkL := ltac2:(sibling '(@Exp.EngChunk.walk)
  [('(@ProofKit.Reusable.YP09.find_chunk), '(@YP09L.find_chunkL));
   ('(@Exp.EngChunk.unshift), '(@unshiftL))]).
Lemma walkL_eq : @walkL = @Exp.EngChunk.walk.
Proof. unfold walkL.
  try rewrite YP09L.find_chunkL_eq.
  try rewrite unshiftL_eq.
  reflexivity. Qed.

Definition ptermL := ltac2:(sibling '(@Exp.EngChunk.pterm)
  [('(@ProofKit.Reusable.YP0e.s_alu2), '(@YP0eL.s_alu2L))]).
Lemma ptermL_eq : @ptermL = @Exp.EngChunk.pterm.
Proof. unfold ptermL.
  try rewrite YP0eL.s_alu2L_eq.
  reflexivity. Qed.

Definition buildL := ltac2:(sibling '(@Exp.EngChunk.build)
  [('(@Exp.EngChunk.pterm), '(@ptermL));
   ('(@ProofKit.Reusable.YP0e.s_alu2), '(@YP0eL.s_alu2L))]).
Lemma buildL_eq : @buildL = @Exp.EngChunk.build.
Proof. unfold buildL.
  try rewrite ptermL_eq.
  try rewrite YP0eL.s_alu2L_eq.
  reflexivity. Qed.

Definition joinableL := ltac2:(sibling '(@Exp.EngChunk.joinable)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma joinableL_eq : @joinableL = @Exp.EngChunk.joinable.
Proof. unfold joinableL.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.

Definition coalL := ltac2:(sibling '(@Exp.EngChunk.coal)
  [('(@Exp.EngChunk.joinable), '(@joinableL))]).
Lemma coalL_eq : @coalL = @Exp.EngChunk.coal.
Proof. unfold coalL.
  try rewrite joinableL_eq.
  reflexivity. Qed.

Definition sym_mergeL := ltac2:(sibling '(@Exp.EngChunk.sym_merge)
  [('(@ProofKit.Reusable.YP09.find_chunk), '(@YP09L.find_chunkL));
   ('(@Exp.EngChunk.walk), '(@walkL));
   ('(@Exp.EngChunk.build), '(@buildL));
   ('(@Exp.EngChunk.coal), '(@coalL))]).
Lemma sym_mergeL_eq : @sym_mergeL = @Exp.EngChunk.sym_merge.
Proof. unfold sym_mergeL.
  try rewrite YP09L.find_chunkL_eq.
  try rewrite walkL_eq.
  try rewrite buildL_eq.
  try rewrite coalL_eq.
  reflexivity. Qed.

Definition new_chunksSL := ltac2:(sibling '(@Exp.EngChunk.new_chunksS)
  [('(@Exp.ChunkNorm.hits), '(@ChunkNormL.hitsL));
   ('(@Exp.EngChunk.sym_split), '(@sym_splitL));
   ('(@Exp.EngChunk.sym_merge), '(@sym_mergeL))]).
Lemma new_chunksSL_eq : @new_chunksSL = @Exp.EngChunk.new_chunksS.
Proof. unfold new_chunksSL.
  try rewrite ChunkNormL.hitsL_eq.
  try rewrite sym_splitL_eq.
  try rewrite sym_mergeL_eq.
  reflexivity. Qed.

Definition mem_symL := ltac2:(sibling '(@Exp.EngChunk.mem_sym)
  [('(@Exp.ChunkNorm.add_chunks), '(@ChunkNormL.add_chunksL));
   ('(@Exp.EngChunk.new_chunksS), '(@new_chunksSL))]).
Lemma mem_symL_eq : @mem_symL = @Exp.EngChunk.mem_sym.
Proof. unfold mem_symL.
  try rewrite ChunkNormL.add_chunksL_eq.
  try rewrite new_chunksSL_eq.
  reflexivity. Qed.

Definition sym_ssL := ltac2:(sibling '(@Exp.EngChunk.sym_ss)
  [('(@Exp.EngChunk.mem_sym), '(@mem_symL));
   ('(@Exp.ChunkNorm.acc_of), '(@ChunkNormL.acc_ofL))]).
Lemma sym_ssL_eq : @sym_ssL = @Exp.EngChunk.sym_ss.
Proof. unfold sym_ssL.
  try rewrite mem_symL_eq.
  try rewrite ChunkNormL.acc_ofL_eq.
  reflexivity. Qed.
