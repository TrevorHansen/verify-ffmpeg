(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for LinuxProcessSemantics.Common.PropExec. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require LinuxProcessSemantics.Common.PropExec.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require LpsRiscvSemanticsL.

Definition seg_romL := ltac2:(sibling '(@LinuxProcessSemantics.Common.PropExec.seg_rom)
  [('(@LinuxProcessSemantics.LinuxProcessSem.RiscvSemantics.memory_read), '(@LpsRiscvSemanticsL.memory_readL))]).
Lemma seg_romL_eq : @seg_romL = @LinuxProcessSemantics.Common.PropExec.seg_rom.
Proof. unfold seg_romL.
  try rewrite LpsRiscvSemanticsL.memory_readL_eq.
  reflexivity. Qed.
