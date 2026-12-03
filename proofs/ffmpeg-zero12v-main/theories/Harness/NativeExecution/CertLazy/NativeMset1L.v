(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.Mset1. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.Mset1.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require SupportYL0cL YP06L YP0mL.

Definition memset_check0L := ltac2:(sibling '(@NativeWorld.Exp.Mset1.memset_check0)
  [('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL));
   ('(@ProofKit.Reusable.YP06.ss_atoms_lt), '(@YP06L.ss_atoms_ltL));
   ('(@OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YL0c.sep_check), '(@SupportYL0cL.sep_checkL))]).
Lemma memset_check0L_eq : @memset_check0L = @NativeWorld.Exp.Mset1.memset_check0.
Proof. unfold memset_check0L.
  try rewrite YP0mL.sv_eqbL_eq.
  try rewrite YP06L.ss_atoms_ltL_eq.
  try rewrite SupportYL0cL.sep_checkL_eq.
  reflexivity. Qed.
