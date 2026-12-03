(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** GbArithG2 (agent G, 2026-11-20): [GetBuffer/GbArith]'s section lemmas ([aw_facts], [ah_facts], [ls0_eq], [ls12_eq],
    [gb_ranges], [gb_extents]) under the ranges that ff_get_buffer's size check gives for every width (1 <= w, h < 2^21,
    w h <= 2^24: [FgbSokG.sok_dims]) instead of the section hypotheses w, h <= 16384.  Same names and the same
    conclusions except the upper bounds of [aw_facts] / [ah_facts] (2^21 + 16 / 2^21 + 32 instead of 16384), so the
    success-body copies (FgbSokG ..) use them unchanged; [gb_ranges] takes the product bound as a third hypothesis.
    Over GbArith's definitions; proofs from the QOI root's [GbArithN] lemmas (ported as [BigG.GbArithN]). *)
From Stdlib Require Import ZArith Lia.
From NativeWorld.ZERO12V.Codec.GetBuffer Require GbArith.
From NativeWorld.ZERO12V.Codec.BigG Require GbArithN.
Import GbArith.
Open Scope Z_scope.

Lemma aw_facts : forall w, 1 <= w < 2 ^ 21 -> w <= aw w <= w + 15 /\ aw w mod 16 = 0 /\ aw w <= 2 ^ 21 + 16.
Proof. intros w Hw. change (aw w) with (GbArithN.aw w). destruct (GbArithN.aw_facts_n w ltac:(lia)) as (A1 & A2 & A3). lia. Qed.
Lemma ah_facts : forall h, 1 <= h < 2 ^ 21 -> h <= ah h <= h + 31 /\ ah h <= 2 ^ 21 + 32.
Proof. intros h Hh. change (ah h) with (GbArithN.ah h). destruct (GbArithN.ah_facts_n h ltac:(lia)) as (A1 & A2). lia. Qed.
Lemma ls0_eq : forall w, 1 <= w < 2 ^ 21 -> ls0 w = 2 * aw w.
Proof. intros w Hw. exact (GbArithN.ls0_eq_n w ltac:(lia)). Qed.
Lemma ls12_eq : forall w, 1 <= w < 2 ^ 21 -> ls12 w = aw w.
Proof. intros w Hw. exact (GbArithN.ls12_eq_n w ltac:(lia)). Qed.

Theorem gb_ranges : forall w h, 1 <= w < 2 ^ 21 -> 1 <= h < 2 ^ 21 -> w * h <= 2 ^ 24 ->
  1 <= ls0 w <= 2 ^ 24 /\ 1 <= ls12 w <= 2 ^ 24 /\ ls0 w mod 2 = 0 /\ ls12 w mod 2 = 0 /\
  1 <= sz0 w h <= 2 ^ 31 /\ 1 <= sz12 w h <= 2 ^ 31 /\ 0 <= pixels w h <= 2 ^ 28.
Proof.
intros w h Hw Hh Hwh. destruct (aw_facts w Hw) as (A1 & A2 & A3). destruct (ah_facts h Hh) as (H1 & H2).
unfold sz0, sz12, pixels. rewrite (ls0_eq w Hw), (ls12_eq w Hw).
apply Z.mod_divide in A2 as [q Hq]; [|lia].
assert (P : aw w * ah h <= (w + 15) * (h + 31)) by (apply Z.mul_le_mono_nonneg; lia).
split; [lia|]. split; [lia|]. split; [rewrite Hq; replace (2 * (q * 16)) with ((16 * q) * 2) by ring; apply Z.mod_mul; lia|].
split; [rewrite Hq; replace (q * 16) with ((8 * q) * 2) by ring; apply Z.mod_mul; lia|].
split; [nia|]. split; nia.
Qed.
Theorem gb_extents : forall w h, 1 <= w < 2 ^ 21 -> 1 <= h < 2 ^ 21 -> forall d0 d1 d2,
  d0 + ls0 w * (h - 1) + 2 * w <= d0 + sz0 w h /\
  d1 + ls12 w * (h - 1) + w <= d1 + sz12 w h /\
  d2 + ls12 w * (h - 1) + w <= d2 + sz12 w h.
Proof.
intros w h Hw Hh d0 d1 d2. destruct (aw_facts w Hw) as (A1 & _ & _). destruct (ah_facts h Hh) as (H1 & _).
unfold sz0, sz12. rewrite (ls0_eq w Hw), (ls12_eq w Hw).
assert (aw w * (h - 1) + w <= aw w * ah h) by nia. split; [nia|]. split; nia.
Qed.
