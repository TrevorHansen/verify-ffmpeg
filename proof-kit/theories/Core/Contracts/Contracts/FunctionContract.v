(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Function specifications may have several profiles for the same code. *)
Set Implicit Arguments.

Record function_contract (S : Type) := {
  contract_pre : S -> Prop;
  contract_post : S -> S -> Prop
}.
Arguments contract_pre {S} _ _.
Arguments contract_post {S} _ _ _.

(* [provider] covers [requested] when every requested call is admissible
   and the provider's guarantee suffices at that call. This definition alone
   says nothing about execution, termination, safety, traces or allocation. *)
Definition contract_covers {S} (provider requested : function_contract S) : Prop :=
  (forall s, contract_pre requested s -> contract_pre provider s) /\
  (forall s t, contract_pre requested s ->
     contract_post provider s t -> contract_post requested s t).

Lemma contract_covers_refl {S} (C : function_contract S) : contract_covers C C.
Proof. split; auto. Qed.

Lemma contract_covers_trans {S} (A B C : function_contract S) :
  contract_covers A B -> contract_covers B C -> contract_covers A C.
Proof.
  intros [HABpre HABpost] [HBCpre HBCpost]. split.
  - intros s H. apply HABpre, HBCpre, H.
  - intros s t H HC. apply HBCpost; [exact H|].
    apply HABpost; [apply HBCpre; exact H|exact HC].
Qed.

(* A complete call theorem can be supplied as [call_rule]. For example its
   postcondition argument may occur under realizes/fcW, together with progress,
   safety and a trace bound. We require its consequence rule explicitly;
   this module does not replace that semantic theorem with partial correctness. *)
Section Transfer.
Context {S : Type}.
Variable call_rule : (S -> Prop) -> (S -> S -> Prop) -> Prop.
Hypothesis call_rule_consequence : forall P Q P' Q',
  (forall s, P' s -> P s) ->
  (forall s t, P' s -> Q s t -> Q' s t) ->
  call_rule P Q -> call_rule P' Q'.

Theorem contract_transfer (provider requested : function_contract S) :
  contract_covers provider requested ->
  call_rule (contract_pre provider) (contract_post provider) ->
  call_rule (contract_pre requested) (contract_post requested).
Proof.
  intros [HP HQ] HR. eapply call_rule_consequence; eauto.
Qed.
End Transfer.
