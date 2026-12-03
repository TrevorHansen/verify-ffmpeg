(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Additive short-circuit bodies for NativeWorld.Exp.ZERO12VRulesBase. *)
From Ltac2 Require Import Ltac2.
From NativeWorld.Exp.CertLazy Require Import LazyBody.
Require NativeWorld.Exp.ZERO12VRulesBase.
Set Default Proof Mode "Classic".
From NativeWorld.Exp.CertLazy Require YP09L.

Definition havocL := ltac2:(sibling '(@NativeWorld.Exp.ZERO12VRulesBase.havoc)
  [('(@ProofKit.Reusable.YP09.cut_chunks), '(@YP09L.cut_chunksL))]).
Lemma havocL_eq : @havocL = @NativeWorld.Exp.ZERO12VRulesBase.havoc.
Proof. unfold havocL.
  try rewrite YP09L.cut_chunksL_eq.
  reflexivity. Qed.

Definition is_valL := ltac2:(sibling '(@NativeWorld.Exp.ZERO12VRulesBase.is_val)
  []).
Lemma is_valL_eq : @is_valL = @NativeWorld.Exp.ZERO12VRulesBase.is_val.
Proof. reflexivity. Qed.

Definition val_atL := ltac2:(sibling '(@NativeWorld.Exp.ZERO12VRulesBase.val_at)
  [('(@NativeWorld.Exp.ZERO12VRulesBase.is_val), '(@is_valL))]).
Lemma val_atL_eq : @val_atL = @NativeWorld.Exp.ZERO12VRulesBase.val_at.
Proof. unfold val_atL.
  try rewrite is_valL_eq.
  reflexivity. Qed.

Definition storesL := ltac2:(sibling '(@NativeWorld.Exp.ZERO12VRulesBase.stores)
  [('(@ProofKit.Reusable.YP09.sstore), '(@YP09L.sstoreL))]).
Lemma storesL_eq : @storesL = @NativeWorld.Exp.ZERO12VRulesBase.stores.
Proof. unfold storesL.
  try rewrite YP09L.sstoreL_eq.
  reflexivity. Qed.

Definition rsu_hdr_okL := ltac2:(sibling '(@NativeWorld.Exp.ZERO12VRulesBase.rsu_hdr_ok)
  [('(@NativeWorld.Exp.ZERO12VRulesBase.val_at), '(@val_atL))]).
Lemma rsu_hdr_okL_eq : @rsu_hdr_okL = @NativeWorld.Exp.ZERO12VRulesBase.rsu_hdr_ok.
Proof. unfold rsu_hdr_okL.
  try rewrite val_atL_eq.
  reflexivity. Qed.
