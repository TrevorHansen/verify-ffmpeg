(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Layer C.  The single function-contract judgment of the ZERO12V proof.

   What the top theorem needs of a called function (see Composition/ZERO12VTop.v and VNULL's VExactFinal):
     - execution: every run from the call state stays within the caller's continuation set, i.e. the LPS
       [realizes] relation over the run image's segments.  [realizes] is a halting-and-traces judgment, so a
       contract in this form gives progress, termination and permitted traces together;
     - allocator/ownership bookkeeping: the post-condition relates the ghost allocator layout and abstract state at
       entry and return, so the caller can account for live blocks (exact no-leak needs the live (address, size)
       multiset to be preserved, or the callee's delta to be stated exactly);
     - no separate budget-safety half: Statements.plain_halts quantifies only over runs that are never refused memory
       for exceeding the 16 GiB budget, and VNULL's finished proof needed no safe_upto.  Address-space exhaustion is
       not covered by that premise; it is carried by the allocator invariant/bound of the harness contract (IP, Bd).

   Form: ProofKit's [function_contract] record (pre/post over a call state) judged by ProofKit's continuation
   contract [SkCut.fc] instantiated with [realizes].  This is the shape of VNULL's harness contract
   (lib_contract_xr: pre, continuation K over states satisfying post, conclusion realizes), so a callee contract
   composes with it through SkCut.call_piece.  A contract counts as done only when [holds] is proved for it. *)
From Stdlib Require Import ZArith.
From NativeWorld.ZERO12V.Model Require Import ModelBinding.
From ProofKit.Contracts Require Import FunctionContract.
From ProofKit.Composition Require Import SkCut.

(** A call state: the machine configuration and the ghost allocator state (layout and abstract state). *)
Record call_state := CallState { cs_cfg : config; cs_layout : layout; cs_alloc : astate }.

Section Judgment.
Variable segs : list Segment.

Definition rz (s : call_state) (T : TSet) : Prop := realizes segs (cs_cfg s) T.

(** The judgment: from every call state satisfying the precondition, any continuation that is realized from every
    state the postcondition allows is realized from the call state. *)
Definition holds (C : function_contract call_state) : Prop :=
  fc call_state TSet rz (contract_pre C) (contract_post C).

(** A proved provider serves every request it covers (ProofKit's contract_covers). *)
Lemma holds_covers : forall P R : function_contract call_state,
  contract_covers P R -> holds P -> holds R.
Proof.
intros P R [Hpre Hpost] HP T s HR HK.
apply (HP T s (Hpre s HR)). intros s' Hs'. apply HK. exact (Hpost s s' HR Hs').
Qed.
End Judgment.
