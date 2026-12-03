(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* FfgbFcP: conversions proved; IMPLEMENTATION PREMISE OKFC IS UNPROVED.
   BOTH corrected joins ffgbPe_joined_fc and ffgbPe_joined_fc2 are CONDITIONAL on OKFC.
   ALL consequences ffgbP_ok7_fl_of_fc, ffgbP_ok_fl_fc,
   ffgbPe_joined7_fl_of_fc and ffgbPe_joined7_fl_of_fc2 are also CONDITIONAL on OKFC.
   No unconditional failure-complete implementation or decoder proof is supplied.
   Build scope: format 7 CLJR Dune only for this module; no format 75/0 build claimed.
   No accepted runtime receipt exists for changed statements; decoder reliance,
   dependent function proofs, walks and kernel verdicts are blocked until exact
   accepted stage-6 receipts exist. See ../REVISION3.md for scope and all premises.
   Three-plane ffgb3 template; substitutions ZERO12V_fuzzer and ZERO12V only. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From Stdlib Require Import ZArith NArith List Lia Bool Sorting.Permutation.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YM06 YM02 YP09 YO0i YO0f YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d YO0o YL07 YL01.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang ImgRo LibBase Conseq.
From NativeWorld.ZERO12V.Codec.Lang Require CallKit.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec.
From NativeWorld.Exp Require Import FfgbRo FfgbSites.
From Exp Require Import LibEntry.
From NativeWorld.ZERO12V.Codec.Log Require Import AvLog.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbArith Gb2Spec Gb2SpecN FfgbSpec FgbE FgbEinval FgbSok3 GbFuzzNl GbFuzz GbHarness GbFuzz2 GbFuzz3 FgbRes FfgbSpec5 FfgbSpec6 FgbOkLem FgbProps FgbFail5 FgbJoinLoc.
Require NativeWorld.ZERO12V.Codec.Lang.MChain NativeWorld.ZERO12V.Codec.Alloc.Rs NativeWorld.ZERO12V.Codec.Alloc.Bz2.
Require NativeWorld.ZERO12V.Codec.Alloc.AllocFacts NativeWorld.ZERO12V.Codec.Alloc.Ba2.
Require NativeWorld.Exp.AvPreAll NativeWorld.Exp.AlPre NativeWorld.Exp.RsRun.
From NativeWorld.ZERO12V.Codec.BigS Require FgbProps2GS.
From NativeWorld.Exp.Canon Require Import Fg2SpecP.
From NativeWorld.Exp.Ffgb3 Require Import Fg2CbSpecP Fg2OkP_1 Fg2OkP_4.
From NativeWorld.Exp.Ffgb3 Require Import FgbOkPreP FgbSokP_6 FgbJoinLocP.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FgbUnrefN FgbEnomem FgbEnomem2 FgbEnomemWst.
From NativeWorld.Exp.Ffgb3 Require Import AlNP FgbRefuseP FgbEnomem2P FgbFail5P FfgbJoinP.
From NativeWorld.Exp.Canon Require GbFmt.
From NativeWorld.Exp.Canon Require Params.
From NativeWorld.Exp.Canon Require Import Fg2SpecP.
From NativeWorld.Exp.Ffgb3 Require Import Fg2CbSpecP.
From NativeWorld.Exp.Canon Require Import FfgbP.
From NativeWorld.Exp.Ffgb3 Require Import FfgbGenP.
From NativeWorld.Exp.Ffgb3 Require Import FfgbOkJoinP.
From NativeWorld.Exp.Canon Require Import FfgbEP.
From NativeWorld.Exp.Ffgb3 Require Import FfgbStrP FfgbJoinPe FfgbJoin7P.
From NativeWorld.Exp.Ffgb3 Require FgbEinvalFlP FgbEnomemFlP FgbWeakP.
From NativeWorld.Exp.Ffgb3 Require Import FfgbJoinFlP.
Import ListNotations.
Open Scope Z_scope.
Module MC := NativeWorld.ZERO12V.Codec.Lang.MChain.

(** Revision 3, link 3 (statement fixes F1 / F2 of evidence/rule16-20261127-aura2).
    F1: the success-class precondition loses its allocator-room clause (res_ok and the four room conjuncts);
        the room becomes a predicate [gb_roomP] that the POST uses: under room the call succeeds.
    F2: a refusal no longer claims that the allocator state is unchanged ([fail_same]); it claims that the
        multiset of live blocks is unchanged ([refusedP]); every byte outside allocator-owned memory and outside
        the footprint is unchanged by the contract's frame clause (hframe_nl), and the frame is back at its
        defaults (GBfail_fuzz2).  [fail_same] is kept where the code really keeps it: under room, and outside
        the success class (the EINVAL and budget refusals happen before any allocator call).
    Old names keep their old types.  The success-class failure-complete theorem is a SECTION HYPOTHESIS here
    ([OKFC]); its machine proof is NOT in this module (see runs/sets-rev3/CHANGES.md, link 3). *)
(* copied from CLJR's Codec/GetBuffer/FgbG2d.v (le8_recon, fld8_inj; renamed), which the R210 root lacks *)
Lemma le8_recon_fc : forall v, v mod 2 ^ 64 =
  le_byte v 8 0 + 2 ^ 8 * le_byte v 8 1 + 2 ^ 16 * le_byte v 8 2 + 2 ^ 24 * le_byte v 8 3 +
  2 ^ 32 * le_byte v 8 4 + 2 ^ 40 * le_byte v 8 5 + 2 ^ 48 * le_byte v 8 6 + 2 ^ 56 * le_byte v 8 7.
Proof.
intros v. unfold le_byte. change (8 * Z.of_nat 8) with 64.
change (8 * Z.of_nat 0) with 0. change (8 * Z.of_nat 1) with 8. change (8 * Z.of_nat 2) with 16. change (8 * Z.of_nat 3) with 24.
change (8 * Z.of_nat 4) with 32. change (8 * Z.of_nat 5) with 40. change (8 * Z.of_nat 6) with 48. change (8 * Z.of_nat 7) with 56.
set (x := v mod 2 ^ 64). assert (Hx : 0 <= x < 2 ^ 64) by (apply Z.mod_pos_bound; lia). clearbody x.
rewrite !Z.shiftr_div_pow2 by lia. rewrite Z.pow_0_r, Z.div_1_r.
Z.div_mod_to_equations. lia.
Qed.
Section f8.
Context `{native_image_ctx : NativeRunImage}.
Lemma fld8_inj_fc : forall m a v1 v2, fld8 m a v1 -> fld8 m a v2 -> v1 mod 2 ^ 64 = v2 mod 2 ^ 64.
Proof.
intros m a v1 v2 H1 H2.
assert (K : forall k, (k < 8)%nat -> le_byte v1 8 k = le_byte v2 8 k).
{ intros k Hk. pose proof (H1 k Hk) as P0. rewrite (H2 k Hk) in P0.
  assert (P : Z_to_bv 8 (le_byte v2 8 k) = Z_to_bv 8 (le_byte v1 8 k)) by congruence.
  apply (f_equal bv_unsigned) in P. rewrite !Z_to_bv_unsigned in P. unfold bv_wrap, bv_modulus in P.
  change (2 ^ Z.of_N 8) with 256 in P.
  assert (R : forall v, 0 <= le_byte v 8 k < 256) by (intros v; unfold le_byte; apply Z.mod_pos_bound; lia).
  rewrite !Z.mod_small in P by apply R. symmetry. exact P. }
rewrite (le8_recon_fc v1), (le8_recon_fc v2).
rewrite (K 0%nat), (K 1%nat), (K 2%nat), (K 3%nat), (K 4%nat), (K 5%nat), (K 6%nat), (K 7%nat) by lia. reflexivity.
Qed.
End f8.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation ALP := (AL_PREP Params.PIXDESC Params.AL_JT) (only parsing).

Section d. Context {rc : RunCeil}.
(* [FfgbP.fgb2_clsP] without its room part (res_ok and the three room3 conjuncts) *)
Definition fgb2_clsP3 (h : hstate) (c w ht alloc maxa : Z) : Prop :=
  h4 h (c + 24) Params.CODEC /\ h8 h ALLOC_PIXELS_G alloc /\ h8 h MAX_ALLOC_PIXELS_G maxa /\ 0 <= alloc < 2 ^ 64 /\ 0 <= maxa < 2 ^ 64 /\
  (alloc + GbFmt.pixelsf Params.pf w ht) mod 2 ^ 64 <= maxa /\ w * ht <= 2 ^ 24 /\ img_same h Params.AL_JT 4 /\
  NativeWorld.ZERO12V.Codec.Alloc.Ba2.consts (h_mem h) CA_av_buffer_default_free /\
  (exists p n, In (p, n) (user_blocks (h_A h)) /\ ptr_addr (h_L h) p <= c + 12 /\ c + 880 <= ptr_addr (h_L h) p + n).
(* the room part of [FfgbP.GBpre_okP], separated: res_ok, the three room3 conjuncts and the refstruct room *)
Definition gb_room3 (h : hstate) (w ht : Z) (b0 : rbound) : Prop :=
  res_ok (h_A h) b0 /\ NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2.room3 b0 (sz0_P w ht) /\
  NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2.room3 (NativeWorld.ZERO12V.Codec.Alloc.AllocFacts.rb3 b0 (sz0_P w ht)) (sz12_P w ht) /\
  NativeWorld.ZERO12V.Codec.GetBuffer.Gb2Chainr2.room3
    (NativeWorld.ZERO12V.Codec.Alloc.AllocFacts.rb3 (NativeWorld.ZERO12V.Codec.Alloc.AllocFacts.rb3 b0 (sz0_P w ht)) (sz12_P w ht)) (sz12_P w ht) /\
  room (rb_fgb2_P b0 w ht) 72.
Definition gb_roomP (h : hstate) (cf : Z * Z) : Prop :=
  let '(c, f) := cf in exists w ht b0, h4 h (c + 112) w /\ h4 h (c + 116) ht /\ gb_room3 h w ht b0.
(* F1: [FfgbP.GBpre_okP] without the room clause *)
Definition GBpre_okP3 (h : hstate) (cf : Z * Z) : Prop :=
  let '(c, f) := cf in exists w ht maxp avci lpp pt fl alloc maxa,
    sok_preP h c f w ht maxp avci lpp pt fl /\ fgb2_clsP3 h c w ht alloc maxa /\
    word_mem zsegs (h_mem h) NativeWorld.Exp.AvPreAll.MAXA NativeWorld.Exp.AvPreAll.MAXV /\
    (forall i, 0 <= i < 4 -> mbyte zsegs (h_mem h) (NativeWorld.Exp.AlPre.REPL + i) = Some (Z_to_bv 8 0)) /\
    word_mem zsegs (h_mem h) NativeWorld.Exp.RsRun.RSGOT CA_av_free.
(* [FfgbEP.GBpre_jP] over [GBpre_okP3] *)
Definition GBpre_jP3 (CSpre LOGpre FUpre : hstate -> Z -> Prop) (GBstk : Z) (h : hstate) (cf : Z * Z) : Prop :=
  GBpre_ev3 CSpre LOGpre FUpre GBstk h cf \/ GBpre_em3P LOGpre ALP h cf \/ GBpre_okP3 h cf.

(* F2: the refusal outcome.  The live-block multiset is unchanged (a refusal after a partial allocation frees
   what it allocated; the allocator's bookkeeping may differ). *)
Definition refusedP (h h' : hstate) : Prop := Permutation (user_blocks (h_A h')) (user_blocks (h_A h)).
(* the success-class refusal: refused, and refused only without room (= success guaranteed under room) *)
Definition GBfail_okfcP (h : hstate) (cf : Z * Z) (h' : hstate) (r : Z) : Prop :=
  GBfail_fuzz2 h cf h' r /\ refusedP h h' /\ ~ gb_roomP h cf.
(* the joined refusal: refused; heap and allocator unchanged under room or outside the success class *)
Definition GBfail_jfcP (h : hstate) (cf : Z * Z) (h' : hstate) (r : Z) : Prop :=
  GBfail_fuzz2 h cf h' r /\ refusedP h h' /\ ((gb_roomP h cf \/ ~ GBpre_okP3 h cf) -> fail_same cf h h').
(* the success post: what holds without room, and the old post under room (the allocation chain MC.mchain is a
   granted-path relation, so it is stated only under room) *)
Definition GBok_nrP (sar_ok : Z -> Z -> Z -> Prop) (h : hstate) (cf : Z * Z) (h' : hstate) (x : gbx) : Prop :=
  GBok_e2P sar_ok h cf h' x /\ ROP h' /\ planes_off_img x /\ lines_pos x /\ gb_geoP h cf h' x.
Definition GBok_fcP (sar_ok : Z -> Z -> Z -> Prop) (h : hstate) (cf : Z * Z) (h' : hstate) (x : gbx) : Prop :=
  GBok_nrP sar_ok h cf h' x /\ (gb_roomP h cf -> GBok_e7P sar_ok MC.mchain h cf h' x).

(* ---------- conversions ---------- *)
Lemma sok_wh : forall h c f w ht maxp avci lpp pt fl, sok_preP h c f w ht maxp avci lpp pt fl ->
  h4 h (c + 112) w /\ h4 h (c + 116) ht.
Proof.
intros h c f w ht maxp avci lpp pt fl H. unfold sok_preP in H.
destruct H as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & A1 & A2 & _). split; assumption.
Qed.
(* the old success-class precondition is the new one plus room *)
Lemma GBpre_okP_split : forall h cf, GBpre_okP h cf -> GBpre_okP3 h cf /\ gb_roomP h cf.
Proof.
intros h [c f] (w & ht & maxp & avci & lpp & pt & fl & alloc & maxa & b0 & Hs & Hc & Hr & W1 & W2 & W3).
destruct Hc as (C1 & C2 & C3 & C4 & C5 & C6 & C7 & C8 & R1 & R2 & R3 & R4 & C9 & C10).
split.
- exists w, ht, maxp, avci, lpp, pt, fl, alloc, maxa. split; [exact Hs|]. split; [|split; [exact W1|split; [exact W2|exact W3]]].
  exact (conj C1 (conj C2 (conj C3 (conj C4 (conj C5 (conj C6 (conj C7 (conj C8 (conj C9 C10))))))))).
- destruct (sok_wh _ _ _ _ _ _ _ _ _ _ Hs) as (A1 & A2). exists w, ht, b0. split; [exact A1|]. split; [exact A2|].
  exact (conj R1 (conj R2 (conj R3 (conj R4 Hr)))).
Qed.
Lemma GBpre_okP_to3 : forall h cf, GBpre_okP h cf -> GBpre_okP3 h cf.
Proof. intros h cf H. exact (proj1 (GBpre_okP_split h cf H)). Qed.
Lemma GBpre_jP_to3 : forall CSpre LOGpre FUpre GBstk h cf, GBpre_jP CSpre LOGpre FUpre GBstk h cf -> GBpre_jP3 CSpre LOGpre FUpre GBstk h cf.
Proof. intros CSpre LOGpre FUpre GBstk h cf [H|[H|H]]; [left; exact H|right; left; exact H|right; right; exact (GBpre_okP_to3 _ _ H)]. Qed.
(* the old refusal post implies the new one (no allocator event: the live-block list is the same list) *)
Lemma fail_same_refused : forall cf h h', fail_same cf h h' -> refusedP h h'.
Proof. intros cf h h' ((_ & EA & _) & _). unfold refusedP. rewrite EA. apply Permutation_refl. Qed.
Lemma GBfail_fuzz3_jfc : forall h cf h' r, GBfail_fuzz3 h cf h' r -> GBfail_jfcP h cf h' r.
Proof.
intros h cf h' r (H2 & Hs). split; [exact H2|]. split; [exact (fail_same_refused _ _ _ Hs)|]. intros _. exact Hs.
Qed.
(* under room the new joined refusal post is the old one *)
Lemma GBfail_jfc_room : forall h cf h' r, gb_roomP h cf -> GBfail_jfcP h cf h' r -> GBfail_fuzz3 h cf h' r.
Proof. intros h cf h' r Hr (H2 & _ & Hs). split; [exact H2|]. exact (Hs (or_introl Hr)). Qed.
(* the success-class refusal implies the joined one (the success class without room) *)
Lemma GBfail_okfc_jfc : forall h cf h' r, GBpre_okP3 h cf -> GBfail_okfcP h cf h' r -> GBfail_jfcP h cf h' r.
Proof.
intros h cf h' r Hp (H2 & Hu & Hn). split; [exact H2|]. split; [exact Hu|].
intros [Hr|Hq]; [exact (False_ind _ (Hn Hr))|exact (False_ind _ (Hq Hp))].
Qed.
(* the old success post gives the new one *)
Lemma GBok_e7_nr : forall sar_ok Achain h cf h' x, GBok_e7P sar_ok Achain h cf h' x -> GBok_nrP sar_ok h cf h' x.
Proof.
intros sar_ok Achain h cf h' x (((E2 & Hro & _) & Hpo & _ & Hlp) & Hg).
split; [exact E2|]. split; [exact Hro|]. split; [exact Hpo|]. split; [exact Hlp|]. exact Hg.
Qed.
Lemma GBok_fc_room : forall sar_ok h cf h' x, gb_roomP h cf -> GBok_fcP sar_ok h cf h' x -> GBok_e7P sar_ok MC.mchain h cf h' x.
Proof. intros sar_ok h cf h' x Hr (_ & H). exact (H Hr). Qed.
Lemma GBok_e7_fc : forall sar_ok h cf h' x, GBok_e7P sar_ok MC.mchain h cf h' x -> GBok_fcP sar_ok h cf h' x.
Proof. intros sar_ok h cf h' x H. split; [exact (GBok_e7_nr _ _ _ _ _ _ H)|]. intros _. exact H. Qed.
End d.

(* ---------- class disjointness: the EINVAL and budget classes exclude the success class ---------- *)
Section x. Context {rc : RunCeil}.
Lemma h8_inj_fc : forall h a v1 v2, h8 h a v1 -> h8 h a v2 -> 0 <= v1 < 2 ^ 64 -> 0 <= v2 < 2 ^ 64 -> v1 = v2.
Proof.
intros h a v1 v2 H1 H2 R1 R2. pose proof (fld8_inj_fc _ _ _ _ H1 H2) as E. rewrite !Z.mod_small in E by (clear - R1 R2; lia). exact E.
Qed.
Lemma sok_rng : forall h c f w ht maxp avci lpp pt fl, sok_preP h c f w ht maxp avci lpp pt fl ->
  h4 h (c + 112) w /\ h4 h (c + 116) ht /\ h8 h (c + 792) maxp /\ 1 <= w < 2 ^ 31 /\ 1 <= ht /\ 0 <= maxp <= 2 ^ 24 /\
  size2_ok (ffalign8 w) ht maxp.
Proof.
intros h c f w ht maxp avci lpp pt fl H. unfold sok_preP in H.
destruct H as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & A1 & A2 &
  _ & _ & _ & _ & _ & _ & _ & A3 & A4 & A5 & A6 & A7 & _).
repeat (split; [assumption|]). exact A7.
Qed.
Lemma ok3_facts : forall h c f, GBpre_okP3 h (c, f) -> exists w ht maxp alloc maxa,
  h4 h (c + 112) w /\ h4 h (c + 116) ht /\ 1 <= w < 2 ^ 31 /\ 1 <= ht <= 2 ^ 24 /\
  h8 h (c + 792) maxp /\ 0 <= maxp <= 2 ^ 24 /\ size2_ok (ffalign8 w) ht maxp /\
  h8 h ALLOC_PIXELS_G alloc /\ h8 h MAX_ALLOC_PIXELS_G maxa /\ 0 <= alloc < 2 ^ 64 /\ 0 <= maxa < 2 ^ 64 /\
  (alloc + GbFmt.pixelsf Params.pf w ht) mod 2 ^ 64 <= maxa.
Proof.
intros h c f (w & ht & maxp & avci & lpp & pt & fl & alloc & maxa & Hs & Hc & _).
destruct (sok_rng _ _ _ _ _ _ _ _ _ _ Hs) as (A1 & A2 & A3 & A4 & A5 & A6 & A7).
destruct Hc as (_ & C2 & C3 & C4 & C5 & C6 & C7 & _).
assert (Hh : ht <= 2 ^ 24) by (clear - A4 A5 C7; nia).
exists w, ht, maxp, alloc, maxa. repeat (split; [assumption|]). split; [split; assumption|].
repeat (split; [assumption|]). exact C6.
Qed.
Lemma em_not_ok3 : forall LOGpre h cf, GBpre_em3P LOGpre ALP h cf -> ~ GBpre_okP3 h cf.
Proof.
intros LOGpre h [c f] (_ & _ & Hall) Hok.
destruct (ok3_facts _ _ _ Hok) as (w & ht & maxp & alloc & maxa & W & H & Rw & Rh & _ & _ & _ & A & M & RA & RM & LE).
specialize (Hall w ht ltac:(clear - Rw; lia) ltac:(clear - Rh; lia) W H). unfold em_preP in Hall.
destruct Hall as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ &
  (cid & a' & m' & _ & _ & _ & A' & M' & RA' & RM' & LT) & _).
pose proof (h8_inj_fc _ _ _ _ A A' RA RA') as E1. pose proof (h8_inj_fc _ _ _ _ M M' RM RM') as E2.
subst a' m'. clear - LE LT. lia.
Qed.
Lemma ev_not_ok3 : forall CSpre LOGpre FUpre GBstk h cf, GBpre_ev3 CSpre LOGpre FUpre GBstk h cf -> ~ GBpre_okP3 h cf.
Proof.
intros CSpre LOGpre FUpre GBstk h [c f] (_ & _ & _ & Hall) Hok.
destruct (ok3_facts _ _ _ Hok) as (w & ht & maxp & alloc & maxa & W & H & Rw & Rh & P & RP & S & _).
destruct (Hall w ht ltac:(clear - Rw; lia) ltac:(clear - Rh; lia) W H) as (Hse & _).
cbn [sc_pre S_ffgb_einval] in Hse.
destruct Hse as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & (maxp' & P' & RP' & NS) & _).
assert (E : maxp = maxp') by (apply (h8_inj_fc h (c + 792)); [exact P|exact P'|clear - RP; lia|clear - RP'; lia]).
subst maxp'. exact (NS S).
Qed.
End x.

(* ---------- consequence lemmas for S_ff_get_buffer_flP (any refusal / success relation) ---------- *)
Section w. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Variables (rowY rowC : Z -> Z).
Lemma flP_pre : forall fl stk P P' F G pc,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P GBfp_e2 GBX_e F G) pc -> (forall h cf, P' h cf -> P h cf) ->
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P' GBfp_e2 GBX_e F G) pc.
Proof.
intros fl stk P P' F G pc H HP s [[[c f] w] ht] (Habi & Hfp & Hpre).
cbn [sc_pre S_ff_get_buffer_flP] in Hpre. destruct Hpre as (Hp & R).
exact (H s (c, f, w, ht) (conj Habi (conj Hfp (conj (HP _ _ Hp) R)))).
Qed.
Lemma flP_post : forall fl stk P F F' G G' pc,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P GBfp_e2 GBX_e F G) pc ->
  (forall h cf h' r, P h cf -> F h cf h' r -> F' h cf h' r) ->
  (forall h cf h' x, P h cf -> G h cf h' x -> G' h cf h' x) ->
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P GBfp_e2 GBX_e F' G') pc.
Proof.
intros fl stk P F F' G G' pc H HF HG. unfold S_ff_get_buffer_flP in *.
eapply (FgbWeakP.s_holds_post_mr API); [exact H|].
intros h a h' r m Hpre HR _. destruct a as [[[c f] w] ht]. cbn beta iota in Hpre, HR |- *.
destruct Hpre as (Hp & _).
destruct HR as (Hf & Hk & [(Hn & Hl)|(Hr & y & Y1 & Y2 & Y3)]).
- split; [exact Hf|]. split; [exact Hk|]. left. split; [exact Hn|]. exact (HF _ _ _ _ Hp Hl).
- split; [exact Hf|]. split; [exact Hk|]. right. split; [exact Hr|]. exists y. split; [exact Y1|]. split; [exact Y2|].
  exact (HG _ _ _ _ Hp Y3).
Qed.
Lemma flP_or : forall fl stk P1 P2 F G pc,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P1 GBfp_e2 GBX_e F G) pc ->
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk P2 GBfp_e2 GBX_e F G) pc ->
  s_holds API (S_ff_get_buffer_flP fl rowY rowC stk (fun h cf => P1 h cf \/ P2 h cf) GBfp_e2 GBX_e F G) pc.
Proof.
intros fl stk P1 P2 F G pc H1 H2 s [[[c f] w] ht] (Habi & Hfp & Hpre).
cbn [sc_pre S_ff_get_buffer_flP] in Hpre. destruct Hpre as ([Hp|Hp] & R).
- exact (H1 s (c, f, w, ht) (conj Habi (conj Hfp (conj Hp R)))).
- exact (H2 s (c, f, w, ht) (conj Habi (conj Hfp (conj Hp R)))).
Qed.
End w.

(* ---------- the joined provider from the success-class failure-complete contract ---------- *)
Section j. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.
Variables (rowY rowC : Z -> Z).
(* the EINVAL path's callees (FgbFail5) *)
Variables (CSpre LOGpre FUpre : hstate -> Z -> Prop) (CSNstk LOGstk FUstk GBstk CSstk : Z).
Hypothesis CSN : s_holds API (S_check_size2_neg CSNstk CSpre) FFGB_CHECK_SIZE2.
Hypothesis LOG : s_holds API (@S_av_log native_image_ctx LOGstk LOGpre) AV_LOG.
Hypothesis FU : s_holds API (S_frame_unref_nobuf FUstk FUpre) FFGB_FRAME_UNREF.
Hypothesis CS_st : low_stable CSpre 800.
Hypothesis LOG_st : low_stable LOGpre 800.
Hypothesis FU_st : low_stable FUpre 424.
Hypothesis STKE : 0 <= CSNstk /\ 0 <= LOGstk /\ 0 <= FUstk /\ 80 + CSNstk <= GBstk /\ 80 + LOGstk <= GBstk /\ 80 + FUstk <= GBstk.
(* the budget-ENOMEM leg's premises *)
Hypothesis CS : s_holds API (S_check_size2_pos CSstk) FFGB_CHECK_SIZE2.
Hypothesis STK : 16 <= CSstk /\ 80 + CSstk <= GBstk /\ 96 <= GBstk.
Hypothesis FP : s_holds API NativeWorld.ZERO12V.Codec.BigS.FgbProps2GS.S_frame_props_c2g FFGB_FRAME_PROPS.
Hypothesis STKP : 80 + FP_STK <= GBstk.
Variable FUNstk : Z.
Hypothesis FUN : s_holds API (S_frame_unref_nobuf FUNstk fu_pre_n) FFGB_FRAME_UNREF.
Hypothesis LOGW_st : forall c f, (AX_page_end <= c \/ 4096 <= c /\ c + 880 <= AX_page_ro) -> c + 880 <= alloc_ceiling ->
  (AX_page_end <= f \/ 4096 <= f /\ f + 424 <= AX_page_ro) -> (c + 880 <= f \/ f + 424 <= c) ->
  wst (fun h => LOGpre h c) (W1f c f).
Hypothesis STKM : 0 <= FUNstk /\ 80 + (176 + 48) <= GBstk /\ 80 + FUNstk <= GBstk.
Variable sar_ok : Z -> Z -> Z -> Prop.
(* THE OPEN OBLIGATION of this module: ff_get_buffer's success class, failure-complete, no room premise
   (refusal only without room; old success post under room).  Not proved in revision 3 link 3. *)
Hypothesis OKFC : forall fl, s_holds API (S_ff_get_buffer_flP fl rowY rowC GBstk GBpre_okP3 GBfp_e2 GBX_e GBfail_okfcP
  (GBok_fcP sar_ok)) FF_GET_BUFFER.

Local Notation GBpre_jPe := (GBpre_jP CSpre LOGpre FUpre GBstk) (only parsing).
Local Notation GBpre_jPe3 := (GBpre_jP3 CSpre LOGpre FUpre GBstk) (only parsing).

Lemma einval_leg : forall fl G,
  s_holds API (S_ff_get_buffer_nr_flP fl rowY rowC GBstk (GBpre_ev3 CSpre LOGpre FUpre GBstk) G) FF_GET_BUFFER.
Proof.
intros fl G. destruct STKE as (E1 & E2 & E3 & E4 & E5 & E6).
exact (FgbEinvalFlP.ffgb_einval_flP CSpre LOGpre FUpre GBstk rowY rowC G API AX ERRNO_LOW CSNstk LOGstk FUstk
  CSN LOG FU CS_st LOG_st FU_st (conj E1 (conj E2 (conj E3 (conj E4 (conj E5 E6))))) fl).
Qed.
Lemma enomem_leg : forall fl G,
  s_holds API (S_ff_get_buffer_nr_flP fl rowY rowC GBstk (GBpre_em3P LOGpre ALP) G) FF_GET_BUFFER.
Proof.
intros fl G. destruct STKE as (E1 & E2 & E3 & E4 & E5 & E6). destruct STKM as (M1 & M2 & M3).
pose proof (al_P_holds API AX ERRNO_LOW) as AL.
pose proof (fgb2_refuse_holds_P API AX ERRNO_LOW 48 ALP ltac:(clear - M2; lia) AL
  ltac:(intros h c (_ & Hc & _); exact Hc) (alP_local (rc := rc))) as GB2.
eapply (FgbEnomemFlP.ffgb_enomem_flP LOGpre 48 ALP GBstk rowY rowC G API AX ERRNO_LOW CSstk LOGstk FUNstk);
  [exact CS | exact FP | exact GB2 | exact LOG | exact FUN | exact (alP_pre_wst2 (rc := rc)) | exact LOGW_st | ].
clear - STK STKP M1 M2 M3 E1 E2 E3 E4 E5 E6. lia.
Qed.

(* the old success-class statement (any flags; room in the precondition) follows from OKFC *)
Theorem ffgbP_ok7_fl_of_fc : forall fl,
  s_holds API (S_ff_get_buffer_nr_flP fl rowY rowC GBstk GBpre_okP (GBok_e7P sar_ok MC.mchain)) FF_GET_BUFFER.
Proof.
intros fl. unfold S_ff_get_buffer_nr_flP.
apply (flP_post API rowY rowC fl GBstk GBpre_okP GBfail_okfcP GBfail_fuzz3 (GBok_fcP sar_ok) (GBok_e7P sar_ok MC.mchain)).
- exact (flP_pre API rowY rowC fl GBstk _ _ _ _ _ (OKFC fl) GBpre_okP_to3).
- intros h cf h' r Hp (_ & _ & Hn). exact (False_ind _ (Hn (proj2 (GBpre_okP_split h cf Hp)))).
- intros h cf h' x Hp Hx. exact (GBok_fc_room _ _ _ _ _ (proj2 (GBpre_okP_split h cf Hp)) Hx).
Qed.
Theorem ffgbP_einval_fl_fc : forall fl,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC GBstk (GBpre_ev3 CSpre LOGpre FUpre GBstk) GBfp_e2 GBX_e GBfail_jfcP (GBok_fcP sar_ok)) FF_GET_BUFFER.
Proof.
intros fl. pose proof (einval_leg fl (GBok_fcP sar_ok)) as H. unfold S_ff_get_buffer_nr_flP in H.
apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ H).
- intros h cf h' r _ Hl. exact (GBfail_fuzz3_jfc _ _ _ _ Hl).
- intros h cf h' x _ Hx. exact Hx.
Qed.
Theorem ffgbP_enomem_fl_fc : forall fl,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC GBstk (GBpre_em3P LOGpre ALP) GBfp_e2 GBX_e GBfail_jfcP (GBok_fcP sar_ok)) FF_GET_BUFFER.
Proof.
intros fl. pose proof (enomem_leg fl (GBok_fcP sar_ok)) as H. unfold S_ff_get_buffer_nr_flP in H.
apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ H).
- intros h cf h' r _ Hl. exact (GBfail_fuzz3_jfc _ _ _ _ Hl).
- intros h cf h' x _ Hx. exact Hx.
Qed.
Theorem ffgbP_ok_fl_fc : forall fl,
  s_holds API (S_ff_get_buffer_flP fl rowY rowC GBstk GBpre_okP3 GBfp_e2 GBX_e GBfail_jfcP (GBok_fcP sar_ok)) FF_GET_BUFFER.
Proof.
intros fl. apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ (OKFC fl)).
- intros h cf h' r Hp Hl. exact (GBfail_okfc_jfc _ _ _ _ Hp Hl).
- intros h cf h' x _ Hx. exact Hx.
Qed.

(* THE CORRECTED JOINED PROVIDER (conditional on OKFC): no room premise; refusal = live-block multiset unchanged
   (plus the frame clause, frame defaults and the code); heap and allocator unchanged under room or outside the
   success class; success post GBok_fcP (the old post under room); any call flags. *)
Theorem ffgbPe_joined_fc : forall fl,
  s_holds API (@S_ff_get_buffer_flP native_image_ctx rc fl rowY rowC GBstk GBpre_jPe3 GBfp_e2 GBX_e GBfail_jfcP
    (GBok_fcP sar_ok)) FF_GET_BUFFER.
Proof.
intros fl. unfold GBpre_jP3.
apply (flP_or API rowY rowC fl); [apply ffgbP_einval_fl_fc|].
apply (flP_or API rowY rowC fl); [apply ffgbP_enomem_fl_fc|].
apply ffgbP_ok_fl_fc.
Qed.

(* the old joined statement (any flags) re-derived from OKFC and the unchanged EINVAL / budget legs *)
Theorem ffgbPe_joined7_fl_of_fc : forall fl,
  s_holds API (@S_ff_get_buffer_flP native_image_ctx rc fl rowY rowC GBstk GBpre_jPe GBfp_e2 GBX_e GBfail_fuzz3
    (GBok_e7P sar_ok MC.mchain)) FF_GET_BUFFER.
Proof.
intros fl.
apply (nrP_or_fl API rowY rowC fl); [apply einval_leg|].
apply (nrP_or_fl API rowY rowC fl); [apply enomem_leg|].
exact (ffgbP_ok7_fl_of_fc fl).
Qed.

(* ---------- the stronger joined form: the room guarantee and the class of a success, at the joined level ---------- *)
Definition GBok_jfcP (h : hstate) (cf : Z * Z) (h' : hstate) (x : gbx) : Prop := GBok_fcP sar_ok h cf h' x /\ GBpre_okP3 h cf.
Definition GBfail_jfc2P (h : hstate) (cf : Z * Z) (h' : hstate) (r : Z) : Prop :=
  GBfail_jfcP h cf h' r /\ (GBpre_okP3 h cf -> ~ gb_roomP h cf).
(* THE CORRECTED JOINED PROVIDER, strong form (conditional on OKFC): as ffgbPe_joined_fc, and in addition a refusal
   in the success class happens only without room, and a success happens only in the success class *)
Theorem ffgbPe_joined_fc2 : forall fl,
  s_holds API (@S_ff_get_buffer_flP native_image_ctx rc fl rowY rowC GBstk GBpre_jPe3 GBfp_e2 GBX_e GBfail_jfc2P GBok_jfcP) FF_GET_BUFFER.
Proof.
intros fl. unfold GBpre_jP3.
apply (flP_or API rowY rowC fl).
{ pose proof (einval_leg fl GBok_jfcP) as H. unfold S_ff_get_buffer_nr_flP in H.
  apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ H).
  - intros h cf h' r Hp Hl. split; [exact (GBfail_fuzz3_jfc _ _ _ _ Hl)|]. intros Hq. exact (False_ind _ (ev_not_ok3 _ _ _ _ _ _ Hp Hq)).
  - intros h cf h' x _ Hx. exact Hx. }
apply (flP_or API rowY rowC fl).
{ pose proof (enomem_leg fl GBok_jfcP) as H. unfold S_ff_get_buffer_nr_flP in H.
  apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ H).
  - intros h cf h' r Hp Hl. split; [exact (GBfail_fuzz3_jfc _ _ _ _ Hl)|]. intros Hq. exact (False_ind _ (em_not_ok3 _ _ _ Hp Hq)).
  - intros h cf h' x _ Hx. exact Hx. }
apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ (OKFC fl)).
- intros h cf h' r Hp Hl. split; [exact (GBfail_okfc_jfc _ _ _ _ Hp Hl)|]. intros _. exact (proj2 (proj2 Hl)).
- intros h cf h' x Hp Hx. exact (conj Hx Hp).
Qed.
(* the old joined statement (any flags) follows from the strong new joined statement ALONE *)
Theorem ffgbPe_joined7_fl_of_fc2 : forall fl,
  s_holds API (@S_ff_get_buffer_flP native_image_ctx rc fl rowY rowC GBstk GBpre_jPe GBfp_e2 GBX_e GBfail_fuzz3
    (GBok_e7P sar_ok MC.mchain)) FF_GET_BUFFER.
Proof.
intros fl.
pose proof (flP_pre API rowY rowC fl GBstk _ GBpre_jPe _ _ _ (ffgbPe_joined_fc2 fl) (GBpre_jP_to3 CSpre LOGpre FUpre GBstk)) as H.
apply (flP_post API rowY rowC fl GBstk _ _ _ _ _ _ H).
- intros h cf h' r Hp ((H2 & _ & Hs) & Hn). split; [exact H2|]. apply Hs.
  destruct Hp as [Hp|[Hp|Hp]].
  + right. exact (ev_not_ok3 _ _ _ _ _ _ Hp).
  + right. exact (em_not_ok3 _ _ _ Hp).
  + left. exact (proj2 (GBpre_okP_split _ _ Hp)).
- intros h cf h' x Hp (Hx & Hq). destruct Hp as [Hp|[Hp|Hp]].
  + exact (False_ind _ (ev_not_ok3 _ _ _ _ _ _ Hp Hq)).
  + exact (False_ind _ (em_not_ok3 _ _ _ Hp Hq)).
  + exact (GBok_fc_room _ _ _ _ _ (proj2 (GBpre_okP_split _ _ Hp)) Hx).
Qed.
(* the new joined statement under room gives the old refusal and success posts *)
Lemma joined_fc_room_post : forall h cf h' r x,
  gb_roomP h cf -> (GBfail_jfcP h cf h' r -> GBfail_fuzz3 h cf h' r) /\ (GBok_fcP sar_ok h cf h' x -> GBok_e7P sar_ok MC.mchain h cf h' x).
Proof. intros h cf h' r x Hr. split; [exact (GBfail_jfc_room _ _ _ _ Hr)|exact (GBok_fc_room _ _ _ _ _ Hr)]. Qed.
End j.
End NativeWorldImage.
