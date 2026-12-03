(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** Joining ff_get_buffer contracts in the [FfgbSpec5.S_ff_get_buffer_nr] form:
      [nr_stk]   a larger stack bound (the post's frame clause [hframe_nl] keeps writability above the ceiling);
      [nr_or]    two contracts with the same stack and success post give the contract whose precondition is the
                 disjunction of theirs. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From Stdlib Require Import ZArith List Lia.
From ProofKit.Reusable Require Import YP09 YM05 YO0i YO0f YM06 YM02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d YO0o YL07 YL01.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang Conseq.
From NativeWorld.ZERO12V.Codec.Lang Require CallKit.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzzNl.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec5.
Open Scope Z_scope.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.

Lemma nr_stk : forall stk stk' P G pc, 0 <= stk <= stk' ->
  s_holds API (S_ff_get_buffer_nr stk P G) pc -> s_holds API (S_ff_get_buffer_nr stk' P G) pc.
Proof.
intros stk stk' P G pc Hs H. pose proof YM05.alloc_ceiling_val as ACV.
apply (s_holds_conseq API ERRNO_LOW _ _ pc H).
- intros [[[c f] w] ht]. reflexivity.
- cbn [sc_stk S_ff_get_buffer_nr S_ff_get_buffer_gnl]. lia.
- intros h [[[c f] w] ht] x Hx. exact Hx.
- intros h a Hp. exact Hp.
- intros h a h' r _ Hr. exact Hr.
- intros h a h' x _ [].
- intros h [[[c f] w] ht] h' r x _ Hr HMRh (m & HMRh') Hx Hn Hw.
  cbn [sc_ret S_ff_get_buffer_nr S_ff_get_buffer_gnl] in Hr. destruct Hr as (Hfr & _).
  destruct Hfr as (_ & _ & _ & _ & C5 & _).
  assert (No : ~ owned B (h_L h) (h_A h) x)
    by (intros Ho; pose proof (mr_owned_low B (aa_MR API) (aa_laws API) _ _ _ _ x HMRh Ho); lia).
  assert (No' : ~ owned B (h_L h') (h_A h') x)
    by (intros Ho; pose proof (mr_owned_low B (aa_MR API) (aa_laws API) _ _ _ _ x HMRh' Ho); lia).
  exact (proj1 (proj2 (C5 x (or_introl Hx) No No' (fun q => q) Hn)) Hw).
Qed.

Lemma nr_or : forall stk P1 P2 G pc,
  s_holds API (S_ff_get_buffer_nr stk P1 G) pc -> s_holds API (S_ff_get_buffer_nr stk P2 G) pc ->
  s_holds API (S_ff_get_buffer_nr stk (fun h cf => P1 h cf \/ P2 h cf) G) pc.
Proof.
intros stk P1 P2 G pc H1 H2 s [[[c f] w] ht] (Habi & Hfp & Hpre).
cbn [sc_pre S_ff_get_buffer_nr S_ff_get_buffer_gnl] in Hpre. destruct Hpre as ([Hp|Hp] & R).
- exact (H1 s (c, f, w, ht) (conj Habi (conj Hfp (conj Hp R)))).
- exact (H2 s (c, f, w, ht) (conj Habi (conj Hfp (conj Hp R)))).
Qed.
End c.
End NativeWorldImage.
Print Assumptions nr_stk.
Print Assumptions nr_or.
