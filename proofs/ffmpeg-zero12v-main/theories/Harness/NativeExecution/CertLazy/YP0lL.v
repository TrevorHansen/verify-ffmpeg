(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for ProofKit.Reusable.YP0l. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require ProofKit.Reusable.YP0l.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require LpsDecodeCL YP09L YP0eL YP0mL.

Definition aligned_decL := ltac2:(sibling '(@ProofKit.Reusable.YP0l.aligned_dec)
  []).
Lemma aligned_decL_eq : @aligned_decL = @ProofKit.Reusable.YP0l.aligned_dec.
Proof. reflexivity. Qed.

Definition sym_stepL := ltac2:(sibling '(@ProofKit.Reusable.YP0l.sym_step)
  [('(@LinuxProcessSemantics.Riscv.DecodeC.decode_any), '(@LpsDecodeCL.decode_anyL));
   ('(@ProofKit.Reusable.YP0e.decide_cond2), '(@YP0eL.decide_cond2L));
   ('(@ProofKit.Reusable.YP0e.s_alu2), '(@YP0eL.s_alu2L));
   ('(@ProofKit.Reusable.YP09.sload), '(@YP09L.sloadL));
   ('(@ProofKit.Reusable.YP09.sstore), '(@YP09L.sstoreL));
   ('(@ProofKit.Reusable.YP0e.s_aluw3), '(@YP0eL.s_aluw3L));
   ('(@ProofKit.Reusable.YP0l.aligned_dec), '(@aligned_decL));
   ('(@ProofKit.Reusable.YP0m.sv_eqb), '(@YP0mL.sv_eqbL))]).
Lemma sym_stepL_eq : @sym_stepL = @ProofKit.Reusable.YP0l.sym_step.
Proof. unfold sym_stepL.
  try rewrite LpsDecodeCL.decode_anyL_eq.
  try rewrite YP0eL.decide_cond2L_eq.
  try rewrite YP0eL.s_alu2L_eq.
  try rewrite YP09L.sloadL_eq.
  try rewrite YP09L.sstoreL_eq.
  try rewrite YP0eL.s_aluw3L_eq.
  try rewrite aligned_decL_eq.
  try rewrite YP0mL.sv_eqbL_eq.
  reflexivity. Qed.
