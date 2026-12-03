(* Experiment 17: av_frame_unref on the frame the ZERO12V decode leaves: three buffers and private_ref. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.Reusable.YN08.
Require NativeWorld.Lib.Reusable.YL0k.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare SeqExec.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From ProofKit.Reusable Require Import YO0g YO0q.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.Lib.Reusable Require YN0c.
From NativeWorld.Exp Require Import AlProof AlPre AlGlue PostK PmPre PmGlue AlBig4 Mset0.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Impl0.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Refuse.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallSiteK.
From NativeWorld.Exp Require Import AvPreAll AvGlueAll AvmzRun AvmzRun2.
From NativeWorld.ZERO12V.Codec.Alloc Require Import PmBridge AvBridgeAll Avmz AllocFacts.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From ProofKit.Reusable Require Import YK1a YP0m YP0e YP09 YP02 YP0l YP0k YP03.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import Exp7 StepX EngAmo EngBr EngChunk EngY FoldBytes.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Eng.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallKit.
From NativeWorld.Exp Require Import BaRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Ba.
From NativeWorld.Exp Require Import RsRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Rs.
From NativeWorld.Exp Require Import FrRun UnRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FreeChain Fr RsUn.
From NativeWorld.Exp Require Import FpRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp FreeCall FreeCallNl.
From NativeWorld.Exp Require Import FuRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FuKit Fu BufUn FuDflt.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.








Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).

(* from exp17 FuC.v *)
Lemma frame_dflt_ext : forall (m m' : word -> option byte) f, (forall y, f <= y < f + 424 -> eqv m m' y) -> frame_dflt m f -> frame_dflt m' f.
Proof.
intros m m' f He (D1 & D2 & D3 & D4 & D5 & D6 & D7 & D8 & D9 & D10 & D11).
assert (Eb : forall y, f <= y < f + 424 -> mbyte zsegs m' y = mbyte zsegs m y) by (intros y Hy; exact (proj1 (He y Hy))).
assert (Ew : forall a v, f <= a -> a + 8 <= f + 424 -> word_mem zsegs m a v -> word_mem zsegs m' a v).
{ intros a v H1 H2 Hw k Hk. exact (eq_trans (Eb (a + Z.of_nat k) ltac:(lia)) (Hw k Hk)). }
split; [intros y Hy; exact (proj1 (proj2 (He y Hy)) (D1 y Hy))|].
split; [apply Ew; [lia | lia | exact D2]|].
split; [intros k Hk; exact (eq_trans (Eb (f + 116 + Z.of_nat k) ltac:(lia)) (D3 k Hk))|].
split; [intros k Hk; exact (eq_trans (Eb (f + 128 + Z.of_nat k) ltac:(lia)) (D4 k Hk))|].
split; [apply Ew; [lia | lia | exact D5]|]. split; [apply Ew; [lia | lia | exact D6]|]. split; [apply Ew; [lia | lia | exact D7]|].
split; [apply Ew; [lia | lia | exact D8]|]. split; [apply Ew; [lia | lia | exact D9]|]. split; [apply Ew; [lia | lia | exact D10]|].
intros y Hy Q1 Q2 Q3 Q4 Q5 Q6. exact (eq_trans (Eb y Hy) (D11 y Hy Q1 Q2 Q3 Q4 Q5 Q6)).
Qed.
Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* what one release call leaves of the other blocks: a block whose address is not among the freed ones survives at
   the same address, with its bytes, except those in the written cell *)
Definition KEEP (L : layout) (A : astate) (m : word -> option byte) (L2 : layout) (A2 : astate) (m2 : word -> option byte)
    (freed : list Z) (cell : Z -> Prop) : Prop :=
  (forall q k, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) freed -> In (q, k) (user_blocks A2) /\ ptr_addr L2 q = ptr_addr L q) /\
  (forall q k i, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) freed -> 0 <= i < k -> ~ cell (ptr_addr L q + i) ->
     mbyte zsegs m2 (ptr_addr L q + i) = mbyte zsegs m (ptr_addr L q + i)) /\
  (forall q k, In (q, k) (user_blocks A2) -> In (q, k) (user_blocks A)).

Lemma fchain3_inv : forall A x1 x2 x3 A', fchain A [x1; x2; x3] A' ->
  exists A1 A2, fstep A (fst x1) (snd x1) A1 /\ fstep A1 (fst x2) (snd x2) A2 /\ fstep A2 (fst x3) (snd x3) A'.
Proof.
intros A x1 x2 x3 A' H. inversion H as [|? p1 n1 A1 ? ? S1 H1]; subst. inversion H1 as [|? p2 n2 A2 ? ? S2 H2]; subst.
inversion H2 as [|? p3 n3 A3 ? ? S3 H3]; subst. inversion H3; subst. exists A1, A2. cbn [fst snd]. split; [exact S1|]. split; [exact S2 | exact S3].
Qed.

(* the residue of S_buffer_unref1's post *)
Lemma bu_ret_keep : forall L A m md a r bf d n oq b (h' : hstate) v,
  sc_ret (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (a, r, bf, d, n, oq, b) h' v ->
  exists p1 p2 p3, fchain A [(p1, 24); (p2, n); (p3, 48)] (h_A h') /\ ptr_addr L p1 = r /\ ptr_addr L p2 = d /\ ptr_addr L p3 = bf /\
    res_ok (h_A h') (rb_free (rb_free (rb_free b 24) n) 48) /\ h8 h' a 0 /\
    (forall q k, In (q, k) (user_blocks A) -> ptr_addr L q <> r -> ptr_addr L q <> d -> ptr_addr L q <> bf -> In (q, k) (user_blocks (h_A h'))) /\
    (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks A)).
Proof.
intros L A m md a r bf d n oq b h' v Hr. cbv beta iota delta [sc_ret S_buffer_unref1] in Hr. cbn [h_L h_A] in Hr.
destruct Hr as (p1 & p2 & p3 & Hfc & Hp1 & Hp2 & Hp3 & Hsub & _ & HR & _ & Hz).
exists p1, p2, p3. split; [exact Hfc|]. split; [exact Hp1|]. split; [exact Hp2|]. split; [exact Hp3|]. split; [exact HR|]. split; [exact Hz|].
split; [|exact Hsub].
destruct (fchain3_inv _ _ _ _ _ Hfc) as (A1 & A2 & (_ & _ & (l1 & l2 & E1 & E2)) & (_ & _ & (l3 & l4 & E3 & E4)) & (_ & _ & (l5 & l6 & E5 & E6))).
cbn [fst snd] in *.
intros q k Hq N1 N2 N3.
pose proof (split_keep L A A1 l1 l2 p1 24 r q k E1 E2 Hp1 Hq N1) as Hq1.
pose proof (split_keep L A1 A2 l3 l4 p2 n d q k E3 E4 Hp2 Hq1 N2) as Hq2.
exact (split_keep L A2 (h_A h') l5 l6 p3 48 bf q k E5 E6 Hp3 Hq2 N3).
Qed.

(* the preconditions of the two release contracts move along KEEP *)
Lemma bu_pre_keep : forall L A m md L2 A2 m2 md2 freed (cell : Z -> Prop) a r bf d n oq b b2,
  KEEP L A m L2 A2 m2 freed cell ->
  sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (a, r, bf, d, n, oq, b) ->
  ~ In r freed -> ~ In bf freed -> ~ In d freed ->
  (exists pf nf, In (pf, nf) (user_blocks A) /\ ptr_addr L pf <= a /\ a + 8 <= ptr_addr L pf + nf /\ ~ In (ptr_addr L pf) freed) ->
  (forall y, cell y -> ~ (a <= y < a + 8) /\ ~ (r <= y < r + 24) /\ ~ (bf <= y < bf + 48)) ->
  (forall k, 0 <= k < 8 -> writable_at zsegs m2 (a + k)) -> res_ok A2 b2 ->
  sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L2 A2 m2 md2) (a, r, bf, d, n, oq, b2).
Proof.
intros L A m md L2 A2 m2 md2 freed cell a r bf d n oq b b2 (K1 & K2 & K3) Hpre Nr Nb Nd (pf & nf & Hp & F1 & F2 & Nf) Hc Wc HR2.
cbn [sc_pre S_buffer_unref1 h_L h_A h_mem] in Hpre |- *.
destruct Hpre as (Ha & Hoq & Hn & (pr & pb & pd & Ipr & Ipb & Ipd & Apr & Apb & Apd & N1 & N2) & Ca & Cr & C0 & C16 & C24 & C32 & C44 & _ & _ & Dr & Db & Dd & _).
unfold h8, h4, fld8, fld4 in *. cbn [h_mem] in *.
destruct (K1 pr 24 Ipr ltac:(rewrite Apr; exact Nr)) as [Ipr2 Apr2]. destruct (K1 pb 48 Ipb ltac:(rewrite Apb; exact Nb)) as [Ipb2 Apb2].
destruct (K1 pd n Ipd ltac:(rewrite Apd; exact Nd)) as [Ipd2 Apd2]. destruct (K1 pf nf Hp Nf) as [Hp2 Apf2].
assert (KR : forall o, 0 <= o < 24 -> mbyte zsegs m2 (r + o) = mbyte zsegs m (r + o)).
{ intros o Ho. rewrite <- Apr. apply (K2 pr 24 o Ipr ltac:(rewrite Apr; exact Nr) Ho). intros Q. apply (proj1 (proj2 (Hc _ Q))). rewrite Apr. lia. }
assert (KB : forall o, 0 <= o < 48 -> mbyte zsegs m2 (bf + o) = mbyte zsegs m (bf + o)).
{ intros o Ho. rewrite <- Apb. apply (K2 pb 48 o Ipb ltac:(rewrite Apb; exact Nb) Ho). intros Q. apply (proj2 (proj2 (Hc _ Q))). rewrite Apb. lia. }
assert (KC : forall o, 0 <= o < 8 -> mbyte zsegs m2 (a + o) = mbyte zsegs m (a + o)).
{ intros o Ho. replace (a + o) with (ptr_addr L pf + (a + o - ptr_addr L pf)) by lia. apply (K2 pf nf _ Hp Nf); [lia|]. intros Q. apply (proj1 (Hc _ Q)). lia. }
split; [exact Ha|]. split; [exact Hoq|]. split; [exact Hn|].
split; [exists pr, pb, pd; split; [exact Ipr2|]; split; [exact Ipb2|]; split; [exact Ipd2|]; split; [exact (eq_trans Apr2 Apr)|]; split; [exact (eq_trans Apb2 Apb)|]; split; [exact (eq_trans Apd2 Apd)|]; split; [exact N1 | exact N2]|].
split; [intros k Hk; exact (eq_trans (KC (Z.of_nat k) ltac:(lia)) (Ca k Hk))|].
split; [intros k Hk; exact (eq_trans (KR (Z.of_nat k) ltac:(lia)) (Cr k Hk))|].
split; [intros k Hk; exact (eq_trans (KB (Z.of_nat k) ltac:(lia)) (C0 k Hk))|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KB (16 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (C16 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KB (24 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (C24 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KB (32 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (C32 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KB (44 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (C44 k Hk)|].
split; [exact Wc|].
split; [unfold cell_in; cbn [h_L h_A]; right; exists pf, nf; rewrite Apf2; split; [exact Hp2 | split; [exact F1 | exact F2]]|].
split; [exact Dr|]. split; [exact Db|]. split; [exact Dd | exact HR2].
Qed.
Lemma ru_pre_keep : forall L A m md L2 A2 m2 md2 freed (cell : Z -> Prop) a rs opq b b2,
  KEEP L A m L2 A2 m2 freed cell ->
  sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L A m md) (a, rs, opq, b) ->
  ~ In rs freed ->
  (exists pf nf, In (pf, nf) (user_blocks A) /\ ptr_addr L pf <= a /\ a + 8 <= ptr_addr L pf + nf /\ ~ In (ptr_addr L pf) freed) ->
  (forall y, cell y -> ~ (a <= y < a + 8) /\ ~ (rs <= y < rs + 72)) ->
  (forall k, 0 <= k < 8 -> writable_at zsegs m2 (a + k)) -> res_ok A2 b2 ->
  sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L2 A2 m2 md2) (a, rs, opq, b2).
Proof.
intros L A m md L2 A2 m2 md2 freed cell a rs opq b b2 (K1 & K2 & K3) Hpre Nr (pf & nf & Hp & F1 & F2 & Nf) Hc Wc HR2.
cbn [sc_pre S_refstruct_unref1 h_L h_A h_mem] in Hpre |- *.
destruct Hpre as (Ha & Hopq & (p & Hin & Hpa) & Cc & B0 & B8 & B16 & B24 & B64 & _ & _ & D3 & _).
unfold h8, fld8 in *. cbn [h_mem] in *.
destruct (K1 p 72 Hin ltac:(rewrite Hpa; exact Nr)) as [Hin2 Hpa2]. destruct (K1 pf nf Hp Nf) as [Hp2 Apf2].
assert (KR : forall o, 0 <= o < 72 -> mbyte zsegs m2 (rs + o) = mbyte zsegs m (rs + o)).
{ intros o Ho. rewrite <- Hpa. apply (K2 p 72 o Hin ltac:(rewrite Hpa; exact Nr) Ho). intros Q. apply (proj2 (Hc _ Q)). rewrite Hpa. lia. }
assert (KC : forall o, 0 <= o < 8 -> mbyte zsegs m2 (a + o) = mbyte zsegs m (a + o)).
{ intros o Ho. replace (a + o) with (ptr_addr L pf + (a + o - ptr_addr L pf)) by lia. apply (K2 pf nf _ Hp Nf); [lia|]. intros Q. apply (proj1 (Hc _ Q)). lia. }
split; [exact Ha|]. split; [exact Hopq|]. split; [exists p; split; [exact Hin2 | exact (eq_trans Hpa2 Hpa)]|].
split; [intros k Hk; exact (eq_trans (KC (Z.of_nat k) ltac:(lia)) (Cc k Hk))|].
split; [intros k Hk; exact (eq_trans (KR (Z.of_nat k) ltac:(lia)) (B0 k Hk))|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KR (8 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (B8 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KR (16 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (B16 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KR (24 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (B24 k Hk)|].
split; [intros k Hk; rewrite <- Z.add_assoc; refine (eq_trans (KR (64 + Z.of_nat k) ltac:(lia)) _); rewrite Z.add_assoc; exact (B64 k Hk)|].
split; [exact Wc|].
split; [unfold cell_in; cbn [h_L h_A]; right; exists pf, nf; rewrite Apf2; split; [exact Hp2 | split; [exact F1 | exact F2]]|].
split; [exact D3 | exact HR2].
Qed.

Lemma hframe_nl_mono : forall (fp fp' X : Z -> Prop) h h', (forall y, fp y -> fp' y) -> hframe_nl fp X h h' -> hframe_nl fp' X h h'.
Proof.
intros fp fp' X h h' Hs (H1 & H2 & H3 & H4 & H5 & H6).
split; [exact H1|]. split; [exact H2|]. split; [exact H3|]. split; [exact H4|].
split; [intros a Ha N1 N2 Nx Nf; exact (H5 a Ha N1 N2 Nx (fun Q => Nf (Hs a Q))) | intros p n i Hp Hp' Hi Nf; exact (H6 p n i Hp Hp' Hi (fun Q => Nf (Hs _ Q)))].
Qed.
Lemma bu_blocks : forall L A m md a r bf d n oq b, sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (a, r, bf, d, n, oq, b) ->
  forall xb sz, In (xb, sz) [(r, 24); (d, n); (bf, 48)] -> exists p, In (p, sz) (user_blocks A) /\ ptr_addr L p = xb.
Proof.
intros L A m md a r bf d n oq b Hpre xb sz Hin. cbn [sc_pre S_buffer_unref1 h_L h_A] in Hpre.
destruct Hpre as (_ & _ & _ & (pr & pb & pd & Ipr & Ipb & Ipd & Apr & Apb & Apd & _) & _).
cbn [In] in Hin. destruct Hin as [E|[E|[E|[]]]]; injection E as <- <-; [exists pr | exists pd | exists pb]; split; assumption.
Qed.
Lemma bu_res : forall L A m md a r bf d n oq b (h' : hstate) v,
  sc_ret (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (a, r, bf, d, n, oq, b) h' v ->
  hframe_nl (fun y => (a <= y < a + 8) \/ exists xb sz, In (xb, sz) [(r, 24); (d, n); (bf, 48)] /\ xb <= y < xb + sz) ctxX (HS L A m md) h' /\
  exists l2, fchain A l2 (h_A h') /\ map (fun e => (ptr_addr L (fst e), snd e)) l2 = [(r, 24); (d, n); (bf, 48)] /\
    res_ok (h_A h') (rb_free (rb_free (rb_free b 24) n) 48) /\ h8 h' a 0 /\
    (forall q k, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) (map fst [(r, 24); (d, n); (bf, 48)]) -> In (q, k) (user_blocks (h_A h'))) /\
    (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks A)).
Proof.
intros L A m md a r bf d n oq b h' v Hr. split.
- pose proof Hr as Hr'. cbv beta iota delta [sc_ret S_buffer_unref1] in Hr'. destruct Hr' as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & HF & _).
  refine (hframe_nl_mono _ _ _ _ _ _ HF). intros y [Hy|[Hy|[Hy|Hy]]]; [left; exact Hy | right; exists r, 24 | right; exists bf, 48 | right; exists d, n]; (split; [cbn [In]; tauto | exact Hy]).
- destruct (bu_ret_keep L A m md a r bf d n oq b h' v Hr) as (p1 & p2 & p3 & Hfc & E1 & E2 & E3 & HR & Hz & Kin & Ksub).
  exists [(p1, 24); (p2, n); (p3, 48)]. split; [exact Hfc|]. split; [cbn [map fst snd]; rewrite E1, E2, E3; reflexivity|]. split; [exact HR|]. split; [exact Hz|].
  split; [|exact Ksub]. intros q k Hq Nq. cbn [map fst In] in Nq. apply (Kin q k Hq); intros E; apply Nq; rewrite E; tauto.
Qed.
Lemma ru_blocks : forall L A m md a rs opq b, sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L A m md) (a, rs, opq, b) ->
  forall xb sz, In (xb, sz) [(rs, 72)] -> exists p, In (p, sz) (user_blocks A) /\ ptr_addr L p = xb.
Proof.
intros L A m md a rs opq b Hpre xb sz Hin. cbn [sc_pre S_refstruct_unref1 h_L h_A] in Hpre. destruct Hpre as (_ & _ & (p & Hp & Hpa) & _).
cbn [In] in Hin. destruct Hin as [E|[]]. injection E as <- <-. exists p. split; assumption.
Qed.
Lemma ru_res : forall L A m md a rs opq b (h' : hstate) v,
  sc_ret (@S_refstruct_unref1 native_image_ctx rc) (HS L A m md) (a, rs, opq, b) h' v ->
  hframe_nl (fun y => (a <= y < a + 8) \/ exists xb sz, In (xb, sz) [(rs, 72)] /\ xb <= y < xb + sz) ctxX (HS L A m md) h' /\
  exists l2, fchain A l2 (h_A h') /\ map (fun e => (ptr_addr L (fst e), snd e)) l2 = [(rs, 72)] /\
    res_ok (h_A h') (rb_free b 72) /\ h8 h' a 0 /\
    (forall q k, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) (map fst [(rs, 72)]) -> In (q, k) (user_blocks (h_A h'))) /\
    (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks A)).
Proof.
intros L A m md a rs opq b h' v Hr. cbv beta iota delta [sc_ret S_refstruct_unref1] in Hr. cbn [h_L h_A] in Hr.
destruct Hr as (p & l1 & l2 & E1 & E2 & Hpa & HR & Hfs & HF & Hz). split.
- apply hframe_nl_of in HF. assert (HF' : hframe_nl (fun y => (a <= y < a + 8) \/ (rs <= y < rs + 72)) ctxX (HS L A m md) h').
  { destruct HF as (H1 & H2 & H3 & H4 & H5 & H6). split; [exact H1|]. split; [exact H2|]. split; [exact H3|]. split; [exact H4|].
    split; [intros y Hy N1 N2 _ Nf; exact (H5 y Hy N1 N2 (fun Q => Q) Nf) | exact H6]. }
  refine (hframe_nl_mono _ _ _ _ _ _ HF'). intros y [Hy|Hy]; [left; exact Hy | right; exists rs, 72; split; [cbn [In]; tauto | exact Hy]].
- exists [(p, 72)]. split; [exact (fchain_one _ _ _ _ Hfs)|]. split; [cbn [map fst snd]; rewrite Hpa; reflexivity|]. split; [exact HR|]. split; [exact Hz|].
  split.
  + intros q k Hq Nq. cbn [map fst In] in Nq. apply (split_keep L A (h_A h') l1 l2 p 72 rs q k E1 E2 Hpa Hq). intros E. apply Nq. rewrite E. tauto.
  + intros q k Hq. exact (split_sub A (h_A h') l1 l2 p 72 q k E1 E2 Hq).
Qed.

Lemma ctx_low : forall y, ctxX y -> y < alloc_ceiling.
Proof. intros y Hy. pose proof YM05.alloc_ceiling_val as ACV. unfold ctxX, CTX_SIZE in Hy. cbn in Hy. unfold YH03.src0_D_malloc_context in Hy. lia. Qed.

(* ================= the entry state and the invariants ================= *)
Section ff.
Variables (regs : bvmap 5 word) (fx0 : FPState) (L0 : layout) (A0 : astate) (mem0 : word -> option byte) (md0 : Model).
Variable blks : list (Z * Z).
Let f := bv_unsigned (getr regs 10).
Let sp := spZ regs.
Definition FP (y : Z) : Prop := (f <= y < f + 424) \/ exists x sz, In (x, sz) blks /\ x <= y < x + sz.
Hypothesis HMR0 : MR L0 A0 mem0 md0.
Hypothesis Hal : sp mod 16 = 0.
Hypothesis Hceil : alloc_ceiling + 8304 <= sp.
Hypothesis Hsp63 : sp < 2 ^ 63.
Hypothesis Htp : getr regs 4 = Z_to_bv 64 (ms_tp B).
Hypothesis Hf : 4096 <= f /\ f + 424 <= 2 ^ 47.
Hypothesis Hfs : forall y, f <= y < f + 424 -> ~ scratch_k B 8304 regs y.
Hypothesis Hfd : forall x sz, In (x, sz) blks -> 1 <= sz /\ (f + 424 <= x \/ x + sz <= f).

Definition REL (L : layout) (A : astate) (md : Model) (mem : word -> option byte) (l : list (sptr * Z)) : Prop :=
  fchain A0 l A /\ (forall q k, In (q, k) (user_blocks A) -> In (q, k) (user_blocks A0)) /\
  (forall q k, In (q, k) (user_blocks A0) -> In (q, k) (user_blocks A) -> ptr_addr L q = ptr_addr L0 q) /\
  (exists vm, md = with_vmmaps vm md0) /\
  (forall y, (alloc_ceiling <= y < 2 ^ 64 \/ in_img B y) -> ~ owned B L0 A0 y -> ~ ctxX y -> ~ FP y -> ~ scratch_k B 8304 regs y -> eqv mem0 mem y) /\
  (forall q k i, In (q, k) (user_blocks A0) -> In (q, k) (user_blocks A) -> 0 <= i < k -> ~ FP (ptr_addr L0 q + i) ->
     mbyte zsegs mem (ptr_addr L0 q + i) = mbyte zsegs mem0 (ptr_addr L0 q + i)).
Definition FBLK (L : layout) (A : astate) : Prop :=
  exists pf nf, In (pf, nf) (user_blocks A) /\ ptr_addr L pf <= f /\ f + 424 <= ptr_addr L pf + nf.
Definition HST (L : layout) (A : astate) (md : Model) (mem : word -> option byte) (fx' : FPState) (regs' : bvmap 5 word) (w9 w18 : word) (b : rbound) : Prop :=
  MR L A mem md /\ WF A /\ bounded A /\ res_ok A b /\
  (forall x, scratch_k B 8304 regs x -> writable_at zsegs mem x) /\
  J regs mem fx0 w9 w18 fx' regs' mem /\ FBLK L A /\ word_mem zsegs mem (f + 96) f.

Lemma frame_low : forall L A md mem, MR L A mem md -> FBLK L A -> f + 424 <= alloc_ceiling.
Proof. intros L A md mem HM (pf & nf & Hp & H1 & H2). pose proof (mr_blocks_range B MR LAWS L A mem md pf nf HM Hp). lia. Qed.
Lemma frame_user : forall L A md mem, MR L A mem md -> FBLK L A -> forall y, f <= y < f + 424 -> writable_at zsegs mem y /\ ~ owned B L A y.
Proof.
intros L A md mem HM (pf & nf & Hp & H1 & H2) y Hy.
replace y with (ptr_addr L pf + (y - ptr_addr L pf)) by lia.
split; [exact (user_writable API L A mem md pf nf (y - ptr_addr L pf) HM Hp ltac:(lia))|].
destruct (mr_blocks B MR LAWS L A mem md pf nf (y - ptr_addr L pf) HM Hp ltac:(lia)) as (_ & _ & _ & Hno). exact Hno.
Qed.
Definition HSTc (L : layout) (A : astate) (md : Model) (mem : word -> option byte) (b : rbound) : Prop :=
  MR L A mem md /\ WF A /\ bounded A /\ res_ok A b /\ (forall x, scratch_k B 8304 regs x -> writable_at zsegs mem x) /\ FBLK L A /\ word_mem zsegs mem (f + 96) f.
Lemma HST_core : forall L A md mem fx' regs' w9 w18 b, HST L A md mem fx' regs' w9 w18 b -> HSTc L A md mem b.
Proof. intros L A md mem fx' regs' w9 w18 b (H1 & H2 & H3 & H4 & H5 & _ & H7 & H8). exact (conj H1 (conj H2 (conj H3 (conj H4 (conj H5 (conj H7 H8)))))). Qed.
(* a machine phase (steps of Fu.v with baseline mem) keeps the heap-level state *)
Lemma mach_keep : forall L A md mem b l w9' w18' (fx2 : FPState) regs2 mem2,
  HSTc L A md mem b -> REL L A md mem l -> J regs mem fx0 w9' w18' fx2 regs2 mem2 ->
  HST L A md mem2 fx2 regs2 w9' w18' b /\ REL L A md mem2 l /\ KEEP L A mem L A mem2 [] (fun _ => False).
Proof.
intros L A md mem b l w9' w18' fx2 regs2 mem2 (HMR & HWF & Hbd & HRes & SW & HFB & Hself) (R1 & R2 & R3 & R4 & R5 & R6)
  (Kf & Kfr & K2 & K8 & K9 & K18 & KR & (N1 & NS & N3 & N4)).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (frame_low L A md mem HMR HFB) as FLOW.
assert (RAW : forall y, 0 <= y < 2 ^ 64 -> ~ (f <= y < f + 424) -> ~ (sp - 112 <= y < sp) -> mem2 (Z_to_bv 64 y) = mem (Z_to_bv 64 y)).
{ intros y Hy H1 H2. apply N1; rewrite U64g by exact Hy; assumption. }
assert (BE : forall y, 0 <= y < alloc_ceiling -> mbyte zsegs mem2 y = mbyte zsegs mem y).
{ intros y Hy. destruct (Z_lt_dec y f) as [Lf|Gf]; [exact (mb_keep mem mem2 y (RAW y ltac:(lia) ltac:(lia) ltac:(lia)))|].
  destruct (Z_lt_dec y (f + 424)) as [Lg|Gg]; [exact (proj2 (N3 y ltac:(lia))) | exact (mb_keep mem mem2 y (RAW y ltac:(lia) ltac:(lia) ltac:(lia)))]. }
assert (HMR2 : MR L A mem2 md).
{ apply (MR_after API AX L A mem mem2 md (fun y => (f <= y < f + 424) \/ (sp - 112 <= y < sp)) HMR); [intros y; lia | | |].
  - intros xw Hx. apply N1; intros Q; apply Hx; [left | right]; exact Q.
  - intros y [Hy|Hy]; [exact (proj2 (frame_user L A md mem HMR HFB y Hy)) | apply (high_not_owned API L A mem md y HMR); lia].
  - intros y [Hy|Hy] _; [exact (proj1 (N3 y Hy)) | exact (N4 y Hy)]. }
assert (SW2 : forall x, scratch_k B 8304 regs x -> writable_at zsegs mem2 x).
{ intros y Hy. destruct (Z_lt_dec y (sp - 112)) as [Ly|Gy].
  - assert (Hy0 : 0 <= y < 2 ^ 64) by (pose proof (@errno_low native_image_ctx); unfold scratch_k in Hy; fold sp in Hy; lia).
    exact (wr_eq mem mem2 y (RAW y Hy0 (fun Q => Hfs y Q Hy) ltac:(lia)) (SW y Hy)).
  - destruct (Z_lt_dec y sp) as [Ls|Gs]; [apply N4; lia|].
    assert (Hy0 : 0 <= y < 2 ^ 64) by (pose proof (@errno_low native_image_ctx); unfold scratch_k in Hy; fold sp in Hy; lia).
    exact (wr_eq mem mem2 y (RAW y Hy0 (fun Q => Hfs y Q Hy) ltac:(lia)) (SW y Hy)). }
split; [|split].
- split; [exact HMR2|]. split; [exact HWF|]. split; [exact Hbd|]. split; [exact HRes|]. split; [exact SW2|].
  split; [|split; [exact HFB|]].
  + split; [exact Kf|]. split; [exact Kfr|]. split; [exact K2|]. split; [exact K8|]. split; [exact K9|]. split; [exact K18|]. split; [exact KR|].
    split; [intros xw _ _; reflexivity|]. split; [exact NS|]. split; [intros y Hy; split; [exact (proj1 (N3 y Hy)) | reflexivity] | exact N4].
  + intros k Hk. exact (eq_trans (BE (f + 96 + Z.of_nat k) ltac:(lia)) (Hself k Hk)).
- split; [exact R1|]. split; [exact R2|]. split; [exact R3|]. split; [exact R4|].
  split.
  + intros y Hy N0 Nx Nf Ns. refine (eqv_trans _ _ _ _ (R5 y Hy N0 Nx Nf Ns) _). apply eqv_w.
    assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
    apply (RAW y Hy0); [intros Q; apply Nf; left; exact Q | intros Q; apply Ns; unfold scratch_k; fold sp; left; lia].
  + intros q k i Hq0 Hq Hi Nf. pose proof (mr_blocks_range B MR LAWS L0 A0 mem0 md0 q k HMR0 Hq0) as [Q1 Q2].
    exact (eq_trans (BE (ptr_addr L0 q + i) ltac:(lia)) (R6 q k i Hq0 Hq Hi Nf)).
- split; [intros q k Hq _; split; [exact Hq | reflexivity]|]. split; [|intros q k Hq; exact Hq].
  intros q k i Hq _ Hi _. pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR Hq) as [Q1 Q2]. exact (BE (ptr_addr L q + i) ltac:(lia)).
Qed.
(* the frame's block is none of the blocks to free *)
Lemma fblk_ne : forall L A md mem pf nf xb sz p, MR L A mem md -> In (pf, nf) (user_blocks A) -> ptr_addr L pf <= f -> f + 424 <= ptr_addr L pf + nf ->
  In (xb, sz) blks -> In (p, sz) (user_blocks A) -> ptr_addr L p = xb -> ptr_addr L pf <> xb.
Proof.
intros L A md mem pf nf xb sz p HM Hp H1 H2 Hin Hq Hx Eq. destruct (Hfd xb sz Hin) as [Hs Hd].
assert (Ne : (pf, nf) <> (p, sz)) by (intros E; injection E as -> ->; rewrite Hx in H1, H2; lia).
pose proof (blk_disj API L A mem md p sz pf nf HM Hq Hp Ne) as Dj. rewrite Hx, Eq in Dj. lia.
Qed.

(* One release call (a fragment that ends at the callee's entry, then a contract whose post frees the blocks bl2 and
   zeroes the cell a of the frame), with the invariants re-established at the return address. *)
Lemma rel_call : forall {Args} (S : scontract Args) (x : Args) (pc a : Z) (bl2 : list (Z * Z)) (b2 : rbound) (w9' w18' : word),
  s_holds API S pc -> 0 <= sc_stk S <= 8224 -> sc_a S x = [a] ->
  (forall h y, sc_fp S h x y -> a <= y < a + 8) -> (forall h h' q, ~ sc_exit S h x h' q) ->
  incl bl2 blks -> f + 184 <= a -> a + 8 <= f + 384 ->
  forall L A md mem (fx' : FPState) regs' w9 w18 b l (P RA : Z) (Q : config -> Prop),
  HST L A md mem fx' regs' w9 w18 b -> REL L A md mem l ->
  (forall m', (forall y, eqv mem m' y) -> sc_pre S (HS L A m' md) x) ->
  (forall xb sz, In (xb, sz) bl2 -> exists p, In (p, sz) (user_blocks A) /\ ptr_addr L p = xb) ->
  (forall m' h' v, sc_ret S (HS L A m' md) x h' v ->
     hframe_nl (fun y => (a <= y < a + 8) \/ exists xb sz, In (xb, sz) bl2 /\ xb <= y < xb + sz) ctxX (HS L A m' md) h' /\
     exists l2, fchain A l2 (h_A h') /\ map (fun e => (ptr_addr L (fst e), snd e)) l2 = bl2 /\ res_ok (h_A h') b2 /\ h8 h' a 0 /\
       (forall q k, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) (map fst bl2) -> In (q, k) (user_blocks (h_A h'))) /\
       (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks A))) ->
  Hoare.ret_ok (Z_to_bv 64 RA) ->
  (forall Q' : config -> Prop,
     (forall (fxc : FPState) regsc memc, frm_zero (@fp_csr fxc) -> (forall q, reg_get (@fp_regs fxc) q = reg_get (@fp_regs fx') q) ->
        getr regsc 1 = Z_to_bv 64 RA -> getr regsc 2 = getr regs' 2 -> getr regsc 8 = getr regs' 8 ->
        getr regsc 9 = w9' -> getr regsc 18 = w18' -> getr regsc 10 = Z_to_bv 64 a ->
        (forall j, In j rest2 -> getr regsc (nat_to_reg j) = getr regs' (nat_to_reg j)) -> (forall xw, memc xw = mem xw) ->
        SR zsegs (mkCfg (@mkst fxc regsc (Z_to_bv 64 pc) memc (seg_rom zsegs)) md) Q') ->
     SR zsegs (mkCfg (@mkst fx' regs' (Z_to_bv 64 P) mem (seg_rom zsegs)) md) Q') ->
  (forall (fx2 : FPState) regs2 L2 A2 md2 mem2 l2,
     HST L2 A2 md2 mem2 fx2 regs2 w9' w18' b2 -> REL L2 A2 md2 mem2 (l ++ l2) ->
     map (fun e => (ptr_addr L (fst e), snd e)) l2 = bl2 -> fchain A l2 A2 ->
     KEEP L A mem L2 A2 mem2 (map fst bl2) (fun y => a <= y < a + 8) ->
     (forall k, 0 <= k < 8 -> mbyte zsegs mem2 (a + k) = Some (Z_to_bv 8 0)) ->
     SR zsegs (mkCfg (@mkst fx2 regs2 (Z_to_bv 64 RA) mem2 (seg_rom zsegs)) md2) Q) ->
  SR zsegs (mkCfg (@mkst fx' regs' (Z_to_bv 64 P) mem (seg_rom zsegs)) md) Q.
Proof.
intros Args S x pc a bl2 b2 w9' w18' SH Hstk Hargs Hfpc Hnx Hincl Ha1 Ha2 L A md mem fx' regs' w9 w18 b l P RA Q
  (HMR & HWF & Hbd & HRes & SW & HJ & HFB & Hself) HREL Hpre Hbl RES Hra FRAG K.
pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & MS & M3 & M4)).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (@errno_low native_image_ctx) as EL.
pose proof (frame_low L A md mem HMR HFB) as FLOW.
apply FRAG. intros fxc regsc memc Hfrmc Hfc G1 G2 G8 G9 G18 G10 GR Mc.
assert (Ec : forall y, eqv mem memc y) by (intros y; apply eqv_w; apply Mc).
assert (MRc : MR L A memc md) by (apply (MR_after API AX L A mem memc md (fun _ => False) HMR); [intros y; right; tauto | intros xw _; apply Mc | intros y [] | intros y []]).
assert (SPc : spZ regsc = sp - 48) by (unfold spZ; rewrite G2, J2; apply U64g; lia).
assert (Hini : st_init_done A = true) by (destruct HFB as (pf & nf & Hp & _); exact (init_done_of_block A (pf, nf) HWF Hp)).
assert (SCW : forall y, scratch_k B (sc_stk S) regsc y -> scratch_k B 8304 regs y).
{ intros y Hy. unfold scratch_k in Hy |- *. rewrite SPc in Hy. fold sp. destruct Hy as [Hy|Hy]; [left; lia | right; exact Hy]. }
assert (Hcp : call_pre_k B MR (sc_stk S) L A regsc memc md).
{ apply (next_pre API (sc_stk S) L A regsc memc md MRc HWF Hbd Hini).
  - rewrite G1. exact Hra.
  - rewrite SPc. replace (sp - 48) with (sp + (-3) * 16) by lia. rewrite Z_mod_plus_full. exact Hal.
  - rewrite SPc. lia.
  - rewrite SPc. lia.
  - intros y Hy. apply (proj1 (proj2 (Ec y))). apply SW. exact (SCW y Hy).
  - exact (eq_trans (GR 4%nat ltac:(cbn; tauto)) (eq_trans (JR 4%nat ltac:(cbn; tauto)) Htp)). }
change (mkCfg (@mkst fxc regsc (Z_to_bv 64 pc) memc (seg_rom zsegs)) md) with (f_entry pc (FS fxc L A regsc memc md)).
apply (nl_call API AX S pc x (fun y => (a <= y < a + 8) \/ exists xb sz, In (xb, sz) bl2 /\ xb <= y < xb + sz) ctxX SH fxc L A regsc memc md Q Hfrmc).
- rewrite Hargs. apply arg1. exact G10.
- exact Hcp.
- intros y Hy Hs. pose proof (Hfpc _ y Hy) as Hyc. apply (Hfs y); [lia | exact (SCW y Hs)].
- exact (Hpre memc Ec).
- intros h' r Hr. exact (proj1 (RES memc h' r Hr)).
- intros h' q. apply Hnx.
- lia.
- intros fx2 L2 A2 regs2 mem2 md2 hm Hfk PRS HMR2 HWF2 Hbd2 Hr Om Hadr Hvm Hhi Hblk Hscr.
  destruct (RES memc _ _ Hr) as (_ & l2 & Hfch & Hmap & HR2 & Hz & Kin & Ksub). cbn [h_A h_L h_mem] in Hfch, HR2, Kin, Ksub.
  unfold h8, fld8 in Hz. cbn [h_mem] in Hz.
  unfold f_at. cbn [s_fx s_regs s_mem s_md]. rewrite G1.
  assert (FRL : forall xb sz, In (xb, sz) bl2 -> 4096 <= xb /\ xb + sz <= alloc_ceiling).
  { intros xb sz Hin. destruct (Hbl xb sz Hin) as (p & Hp & Hx). pose proof (mr_blocks_range B MR LAWS L A mem md p sz HMR Hp). lia. }
  assert (NFP : forall y, ~ FP y -> ~ ((a <= y < a + 8) \/ exists xb sz, In (xb, sz) bl2 /\ xb <= y < xb + sz)).
  { intros y Hn [Hc|(xb & sz & Hi & Hy)]; apply Hn; [left; lia | right; exists xb, sz; split; [apply Hincl; exact Hi | exact Hy]]. }
  destruct HFB as (pf & nf & Hp & Hf1 & Hf2).
  assert (Nfr : ~ In (ptr_addr L pf) (map fst bl2)).
  { intros Hin. apply in_map_iff in Hin as ((xb & sz) & Ex & Hi). cbn [fst] in Ex. destruct (Hbl xb sz Hi) as (p & Hpq & Hpx).
    exact (fblk_ne L A md mem pf nf xb sz p HMR Hp Hf1 Hf2 (Hincl _ Hi) Hpq Hpx (eq_sym Ex)). }
  pose proof (Kin pf nf Hp Nfr) as Hp2. pose proof (Hadr pf nf Hp Hp2) as Apf.
  assert (FB2 : FBLK L2 A2) by (exists pf, nf; rewrite Apf; split; [exact Hp2 | split; [exact Hf1 | exact Hf2]]).
  assert (KB : forall q k i, In (q, k) (user_blocks A) -> ~ In (ptr_addr L q) (map fst bl2) -> 0 <= i < k -> ~ (a <= ptr_addr L q + i < a + 8) ->
     mbyte zsegs mem2 (ptr_addr L q + i) = mbyte zsegs mem (ptr_addr L q + i)).
  { intros q k i Hq Nq Hi Nc. pose proof (Kin q k Hq Nq) as Hq2.
    assert (Nf : ~ ((a <= ptr_addr L q + i < a + 8) \/ exists xb sz, In (xb, sz) bl2 /\ xb <= ptr_addr L q + i < xb + sz)).
    { intros [Hc|(xb & sz & Hin & Hy)]; [exact (Nc Hc)|].
      destruct (Hbl xb sz Hin) as (p & Hpq & Hpx).
      assert (Ne : (q, k) <> (p, sz)) by (intros E; injection E as -> ->; apply Nq; rewrite Hpx; exact (in_map fst bl2 (xb, sz) Hin)).
      pose proof (blk_disj API L A mem md p sz q k HMR Hpq Hq Ne) as Dj. rewrite Hpx in Dj. lia. }
    exact (eq_trans (Hblk q k i Hq Hq2 Hi Nf) (mb_keep mem memc _ (Mc _))). }
  assert (KP : KEEP L A mem L2 A2 mem2 (map fst bl2) (fun y => a <= y < a + 8)).
  { split; [|split; [exact KB | exact Ksub]]. intros q k Hq Nq. pose proof (Kin q k Hq Nq) as Hq2. split; [exact Hq2 | exact (Hadr q k Hq Hq2)]. }
  assert (ZC : forall k, 0 <= k < 8 -> mbyte zsegs mem2 (a + k) = Some (Z_to_bv 8 0)).
  { intros k Hk. assert (Ns : ~ scratch_k B (sc_stk S) regsc (a + k)) by (intros Hs; apply (Hfs (a + k)); [lia | exact (SCW _ Hs)]).
    exact (eq_trans (proj1 (Om (a + k) ltac:(lia) Ns)) (w0_bytes hm a Hz k Hk)). }
  assert (HH : forall y, alloc_ceiling <= y < 2 ^ 64 -> ~ scratch_k B (sc_stk S) regsc y -> eqv mem mem2 y).
  { intros y Hy Ns. refine (eqv_trans _ _ _ _ (Ec y) _).
    apply (Hhi y (or_introl Hy)); [apply (high_not_owned API L A memc md y MRc); lia | apply (high_not_owned API L2 A2 mem2 md2 y HMR2); lia
      | intros Q0; pose proof (ctx_low y Q0); lia | | exact Ns].
    intros [Hc|(xb & sz & Hin & Hyy)]; [lia | destruct (FRL xb sz Hin); lia]. }
  assert (SW2 : forall y, scratch_k B 8304 regs y -> writable_at zsegs mem2 y).
  { intros y Hy. destruct (scb (sc_stk S) regsc y) eqn:Eb.
    - apply Hscr. exact (proj1 (scb_true _ _ _) Eb).
    - pose proof (proj1 (scb_false _ _ _) Eb) as Ns.
      assert (Hyh : alloc_ceiling <= y < 2 ^ 64).
      { unfold scratch_k in Hy, Ns. rewrite SPc in Ns. fold sp in Hy. destruct Hy as [Hy|Hy]; [lia|]. exfalso. apply Ns. right. exact Hy. }
      apply (proj1 (proj2 (HH y Hyh Ns))). apply SW. exact Hy. }
  apply (K fx2 regs2 L2 A2 md2 mem2 l2); [ | | exact Hmap | exact Hfch | exact KP | exact ZC].
  + split; [exact HMR2|]. split; [exact HWF2|]. split; [exact Hbd2|]. split; [exact HR2|]. split; [exact SW2|].
    split; [|split; [exact FB2|]].
    * split; [exact (proj1 Hfk)|]. split; [intros q; exact (eq_trans (proj2 Hfk q) (eq_trans (Hfc q) (Jfr q)))|].
      split; [rewrite (prs_lit regsc regs2 2 2%bv PRS ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact (eq_trans G2 J2)|].
      split; [rewrite (prs_lit regsc regs2 8 8%bv PRS ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact (eq_trans G8 J8)|].
      split; [rewrite (prs_lit regsc regs2 9 9%bv PRS ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact G9|].
      split; [rewrite (prs_lit regsc regs2 18 18%bv PRS ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact G18|].
      split; [intros j Hj; destruct (rest2_ok j Hj) as (Hlt & Hreg & Hcs); rewrite Hreg, (PRS _ Hcs), <- Hreg; exact (eq_trans (GR j Hj) (JR j Hj))|].
      split; [intros xw _ _; reflexivity|].
      split.
      { destruct MS as (S1 & S2 & S3 & S4 & S5).
        assert (EF : forall y, sp - 48 <= y < sp -> eqv mem mem2 y).
        { intros y Hy. apply HH; [lia|]. unfold scratch_k. rewrite SPc. intros [Hs|Hs]; lia. }
        repeat split; (eapply (wm_eqv mem mem2); [intros y Hy; apply EF; lia | assumption]). }
      split; [intros y Hy; split; [exact (proj1 (frame_user L2 A2 md2 mem2 HMR2 FB2 y Hy)) | reflexivity]|].
      intros y Hy. apply SW2. unfold scratch_k. fold sp. left. lia.
    * intros k Hk. refine (eq_trans _ (Hself k Hk)).
      replace (f + 96 + Z.of_nat k) with (ptr_addr L pf + (f + 96 + Z.of_nat k - ptr_addr L pf)) by lia.
      apply (KB pf nf _ Hp Nfr); lia.
  + destruct HREL as (R1 & R2 & R3 & (vm & Rvm) & R5 & R6).
    split; [exact (fchain_app _ _ _ _ _ R1 Hfch)|]. split; [intros q k Hq; exact (R2 q k (Ksub q k Hq))|].
    split; [intros q k Hq0 Hq2; exact (eq_trans (Hadr q k (Ksub q k Hq2) Hq2) (R3 q k Hq0 (Ksub q k Hq2)))|].
    split; [destruct Hvm as [v2 Ev2]; exists v2; rewrite Ev2, Rvm; reflexivity|].
    split.
    { intros y Hy N0 Nx Nf Ns. refine (eqv_trans _ _ _ _ (R5 y Hy N0 Nx Nf Ns) (eqv_trans _ _ _ _ (Ec y) _)).
      apply (Hhi y Hy); [exact (mid_not_owned API AX L0 A0 L A memc md y MRc Hy N0 (fun _ => Nx)) | exact (mid_not_owned API AX L0 A0 L2 A2 mem2 md2 y HMR2 Hy N0 (fun _ => Nx))
        | exact Nx | exact (NFP y Nf) | intros Hs; exact (Ns (SCW y Hs))]. }
    intros q k i Hq0 Hq2 Hi Nf. pose proof (Ksub q k Hq2) as Hq. pose proof (R3 q k Hq0 Hq) as Aq.
    assert (Nf' : ~ FP (ptr_addr L q + i)) by (rewrite Aq; exact Nf).
    pose proof (eq_trans (Hblk q k i Hq Hq2 Hi (NFP _ Nf')) (mb_keep mem memc _ (Mc _))) as T. rewrite Aq in T.
    exact (eq_trans T (R6 q k i Hq0 Hq Hi Nf)).
Qed.

Lemma frag_B : forall md (fxk : FPState) regsk memk, frm_zero (@fp_csr fxk) -> m_halted md = None -> m_vm_lazy md = [] ->
  getr regsk 8 = Z_to_bv 64 f -> forall Q' : config -> Prop,
  (forall (fxc : FPState) regsc memc, frm_zero (@fp_csr fxc) -> (forall q, reg_get (@fp_regs fxc) q = reg_get (@fp_regs fxk) q) ->
     getr regsc 1 = Z_to_bv 64 FU_LOOP -> getr regsc 2 = getr regsk 2 -> getr regsc 8 = getr regsk 8 ->
     getr regsc 9 = Z_to_bv 64 (f + 248) -> getr regsc 18 = Z_to_bv 64 (f + 184) -> getr regsc 10 = Z_to_bv 64 (f + 184) ->
     (forall j, In j rest2 -> getr regsc (nat_to_reg j) = getr regsk (nat_to_reg j)) -> (forall xw, memc xw = memk xw) ->
     SR zsegs (mkCfg (@mkst fxc regsc (Z_to_bv 64 BU_ENTRY) memc (seg_rom zsegs)) md) Q') ->
  SR zsegs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R1) memk (seg_rom zsegs)) md) Q'.
Proof.
intros md fxk regsk memk Jf Hh Hl J8 Q' K. assert (FR : 0 <= f < 2 ^ 64) by lia.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (HS0 : st_okF (@NativeWorld.YH00.src0segs native_image_ctx) E (fb0) (@mkst fxk regsk (Z_to_bv 64 FU_R1) memk (seg_rom zsegs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fb0) FU_R1 200 BU_ENTRY (fst (fb_r)) (snd (fb_r)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fb_ok) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
apply (K fxc regsc memc Hfrmc Hfc).
- rewrite (RG 1%bv _ ltac:(cbn; tauto)). reflexivity.
- apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- rewrite (RG 9%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs 248 f J8 FR).
- rewrite (RG 18%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs (184) f J8 FR).
- rewrite (RG 10%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs (184) f J8 FR).
- exact RC.
- intros xw. apply F1. intros (r & Hr & _). exact Hr.
Qed.

Lemma frag_L : forall i, In i [1; 2; 3; 4; 5; 6; 7] -> forall md (fxk : FPState) regsk memk, frm_zero (@fp_csr fxk) -> m_halted md = None -> m_vm_lazy md = [] ->
  getr regsk 8 = Z_to_bv 64 f -> getr regsk 9 = Z_to_bv 64 (f + 248) -> getr regsk 18 = Z_to_bv 64 (f + (176 + 8 * i)) -> forall Q' : config -> Prop,
  (forall (fxc : FPState) regsc memc, frm_zero (@fp_csr fxc) -> (forall q, reg_get (@fp_regs fxc) q = reg_get (@fp_regs fxk) q) ->
     getr regsc 1 = Z_to_bv 64 FU_LOOP -> getr regsc 2 = getr regsk 2 -> getr regsc 8 = getr regsk 8 ->
     getr regsc 9 = Z_to_bv 64 (f + 248) -> getr regsc 18 = Z_to_bv 64 (f + (184 + 8 * i)) -> getr regsc 10 = Z_to_bv 64 (f + (184 + 8 * i)) ->
     (forall j, In j rest2 -> getr regsc (nat_to_reg j) = getr regsk (nat_to_reg j)) -> (forall xw, memc xw = memk xw) ->
     SR zsegs (mkCfg (@mkst fxc regsc (Z_to_bv 64 BU_ENTRY) memc (seg_rom zsegs)) md) Q') ->
  SR zsegs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom zsegs)) md) Q'.
Proof.
intros i Hi. intros md fxk regsk memk Jf Hh Hl J8 J9 J18 Q' K. assert (FR : 0 <= f < 2 ^ 64) by lia.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (HS0 : st_okF (@NativeWorld.YH00.src0segs native_image_ctx) E (fc0 i) (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom zsegs))).
{ apply okF_start; [exact Jf | exact (lregs_ok regsk _ xs _ f J8 ltac:(lia) J9 J18) | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fc0 i) FU_LOOP 200 BU_ENTRY (fst (fc_r i)) (snd (fc_r i)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fc_ok i Hi) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
apply (K fxc regsc memc Hfrmc Hfc).
- rewrite (RG 1%bv _ ltac:(cbn; tauto)). reflexivity.
- apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- rewrite (RG 9%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs 248 f J8 FR).
- rewrite (RG 18%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs (184 + 8 * i) f J8 FR).
- rewrite (RG 10%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs ((184 + 8 * i)) f J8 FR).
- exact RC.
- intros xw. apply F1. intros (r & Hr & _). exact Hr.
Qed.

Lemma frag_H : forall md (fxk : FPState) regsk memk, frm_zero (@fp_csr fxk) -> m_halted md = None -> m_vm_lazy md = [] ->
  getr regsk 8 = Z_to_bv 64 f -> forall Q' : config -> Prop,
  (forall (fxc : FPState) regsc memc, frm_zero (@fp_csr fxc) -> (forall q, reg_get (@fp_regs fxc) q = reg_get (@fp_regs fxk) q) ->
     getr regsc 1 = Z_to_bv 64 FU_R7 -> getr regsc 2 = getr regsk 2 -> getr regsc 8 = getr regsk 8 ->
     getr regsc 9 = getr regsk 9 -> getr regsc 18 = getr regsk 18 -> getr regsc 10 = Z_to_bv 64 (f + 376) ->
     (forall j, In j rest2 -> getr regsc (nat_to_reg j) = getr regsk (nat_to_reg j)) -> (forall xw, memc xw = memk xw) ->
     SR zsegs (mkCfg (@mkst fxc regsc (Z_to_bv 64 RU_ENTRY) memc (seg_rom zsegs)) md) Q') ->
  SR zsegs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R6) memk (seg_rom zsegs)) md) Q'.
Proof.
intros md fxk regsk memk Jf Hh Hl J8 Q' K. assert (FR : 0 <= f < 2 ^ 64) by lia.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (HS0 : st_okF (@NativeWorld.YH00.src0segs native_image_ctx) E (fe0 FU_R6) (@mkst fxk regsk (Z_to_bv 64 FU_R6) memk (seg_rom zsegs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R6) FU_R6 200 RU_ENTRY (fst (fe_r FU_R6 RU_ENTRY)) (snd (fe_r FU_R6 RU_ENTRY)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fe_ok6) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
apply (K fxc regsc memc Hfrmc Hfc).
- rewrite (RG 1%bv _ ltac:(cbn; tauto)). reflexivity.
- apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- apply (reg_keep regsk regsc _ xs _ 9%nat 9%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- apply (reg_keep regsk regsc _ xs _ 18%nat 18%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity].
- rewrite (RG 10%bv _ ltac:(cbn; tauto)). exact (soff8 regsk _ xs (376) f J8 FR).
- exact RC.
- intros xw. apply F1. intros (r & Hr & _). exact Hr.
Qed.

Lemma bu_pre_res : forall h a r bf d n oq b, sc_pre (@S_buffer_unref1 native_image_ctx rc) h (a, r, bf, d, n, oq, b) -> res_ok (h_A h) b.
Proof. intros h a r bf d n oq b Hpre. cbn [sc_pre S_buffer_unref1] in Hpre. exact (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 Hpre)))))))))))))))). Qed.
Lemma ru_pre_res : forall h a rs opq b, sc_pre (@S_refstruct_unref1 native_image_ctx rc) h (a, rs, opq, b) -> res_ok (h_A h) b.
Proof. intros h a rs opq b Hpre. cbn [sc_pre S_refstruct_unref1] in Hpre. exact (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 (proj2 Hpre)))))))))))). Qed.
Lemma fblk_notin : forall L A md m (freed : list Z), MR L A m md -> FBLK L A ->
  (forall xb, In xb freed -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A) /\ ptr_addr L p = xb) ->
  exists pf nf, In (pf, nf) (user_blocks A) /\ ptr_addr L pf <= f /\ f + 424 <= ptr_addr L pf + nf /\ ~ In (ptr_addr L pf) freed.
Proof.
intros L A md m freed HM (pf & nf & Hp & F1 & F2) Hfr. exists pf, nf. split; [exact Hp|]. split; [exact F1|]. split; [exact F2|].
intros Hin. destruct (Hfr _ Hin) as (sz & p & Hb & Hq & Hx). exact (fblk_ne L A md m pf nf _ sz p HM Hp F1 F2 Hb Hq Hx eq_refl).
Qed.
Lemma TBUF : forall L A md m L2 A2 md2 m2 freed (cell : Z -> Prop) o r bf d n bb b2,
  MR L A m md -> FBLK L A -> MR L2 A2 m2 md2 -> FBLK L2 A2 -> KEEP L A m L2 A2 m2 freed cell ->
  (forall xb, In xb freed -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A) /\ ptr_addr L p = xb) ->
  sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (f + o, r, bf, d, n, 0, bb) -> 184 <= o -> o + 8 <= 384 ->
  ~ In r freed -> ~ In bf freed -> ~ In d freed ->
  (forall y, cell y -> f + 184 <= y < f + 384 /\ ~ (f + o <= y < f + o + 8)) -> In (r, 24) blks -> In (bf, 48) blks -> res_ok A2 b2 ->
  sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L2 A2 m2 md2) (f + o, r, bf, d, n, 0, b2).
Proof.
intros L A md m L2 A2 md2 m2 freed cell o r bf d n bb b2 HM HFB HM2 HFB2 KP Hfr Hpre Ho1 Ho2 Nr Nb Nd Hc Hr Hbf HR2.
destruct (fblk_notin L A md m freed HM HFB Hfr) as (pf & nf & Hp & F1 & F2 & Nf).
apply (bu_pre_keep L A m md L2 A2 m2 md2 freed cell (f + o) r bf d n 0 bb b2 KP Hpre Nr Nb Nd).
- exists pf, nf. split; [exact Hp|]. split; [lia|]. split; [lia | exact Nf].
- intros y Hy. destruct (Hc y Hy) as [C1 C2]. destruct (Hfd r 24 Hr) as [_ Q1]. destruct (Hfd bf 48 Hbf) as [_ Q2]. split; [exact C2|]. split; lia.
- intros k Hk. exact (proj1 (frame_user L2 A2 md2 m2 HM2 HFB2 (f + o + k) ltac:(lia))).
- exact HR2.
Qed.
Lemma TRS : forall L A md m L2 A2 md2 m2 freed (cell : Z -> Prop) rs bb b2,
  MR L A m md -> FBLK L A -> MR L2 A2 m2 md2 -> FBLK L2 A2 -> KEEP L A m L2 A2 m2 freed cell ->
  (forall xb, In xb freed -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A) /\ ptr_addr L p = xb) ->
  sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L A m md) (f + 376, rs, 0, bb) -> ~ In rs freed ->
  (forall y, cell y -> f + 184 <= y < f + 376) -> In (rs, 72) blks -> res_ok A2 b2 ->
  sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L2 A2 m2 md2) (f + 376, rs, 0, b2).
Proof.
intros L A md m L2 A2 md2 m2 freed cell rs bb b2 HM HFB HM2 HFB2 KP Hfr Hpre Nr Hc Hr HR2.
destruct (fblk_notin L A md m freed HM HFB Hfr) as (pf & nf & Hp & F1 & F2 & Nf).
apply (ru_pre_keep L A m md L2 A2 m2 md2 freed cell (f + 376) rs 0 bb b2 KP Hpre Nr).
- exists pf, nf. split; [exact Hp|]. split; [lia|]. split; [lia | exact Nf].
- intros y Hy. pose proof (Hc y Hy) as C1. destruct (Hfd rs 72 Hr) as [_ Q1]. split; lia.
- intros k Hk. exact (proj1 (frame_user L2 A2 md2 m2 HM2 HFB2 (f + 376 + k) ltac:(lia))).
- exact HR2.
Qed.
Lemma KEEP_eqv : forall L A m m', (forall y, eqv m m' y) -> KEEP L A m L A m' [] (fun _ => False).
Proof.
intros L A m m' He. split; [intros q k Hq _; split; [exact Hq | reflexivity]|]. split; [intros q k i _ _ _ _; exact (proj1 (He _)) | intros q k Hq; exact Hq].
Qed.
Lemma EXTB : forall L A md m o r bf d n bb, MR L A m md -> FBLK L A -> sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (f + o, r, bf, d, n, 0, bb) -> 184 <= o -> o + 8 <= 384 ->
  forall m', (forall y, eqv m m' y) -> sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m' md) (f + o, r, bf, d, n, 0, bb).
Proof.
intros L A md m o r bf d n bb HM (pf & nf & Hp & F1 & F2) Hpre Ho1 Ho2 m' He.
apply (bu_pre_keep L A m md L A m' md [] (fun _ => False) (f + o) r bf d n 0 bb bb (KEEP_eqv L A m m' He) Hpre (fun Q => Q) (fun Q => Q) (fun Q => Q)).
- exists pf, nf. split; [exact Hp|]. split; [lia|]. split; [lia | exact (fun Q => Q)].
- intros y [].
- intros k Hk. apply (proj1 (proj2 (He _))). exact (proj1 (frame_user L A md m HM (ex_intro _ pf (ex_intro _ nf (conj Hp (conj F1 F2)))) (f + o + k) ltac:(lia))).
- exact (bu_pre_res _ _ _ _ _ _ _ _ Hpre).
Qed.
Lemma EXTR : forall L A md m rs bb, MR L A m md -> FBLK L A -> sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L A m md) (f + 376, rs, 0, bb) ->
  forall m', (forall y, eqv m m' y) -> sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L A m' md) (f + 376, rs, 0, bb).
Proof.
intros L A md m rs bb HM (pf & nf & Hp & F1 & F2) Hpre m' He.
apply (ru_pre_keep L A m md L A m' md [] (fun _ => False) (f + 376) rs 0 bb bb (KEEP_eqv L A m m' He) Hpre (fun Q => Q)).
- exists pf, nf. split; [exact Hp|]. split; [lia|]. split; [lia | exact (fun Q => Q)].
- intros y [].
- intros k Hk. apply (proj1 (proj2 (He _))). exact (proj1 (frame_user L A md m HM (ex_intro _ pf (ex_intro _ nf (conj Hp (conj F1 F2)))) (f + 376 + k) ltac:(lia))).
- exact (ru_pre_res _ _ _ _ _ Hpre).
Qed.
Lemma freed_bu : forall L A md m a r bf d n oq bb, sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L A m md) (a, r, bf, d, n, oq, bb) -> incl [(r, 24); (d, n); (bf, 48)] blks ->
  forall xb, In xb (map fst [(r, 24); (d, n); (bf, 48)]) -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A) /\ ptr_addr L p = xb.
Proof.
intros L A md m a r bf d n oq bb Hpre Hi xb Hin. apply in_map_iff in Hin as ((xb' & sz) & Ex & Hin). cbn [fst] in Ex. subst xb'.
destruct (bu_blocks L A m md a r bf d n oq bb Hpre xb sz Hin) as (p & Hp & Hx). exists sz, p. split; [exact (Hi _ Hin) | split; [exact Hp | exact Hx]].
Qed.
Definition zf (y : Z) : Prop :=
  (f + 208 <= y < f + 260) \/ (f + 264 <= y < f + 276) \/ (f + 312 <= y < f + 320) \/ (f + 328 <= y < f + 344) \/ (f + 384 <= y < f + 408).
Lemma ZFK : forall L A md m L2 A2 m2 freed (cell : Z -> Prop), MR L A m md -> FBLK L A -> KEEP L A m L2 A2 m2 freed cell ->
  (forall xb, In xb freed -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A) /\ ptr_addr L p = xb) ->
  (forall y, cell y -> ~ zf y) -> (forall y, zf y -> mbyte zsegs m y = Some (Z_to_bv 8 0)) -> forall y, zf y -> mbyte zsegs m2 y = Some (Z_to_bv 8 0).
Proof.
intros L A md m L2 A2 m2 freed cell HM HFB (K1 & K2 & K3) Hfr Hc Hz y Hy.
destruct (fblk_notin L A md m freed HM HFB Hfr) as (pf & nf & Hp & F1 & F2 & Nf).
refine (eq_trans _ (Hz y Hy)). replace y with (ptr_addr L pf + (y - ptr_addr L pf)) by lia.
apply (K2 pf nf _ Hp Nf); [unfold zf in Hy; lia|]. replace (ptr_addr L pf + (y - ptr_addr L pf)) with y by lia. intros Q. exact (Hc y Q Hy).
Qed.
Lemma fchain_in : forall A l A', fchain A l A' -> forall e, In e l -> In e (user_blocks A).
Proof.
intros A l A' H. induction H as [A | A p n A1 l A' Hs Hc IH]; intros e He; [destruct He|].
destruct Hs as (_ & _ & (l1 & l2 & E1 & E2)). destruct He as [<- | He].
- rewrite E1. apply in_or_app. right. left. reflexivity.
- destruct e as [q k]. exact (split_sub A A1 l1 l2 p n q k E1 E2 (IH _ He)).
Qed.
Lemma REL_map : forall L A md m l0 l2 A2, REL L A md m l0 -> fchain A l2 A2 ->
  map (fun e => (ptr_addr L0 (fst e), snd e)) l2 = map (fun e => (ptr_addr L (fst e), snd e)) l2.
Proof.
intros L A md m l0 l2 A2 (_ & R2 & R3 & _) Hfc. apply map_ext_in. intros [q k] He. cbn [fst snd].
pose proof (fchain_in A l2 A2 Hfc (q, k) He) as Hq. rewrite (R3 q k (R2 q k Hq) Hq). reflexivity.
Qed.

(* ---------- the frame the ZERO12V decode leaves ---------- *)
Variables (r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs : Z) (b : rbound).
Hypothesis Hblks : blks = [(r0, 24); (d0, n0); (bf0, 48); (r1, 24); (d1, n1); (bf1, 48); (r2, 24); (d2, n2); (bf2, 48); (rs, 72)].
Hypothesis Hnd : List.NoDup (map fst blks).
Hypothesis Hfrm0 : frm_zero (@fp_csr fx0).
Hypothesis Hret : Hoare.ret_ok (getr regs 1).
Hypothesis HC0 : HSTc L0 A0 md0 mem0 b.
Hypothesis Zf0 : forall y, zf y -> mbyte zsegs mem0 y = Some (Z_to_bv 8 0).
Hypothesis PB0 : sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L0 A0 mem0 md0) (f + 184, r0, bf0, d0, n0, 0, b).
Hypothesis PB1 : sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L0 A0 mem0 md0) (f + 192, r1, bf1, d1, n1, 0, b).
Hypothesis PB2 : sc_pre (@S_buffer_unref1 native_image_ctx rc) (HS L0 A0 mem0 md0) (f + 200, r2, bf2, d2, n2, 0, b).
Hypothesis PR0 : sc_pre (@S_refstruct_unref1 native_image_ctx rc) (HS L0 A0 mem0 md0) (f + 376, rs, 0, b).
Hypothesis BUH : s_holds API (@S_buffer_unref1 native_image_ctx rc) BU_ENTRY.
Hypothesis RUH : s_holds API (@S_refstruct_unref1 native_image_ctx rc) RU_ENTRY.
Definition rb3f (bb : rbound) (n : Z) : rbound := rb_free (rb_free (rb_free bb 24) n) 48.
Definition rb10 : rbound := rb_free (rb3f (rb3f (rb3f b n0) n1) n2) 72.
Definition Qfu (c : config) : Prop :=
  exists (fx' : FPState) regs' L' A' md' mem' l, c = mkCfg (@mkst fx' regs' (getr regs 1) mem' (seg_rom zsegs)) md' /\
    fp_kept fx0 fx' /\ regs_preserved regs regs' /\ HSTc L' A' md' mem' rb10 /\
    REL L' A' md' mem' l /\ map (fun e => (ptr_addr L0 (fst e), snd e)) l = blks /\ frame_dflt mem' f.

Theorem fu10_SR : SR zsegs (mkCfg (@mkst fx0 regs (Z_to_bv 64 FU_ENTRY) mem0 (seg_rom zsegs)) md0) Qfu.
Proof.
pose proof HC0 as (HMRe & HWFe & Hbde & HRese & SWe & HFBe & Hselfe).
destruct (mr_model B MR LAWS _ _ _ _ HMRe) as (Hh0 & Hl0 & _).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (@errno_low native_image_ctx) as EL.
pose proof (frame_low L0 A0 md0 mem0 HMRe HFBe) as FLOW.
assert (HSP : 140735332483072 + 8192 + 48 <= sp < 2 ^ 63) by lia.
assert (DFS : f + 424 <= sp - 112 \/ sp <= f) by lia.
assert (ND : forall i j : nat, (i < 10)%nat -> (j < 10)%nat -> i <> j -> nth i (map fst blks) 0 <> nth j (map fst blks) 0).
{ intros i j Hi Hj Hne E. apply Hne. apply (proj1 (List.NoDup_nth (map fst blks) 0) Hnd i j); [rewrite Hblks; cbn; lia | rewrite Hblks; cbn; lia | exact E]. }
rewrite Hblks in ND. cbn [map fst] in ND.
assert (IB0 : incl [(r0, 24); (d0, n0); (bf0, 48)] blks) by (rewrite Hblks; intros e He; cbn [In] in He |- *; tauto).
assert (IB1 : incl [(r1, 24); (d1, n1); (bf1, 48)] blks) by (rewrite Hblks; intros e He; cbn [In] in He |- *; tauto).
assert (IB2 : incl [(r2, 24); (d2, n2); (bf2, 48)] blks) by (rewrite Hblks; intros e He; cbn [In] in He |- *; tauto).
assert (IBR : incl [(rs, 72)] blks) by (rewrite Hblks; intros e He; cbn [In] in He |- *; tauto).
assert (NOF : forall xb, In xb (@nil Z) -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A0) /\ ptr_addr L0 p = xb) by (intros xb []).
assert (RAL : Hoare.ret_ok (Z_to_bv 64 FU_LOOP)) by (unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
assert (RA7 : Hoare.ret_ok (Z_to_bv 64 FU_R7)) by (unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
assert (REL0 : REL L0 A0 md0 mem0 []).
{ split; [apply fc_nil|]. split; [intros q k Hq; exact Hq|]. split; [intros q k _ _; reflexivity|]. split; [exists (m_vmmaps md0); apply with_vmmaps_self|].
  split; [intros y _ _ _ _ _; apply eqv_refl | intros q k i _ _ _ _; reflexivity]. }
(* phase 1: the prologue and av_frame_side_data_free *)
eapply SR_bind.
{ apply (@step_A native_image_ctx regs mem0 md0 fx0 (fun y => f + 264 <= y < f + 276) ltac:(intros y Hy; cbv beta in Hy; fold f in Hy |- *; lia) Hfrm0 Hh0 Hl0 Hal HSP).
  - intros y Hy. fold sp in Hy. apply SWe. unfold scratch_k. fold sp. left. lia.
  - exact Hf.
  - intros y Hy. exact (proj1 (frame_user L0 A0 md0 mem0 HMRe HFBe y Hy)).
  - intros y Hy. cbv beta in Hy. fold f in Hy. apply Zf0. unfold zf. lia.
  - exact DFS.
  - intros y Hy. exact Hy. }
intros c1 (fx1 & regs1 & mem1 & w9 & w18 & -> & HJ1).
destruct (mach_keep L0 A0 md0 mem0 b [] w9 w18 fx1 regs1 mem1 HC0 REL0 HJ1) as (HST1 & REL1 & KP1).
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST1) as (HMR1 & _ & _ & HRes1 & _ & HFB1 & _).
pose proof (TBUF L0 A0 md0 mem0 L0 A0 md0 mem1 _ _ 184 r0 bf0 d0 n0 _ _ HMRe HFBe HMR1 HFB1 KP1 NOF PB0 ltac:(lia) ltac:(lia) (fun Q => Q) (fun Q => Q) (fun Q => Q) ltac:(intros y []) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes1) as PB0a.
pose proof (TBUF L0 A0 md0 mem0 L0 A0 md0 mem1 _ _ 192 r1 bf1 d1 n1 _ _ HMRe HFBe HMR1 HFB1 KP1 NOF PB1 ltac:(lia) ltac:(lia) (fun Q => Q) (fun Q => Q) (fun Q => Q) ltac:(intros y []) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes1) as PB1a.
pose proof (TBUF L0 A0 md0 mem0 L0 A0 md0 mem1 _ _ 200 r2 bf2 d2 n2 _ _ HMRe HFBe HMR1 HFB1 KP1 NOF PB2 ltac:(lia) ltac:(lia) (fun Q => Q) (fun Q => Q) (fun Q => Q) ltac:(intros y []) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes1) as PB2a.
pose proof (TRS L0 A0 md0 mem0 L0 A0 md0 mem1 _ _ rs _ b HMRe HFBe HMR1 HFB1 KP1 NOF PR0 (fun Q => Q) ltac:(intros y []) ltac:(rewrite Hblks; cbn [In]; tauto) HRes1) as PR0a.
pose proof (ZFK L0 A0 md0 mem0 L0 A0 mem1 _ _ HMRe HFBe KP1 NOF ltac:(intros y []) Zf0) as Zf1.
pose proof HST1 as (_ & _ & _ & _ & _ & (Jf1 & _ & _ & J8_1 & _) & _ & _).
(* av_buffer_unref(&frame->buf[0]) *)
apply (rel_call (@S_buffer_unref1 native_image_ctx rc) (f + 184, r0, bf0, d0, n0, 0, b) BU_ENTRY (f + 184) [(r0, 24); (d0, n0); (bf0, 48)] (rb3f b n0) (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 184))
  BUH ltac:(cbn; lia) eq_refl ltac:(intros h y Hy; exact Hy) ltac:(intros h h' q []) IB0 ltac:(lia) ltac:(lia) L0 A0 md0 mem1 fx1 regs1 w9 w18 b [] FU_R1 FU_LOOP _ HST1 REL1
  (EXTB L0 A0 md0 mem1 184 r0 bf0 d0 n0 b HMR1 HFB1 PB0a ltac:(lia) ltac:(lia))
  (bu_blocks L0 A0 mem1 md0 (f + 184) r0 bf0 d0 n0 0 b PB0a)
  (fun m' h' v Hr => bu_res L0 A0 m' md0 (f + 184) r0 bf0 d0 n0 0 b h' v Hr) RAL).
{ intros Q' KQ. exact (frag_B md0 fx1 regs1 mem1 Jf1 Hh0 Hl0 J8_1 Q' KQ). }
intros fx2 regs2 L2 A2 md2 mem2 l2 HST2 REL2 Hmap2 Hfc2 KP2 ZC2.
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST2) as (HMR2 & _ & _ & HRes2 & _ & HFB2 & _).
pose proof (freed_bu L0 A0 md0 mem1 _ _ _ _ _ _ _ PB0a IB0) as HFR2.
pose proof (TBUF L0 A0 md0 mem1 L2 A2 md2 mem2 _ _ 192 r1 bf1 d1 n1 _ _ HMR1 HFB1 HMR2 HFB2 KP2 HFR2 PB1a ltac:(lia) ltac:(lia) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 3%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 3%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 3%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 5%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 5%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 5%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 4%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 4%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 4%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes2) as PB1b.
pose proof (TBUF L0 A0 md0 mem1 L2 A2 md2 mem2 _ _ 200 r2 bf2 d2 n2 _ _ HMR1 HFB1 HMR2 HFB2 KP2 HFR2 PB2a ltac:(lia) ltac:(lia) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes2) as PB2b.
pose proof (TRS L0 A0 md0 mem1 L2 A2 md2 mem2 _ _ rs _ _ HMR1 HFB1 HMR2 HFB2 KP2 HFR2 PR0a ltac:(intros [E|[E|[E|[]]]]; [exact (ND 0%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 1%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 2%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) HRes2) as PR0b.
pose proof (ZFK L0 A0 md0 mem1 L2 A2 mem2 _ _ HMR1 HFB1 KP2 HFR2 ltac:(intros y Hy; cbv beta in Hy; unfold zf; lia) Zf1) as Zf2.
pose proof HST2 as (_ & _ & _ & _ & _ & (Jf2 & _ & _ & J8_2 & J9_2 & J18_2 & _) & _ & _).
destruct (mr_model B MR LAWS _ _ _ _ HMR2) as (Hh2 & Hl2 & _).
(* av_buffer_unref(&frame->buf[1]) *)
apply (rel_call (@S_buffer_unref1 native_image_ctx rc) (f + 192, r1, bf1, d1, n1, 0, (rb3f b n0)) BU_ENTRY (f + 192) [(r1, 24); (d1, n1); (bf1, 48)] (rb3f (rb3f b n0) n1) (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 192))
  BUH ltac:(cbn; lia) eq_refl ltac:(intros h y Hy; exact Hy) ltac:(intros h h' q []) IB1 ltac:(lia) ltac:(lia) L2 A2 md2 mem2 fx2 regs2 (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 184)) (rb3f b n0) ([] ++ l2) FU_LOOP FU_LOOP _ HST2 REL2
  (EXTB L2 A2 md2 mem2 192 r1 bf1 d1 n1 (rb3f b n0) HMR2 HFB2 PB1b ltac:(lia) ltac:(lia))
  (bu_blocks L2 A2 mem2 md2 (f + 192) r1 bf1 d1 n1 0 (rb3f b n0) PB1b)
  (fun m' h' v Hr => bu_res L2 A2 m' md2 (f + 192) r1 bf1 d1 n1 0 (rb3f b n0) h' v Hr) RAL).
{ intros Q' KQ. exact (frag_L 1 ltac:(cbn [In]; tauto) md2 fx2 regs2 mem2 Jf2 Hh2 Hl2 J8_2 J9_2 J18_2 Q' KQ). }
intros fx3 regs3 L3 A3 md3 mem3 l3 HST3 REL3 Hmap3 Hfc3 KP3 ZC3.
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST3) as (HMR3 & _ & _ & HRes3 & _ & HFB3 & _).
pose proof (freed_bu L2 A2 md2 mem2 _ _ _ _ _ _ _ PB1b IB1) as HFR3.
pose proof (TBUF L2 A2 md2 mem2 L3 A3 md3 mem3 _ _ 200 r2 bf2 d2 n2 _ _ HMR2 HFB2 HMR3 HFB3 KP3 HFR3 PB2b ltac:(lia) ltac:(lia) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 3%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 4%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 5%nat 6%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 3%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 4%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 5%nat 8%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros [E|[E|[E|[]]]]; [exact (ND 3%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 4%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 5%nat 7%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) ltac:(rewrite Hblks; cbn [In]; tauto) HRes3) as PB2c.
pose proof (TRS L2 A2 md2 mem2 L3 A3 md3 mem3 _ _ rs _ _ HMR2 HFB2 HMR3 HFB3 KP3 HFR3 PR0b ltac:(intros [E|[E|[E|[]]]]; [exact (ND 3%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 4%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 5%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) HRes3) as PR0c.
pose proof (ZFK L2 A2 md2 mem2 L3 A3 mem3 _ _ HMR2 HFB2 KP3 HFR3 ltac:(intros y Hy; cbv beta in Hy; unfold zf; lia) Zf2) as Zf3.
pose proof HST3 as (_ & _ & _ & _ & _ & (Jf3 & _ & _ & J8_3 & J9_3 & J18_3 & _) & _ & _).
destruct (mr_model B MR LAWS _ _ _ _ HMR3) as (Hh3 & Hl3 & _).
(* av_buffer_unref(&frame->buf[2]) *)
apply (rel_call (@S_buffer_unref1 native_image_ctx rc) (f + 200, r2, bf2, d2, n2, 0, (rb3f (rb3f b n0) n1)) BU_ENTRY (f + 200) [(r2, 24); (d2, n2); (bf2, 48)] (rb3f (rb3f (rb3f b n0) n1) n2) (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 200))
  BUH ltac:(cbn; lia) eq_refl ltac:(intros h y Hy; exact Hy) ltac:(intros h h' q []) IB2 ltac:(lia) ltac:(lia) L3 A3 md3 mem3 fx3 regs3 (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 192)) (rb3f (rb3f b n0) n1) (([] ++ l2) ++ l3) FU_LOOP FU_LOOP _ HST3 REL3
  (EXTB L3 A3 md3 mem3 200 r2 bf2 d2 n2 (rb3f (rb3f b n0) n1) HMR3 HFB3 PB2c ltac:(lia) ltac:(lia))
  (bu_blocks L3 A3 mem3 md3 (f + 200) r2 bf2 d2 n2 0 (rb3f (rb3f b n0) n1) PB2c)
  (fun m' h' v Hr => bu_res L3 A3 m' md3 (f + 200) r2 bf2 d2 n2 0 (rb3f (rb3f b n0) n1) h' v Hr) RAL).
{ intros Q' KQ. exact (frag_L 2 ltac:(cbn [In]; tauto) md3 fx3 regs3 mem3 Jf3 Hh3 Hl3 J8_3 J9_3 J18_3 Q' KQ). }
intros fx4 regs4 L4 A4 md4 mem4 l4 HST4 REL4 Hmap4 Hfc4 KP4 ZC4.
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST4) as (HMR4 & _ & _ & HRes4 & _ & HFB4 & _).
pose proof (freed_bu L3 A3 md3 mem3 _ _ _ _ _ _ _ PB2c IB2) as HFR4.
pose proof (TRS L3 A3 md3 mem3 L4 A4 md4 mem4 _ _ rs _ _ HMR3 HFB3 HMR4 HFB4 KP4 HFR4 PR0c ltac:(intros [E|[E|[E|[]]]]; [exact (ND 6%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 7%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E) | exact (ND 8%nat 9%nat ltac:(lia) ltac:(lia) ltac:(lia) E)]) ltac:(intros y Hy; cbv beta in Hy; lia) ltac:(rewrite Hblks; cbn [In]; tauto) HRes4) as PR0d.
pose proof (ZFK L3 A3 md3 mem3 L4 A4 mem4 _ _ HMR3 HFB3 KP4 HFR4 ltac:(intros y Hy; cbv beta in Hy; unfold zf; lia) Zf3) as Zf4.
(* phase 2: the five NULL buffers, extended_buf, metadata, hw_frames_ctx, opaque_ref *)
pose proof HST4 as (_ & _ & _ & _ & _ & HJ4 & _ & _).
destruct (mr_model B MR LAWS _ _ _ _ HMR4) as (Hh4 & Hl4 & _).
set (zr2 := fun y : Z => (f + 208 <= y < f + 260) \/ (f + 312 <= y < f + 320) \/ (f + 328 <= y < f + 344)).
assert (ZI2 : forall y, zr2 y -> f + 184 <= y < f + 408) by (intros y Hy; unfold zr2 in Hy; lia).
assert (ZZ2 : forall y, zr2 y -> mbyte zsegs mem4 y = Some (Z_to_bv 8 0)) by (intros y Hy; apply Zf4; unfold zr2 in Hy; unfold zf; lia).
eapply SR_bind; [exact (@step_L native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS 3 ltac:(cbn [In]; tauto) ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fx4 regs4 mem4 HJ4)|]. intros cp3 (fxp3 & regsp3 & memp3 & -> & HJp3).
eapply SR_bind; [exact (@step_L native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS 4 ltac:(cbn [In]; tauto) ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fxp3 regsp3 memp3 HJp3)|]. intros cp4 (fxp4 & regsp4 & memp4 & -> & HJp4).
eapply SR_bind; [exact (@step_L native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS 5 ltac:(cbn [In]; tauto) ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fxp4 regsp4 memp4 HJp4)|]. intros cp5 (fxp5 & regsp5 & memp5 & -> & HJp5).
eapply SR_bind; [exact (@step_L native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS 6 ltac:(cbn [In]; tauto) ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fxp5 regsp5 memp5 HJp5)|]. intros cp6 (fxp6 & regsp6 & memp6 & -> & HJp6).
eapply SR_bind; [exact (@step_L native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS 7 ltac:(cbn [In]; tauto) ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fxp6 regsp6 memp6 HJp6)|]. intros cp7 (fxp7 & regsp7 & memp7 & -> & HJp7).
eapply SR_bind; [exact (@step_D native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) fxp7 regsp7 memp7 HJp7)|]. intros cq0 (fq0 & rq0 & mq0 & uq0 & vq0 & -> & Kq0).
eapply SR_bind; [exact (@step_E native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) uq0 vq0 fq0 rq0 mq0 Kq0)|]. intros cq1 (fq1 & rq1 & mq1 & uq1 & vq1 & -> & Kq1).
eapply SR_bind; [exact (@step_F native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) uq1 vq1 fq1 rq1 mq1 Kq1)|]. intros cq2 (fq2 & rq2 & mq2 & uq2 & vq2 & -> & Kq2).
eapply SR_bind; [exact (@step_G native_image_ctx regs mem4 md4 fx0 zr2 ZI2 Hh4 Hl4 Hal HSP Hf ZZ2 DFS ltac:(intros y Hy; unfold zr2; cbv beta; fold f in Hy |- *; lia) uq2 vq2 fq2 rq2 mq2 Kq2)|]. intros cq3 (fq3 & rq3 & mq3 & uq3 & vq3 & -> & Kq3).
destruct (mach_keep L4 A4 md4 mem4 _ _ uq3 vq3 fq3 rq3 mq3 (HST_core _ _ _ _ _ _ _ _ _ HST4) REL4 Kq3) as (HST5 & REL5 & KP5).
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST5) as (HMR5 & _ & _ & HRes5 & _ & HFB5 & _).
assert (NOF4 : forall xb, In xb (@nil Z) -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A4) /\ ptr_addr L4 p = xb) by (intros xb []).
pose proof (TRS L4 A4 md4 mem4 L4 A4 md4 mq3 _ _ rs _ _ HMR4 HFB4 HMR5 HFB5 KP5 NOF4 PR0d (fun Q => Q) ltac:(intros y []) ltac:(rewrite Hblks; cbn [In]; tauto) HRes5) as PR0e.
pose proof (ZFK L4 A4 md4 mem4 L4 A4 mq3 _ _ HMR4 HFB4 KP5 NOF4 ltac:(intros y []) Zf4) as Zf5.
(* av_refstruct_unref(&frame->private_ref) *)
pose proof HST5 as (_ & _ & _ & _ & _ & (Jf5 & _ & _ & J8_5 & _) & _ & _).
apply (rel_call (@S_refstruct_unref1 native_image_ctx rc) (f + 376, rs, 0, rb3f (rb3f (rb3f b n0) n1) n2) RU_ENTRY (f + 376) [(rs, 72)] rb10 (getr rq3 9) (getr rq3 18)
  RUH ltac:(cbn; lia) eq_refl ltac:(intros h y Hy; exact Hy) ltac:(intros h h' q []) IBR ltac:(lia) ltac:(lia) L4 A4 md4 mq3 fq3 rq3 uq3 vq3 _ _ FU_R6 FU_R7 _ HST5 REL5
  (EXTR L4 A4 md4 mq3 rs _ HMR5 HFB5 PR0e)
  (ru_blocks L4 A4 mq3 md4 (f + 376) rs 0 _ PR0e)
  (fun m' h' v Hr => ru_res L4 A4 m' md4 (f + 376) rs 0 _ h' v Hr) RA7).
{ intros Q' KQ. exact (frag_H md4 fq3 rq3 mq3 Jf5 Hh4 Hl4 J8_5 Q' KQ). }
intros fx6 regs6 L6 A6 md6 mem6 l6 HST6 REL6 Hmap6 Hfc6 KP6 ZC6.
pose proof (HST_core _ _ _ _ _ _ _ _ _ HST6) as HC6. pose proof HC6 as (HMR6 & HWF6 & Hbd6 & HRes6 & SW6 & HFB6 & Hself6).
assert (HFR6 : forall xb, In xb (map fst [(rs, 72)]) -> exists sz p, In (xb, sz) blks /\ In (p, sz) (user_blocks A4) /\ ptr_addr L4 p = xb).
{ intros xb Hin. cbn [map fst In] in Hin. destruct Hin as [<- | []]. destruct (ru_blocks L4 A4 mq3 md4 (f + 376) rs 0 _ PR0e rs 72 ltac:(cbn [In]; tauto)) as (p & Hp & Hx).
  exists 72, p. split; [apply IBR; cbn [In]; tauto | split; [exact Hp | exact Hx]]. }
pose proof (ZFK L4 A4 md4 mq3 L6 A6 mem6 _ _ HMR5 HFB5 KP6 HFR6 ltac:(intros y Hy; cbv beta in Hy; unfold zf; lia) Zf5) as Zf6.
(* phase 3: av_channel_layout_uninit, memset, the defaults *)
pose proof HST6 as (_ & _ & _ & _ & _ & HJ6 & _ & _).
destruct (mr_model B MR LAWS _ _ _ _ HMR6) as (Hh6 & Hl6 & _).
set (zr3 := fun y : Z => f + 384 <= y < f + 408).
assert (ZI3 : forall y, zr3 y -> f + 184 <= y < f + 408) by (intros y Hy; unfold zr3 in Hy; lia).
assert (ZZ3 : forall y, zr3 y -> mbyte zsegs mem6 y = Some (Z_to_bv 8 0)) by (intros y Hy; apply Zf6; unfold zr3 in Hy; unfold zf; lia).
eapply SR_bind; [exact (@step_I native_image_ctx regs mem6 md6 fx0 zr3 ZI3 Hh6 Hl6 Hal HSP Hf ZZ3 Hself6 DFS ltac:(intros y Hy; exact Hy) _ _ fx6 regs6 mem6 HJ6)|].
intros c7 (fx7 & regs7 & mem7 & w97 & w187 & -> & HJ7).
eapply SR_bind; [exact (@step_M native_image_ctx regs mem6 md6 fx0 Hh6 Hl6 Hal HSP Hf DFS w97 w187 fx7 regs7 mem7 HJ7)|].
intros c8 HZ8.
eapply SR_mono; [exact (@step_K native_image_ctx regs mem6 md6 fx0 Hh6 Hl6 Hret Hal HSP Hf DFS c8 HZ8)|].
intros c9 (fx9 & regs9 & mem9 & -> & Hfrm9 & Hfr9 & PR9 & Fm9 & Ws9 & DF9). fold f in Fm9, DF9. fold sp in Fm9, Ws9.
assert (RAW : forall y, 0 <= y < 2 ^ 64 -> ~ (f <= y < f + 424) -> ~ (sp - 112 <= y < sp) -> mem9 (Z_to_bv 64 y) = mem6 (Z_to_bv 64 y)).
{ intros y Hy H1 H2. apply Fm9; rewrite U64g by exact Hy; assumption. }
pose proof (frame_low L6 A6 md6 mem6 HMR6 HFB6) as FLOW6.
assert (BE : forall y, 0 <= y < alloc_ceiling -> ~ (f <= y < f + 424) -> mbyte zsegs mem9 y = mbyte zsegs mem6 y).
{ intros y Hy Hn. exact (mb_keep mem6 mem9 y (RAW y ltac:(lia) Hn ltac:(lia))). }
assert (HMR9 : MR L6 A6 mem9 md6).
{ apply (MR_after API AX L6 A6 mem6 mem9 md6 (fun y => (f <= y < f + 424) \/ (sp - 112 <= y < sp)) HMR6); [intros y; lia | | |].
  - intros xw Hx. apply Fm9; intros Q; apply Hx; [left | right]; exact Q.
  - intros y [Hy|Hy]; [exact (proj2 (frame_user L6 A6 md6 mem6 HMR6 HFB6 y Hy)) | apply (high_not_owned API L6 A6 mem6 md6 y HMR6); lia].
  - intros y [Hy|Hy] _; [exact (proj1 DF9 y Hy) | exact (Ws9 y Hy)]. }
exists fx9, regs9, L6, A6, md6, mem9, (((([] ++ l2) ++ l3) ++ l4) ++ l6).
split; [reflexivity|]. split; [split; [exact Hfrm9 | exact Hfr9]|]. split; [exact PR9|].
split.
{ split; [exact HMR9|]. split; [exact HWF6|]. split; [exact Hbd6|]. split; [exact HRes6|].
  split; [|split; [exact HFB6 | exact (proj1 (proj2 DF9))]].
  intros y Hy. destruct (Z_lt_dec y (sp - 112)) as [Ly|Gy].
  - assert (Hy0 : 0 <= y < 2 ^ 64) by (unfold scratch_k in Hy; fold sp in Hy; lia).
    exact (wr_eq mem6 mem9 y (RAW y Hy0 (fun Q => Hfs y Q Hy) ltac:(lia)) (SW6 y Hy)).
  - destruct (Z_lt_dec y sp) as [Ls|Gs]; [apply Ws9; lia|].
    assert (Hy0 : 0 <= y < 2 ^ 64) by (unfold scratch_k in Hy; fold sp in Hy; lia).
    exact (wr_eq mem6 mem9 y (RAW y Hy0 (fun Q => Hfs y Q Hy) ltac:(lia)) (SW6 y Hy)). }
split.
{ destruct REL6 as (R1 & R2 & R3 & R4 & R5 & R6). split; [exact R1|]. split; [exact R2|]. split; [exact R3|]. split; [exact R4|].
  split.
  - intros y Hy N0 Nx Nf Ns. refine (eqv_trans _ _ _ _ (R5 y Hy N0 Nx Nf Ns) _). apply eqv_w.
    assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
    apply (RAW y Hy0); [intros Q; apply Nf; left; exact Q | intros Q; apply Ns; unfold scratch_k; fold sp; left; lia].
  - intros q k i Hq0 Hq Hi Nf. pose proof (mr_blocks_range B MR LAWS L0 A0 mem0 md0 q k HMR0 Hq0) as [Q1 Q2].
    exact (eq_trans (BE (ptr_addr L0 q + i) ltac:(lia) (fun Q => Nf (or_introl Q))) (R6 q k i Hq0 Hq Hi Nf)). }
split; [|exact DF9].
rewrite !map_app. cbn [map app].
rewrite Hmap2.
rewrite (REL_map L2 A2 md2 mem2 _ l3 A3 REL2 Hfc3), Hmap3.
rewrite (REL_map L3 A3 md3 mem3 _ l4 A4 REL3 Hfc4), Hmap4.
rewrite (REL_map L4 A4 md4 mq3 _ l6 A6 REL5 Hfc6), Hmap6.
rewrite Hblks. reflexivity.
Qed.
End ff.

Hypothesis BUH : s_holds API (@S_buffer_unref1 native_image_ctx rc) BU_ENTRY.
Hypothesis RUH : s_holds API (@S_refstruct_unref1 native_image_ctx rc) RU_ENTRY.

(* the ten blocks, in the order av_frame_unref frees them *)
Definition fblks (r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs : Z) : list (Z * Z) :=
  [(r0, 24); (d0, n0); (bf0, 48); (r1, 24); (d1, n1); (bf1, 48); (r2, 24); (d2, n2); (bf2, 48); (rs, 72)].
Definition zfp (f y : Z) : Prop :=
  (f + 208 <= y < f + 260) \/ (f + 264 <= y < f + 276) \/ (f + 312 <= y < f + 320) \/ (f + 328 <= y < f + 344) \/ (f + 384 <= y < f + 408).

(* av_frame_unref(frame) on the frame the ZERO12V decode leaves: buf[0..2] hold three AVBufferRef (each the last
   reference of an AVBuffer with the default free), private_ref a RefCount object with decode_data_free, everything
   else empty.  The ten blocks are freed (ref, data, buffer per plane, then the refstruct block) and the frame is
   reset to its defaults. *)
Definition S_frame_unref10 : scontract (Z * (Z * Z * Z * Z) * (Z * Z * Z * Z) * (Z * Z * Z * Z) * Z * rbound) :=
  SC 8304 (fun x => let '(f, _, _, _, _, _) := x in [f]) (fun _ x y => let '(f, _, _, _, _, _) := x in f <= y < f + 424)
     (fun h x => let '(f, (r0, bf0, d0, n0), (r1, bf1, d1, n1), (r2, bf2, d2, n2), rs, b) := x in
        4096 <= f /\ f + 424 <= 2 ^ 47 /\
        (exists pf nf, In (pf, nf) (user_blocks (h_A h)) /\ ptr_addr (h_L h) pf <= f /\ f + 424 <= ptr_addr (h_L h) pf + nf) /\
        h8 h (f + 96) f /\ (forall y, zfp f y -> mbyte zsegs (h_mem h) y = Some (Z_to_bv 8 0)) /\
        sc_pre (@S_buffer_unref1 native_image_ctx rc) h (f + 184, r0, bf0, d0, n0, 0, b) /\ sc_pre (@S_buffer_unref1 native_image_ctx rc) h (f + 192, r1, bf1, d1, n1, 0, b) /\
        sc_pre (@S_buffer_unref1 native_image_ctx rc) h (f + 200, r2, bf2, d2, n2, 0, b) /\ sc_pre (@S_refstruct_unref1 native_image_ctx rc) h (f + 376, rs, 0, b) /\
        List.NoDup (map fst (fblks r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs)) /\
        (forall xb sz, In (xb, sz) (fblks r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs) -> f + 424 <= xb \/ xb + sz <= f))
     (fun h x h' _ => let '(f, (r0, bf0, d0, n0), (r1, bf1, d1, n1), (r2, bf2, d2, n2), rs, b) := x in
        exists l, fchain (h_A h) l (h_A h') /\
          map (fun e => (ptr_addr (h_L h) (fst e), snd e)) l = fblks r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs /\
          res_ok (h_A h') (rb10 n0 n1 n2 b) /\
          (forall q k, In (q, k) (user_blocks (h_A h')) -> In (q, k) (user_blocks (h_A h))) /\
          hframe_nl (fun y => (f <= y < f + 424) \/ exists xb sz, In (xb, sz) (fblks r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs) /\ xb <= y < xb + sz) ctxX h h' /\
          NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec.frame_dflt h' f /\ (forall i, 0 <= i < 424 -> writable_at zsegs (h_mem h') (f + i)))
     s_noexit.

Theorem av_frame_unref10_holds : s_holds API S_frame_unref10 FU_ENTRY.
Proof.
intros [fx L A regs mem md] [[[[[f0 [[[r0 bf0] d0] n0]] [[[r1 bf1] d1] n1]] [[[r2 bf2] d2] n2]] rs] b]
  ((Hfrm & Harg & Hcp) & Hfp & (Hf1 & Hf2 & HFB & Hself & Hz & PB0 & PB1 & PB2 & PR0 & Hnd & Hdj)).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp] in *.
unfold h8, fld8 in Hself. cbn [h_mem] in Hself.
assert (H10 : getr regs 10 = Z_to_bv 64 f0) by (apply (argn regs _ 0%nat f0 _ Harg eq_refl ltac:(lia)); apply bv_eq; reflexivity).
pose proof Hcp as (HMR0 & HWF0 & Hbd0 & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
pose proof YM05.alloc_ceiling_val as ACV.
assert (Ea : bv_unsigned (getr regs 10) = f0) by (rewrite H10; apply U64g; lia).
set (blks := fblks r0 bf0 d0 n0 r1 bf1 d1 n1 r2 bf2 d2 n2 rs) in *.
assert (SW0 : forall x, scratch_k B 8304 regs x -> writable_at zsegs mem x) by (intros x [Hs|Hs]; [apply Hstk; exact Hs | apply Herr; exact Hs]).
assert (Hn0 : 1 <= n0) by (cbn [sc_pre S_buffer_unref1] in PB0; tauto).
assert (Hn1 : 1 <= n1) by (cbn [sc_pre S_buffer_unref1] in PB1; tauto).
assert (Hn2 : 1 <= n2) by (cbn [sc_pre S_buffer_unref1] in PB2; tauto).
unfold f_entry, f_at. cbn [s_fx s_regs s_mem s_md].
eapply SR_mono.
{ eapply (fu10_SR regs fx L A mem md blks HMR0 Hal Hceil Hsp63 Htp).
  - rewrite Ea. lia.
  - rewrite Ea. intros y Hy. exact (Hfp y Hy).
  - rewrite Ea. intros xb sz Hin. split; [|exact (Hdj xb sz Hin)]. unfold blks, fblks in Hin. cbn [In] in Hin.
    repeat (destruct Hin as [E | Hin]; [injection E as <- <-; lia|]). destruct Hin.
  - reflexivity.
  - exact Hnd.
  - exact Hfrm.
  - exact Hret.
  - split; [exact HMR0|]. split; [exact HWF0|]. split; [exact Hbd0|]. split; [exact (bu_pre_res _ _ _ _ _ _ _ _ PB0)|]. split; [exact SW0|].
    split; [unfold FBLK; rewrite Ea; exact HFB | rewrite Ea; exact Hself].
  - intros y Hy. apply Hz. unfold zf in Hy. rewrite Ea in Hy. exact Hy.
  - rewrite Ea. exact PB0.
  - rewrite Ea. exact PB1.
  - rewrite Ea. exact PB2.
  - rewrite Ea. exact PR0.
  - exact BUH.
  - exact RUH. }
intros c (fx' & regs' & L' & A' & md' & mem' & l & -> & Hfk & PR & (HMR' & HWF' & Hbd' & HRes' & SW' & _ & _) & (R1 & R2 & R3 & R4 & R5 & R6) & Hmap & DF).
rewrite Ea in DF.
exists (FS fx' L' A' regs' mem' md'). left. split; [reflexivity|].
split; [split; [exact Hfk | split; [exact PR | exact HMR']]|].
split; [intros x Hx; exact (SW' x Hx)|].
exists (HS L' A' (view 8304 regs mem mem') md'). split; [apply view_off|].
cbn [sc_ret S_frame_unref10 h_L h_A h_mem h_md hs s_L s_A s_mem s_md].
exists l. split; [exact R1|]. split; [exact Hmap|]. split; [exact HRes'|]. split; [exact R2|].
split.
- apply view_hframe_nl; [exact HWF' | exact Hbd' | exact R3 | exact R4 | | |].
  + intros y Hy N0 _ Nx Nf Ns. apply (R5 y Hy N0 Nx); [|exact Ns]. unfold FP. rewrite Ea. exact Nf.
  + intros q k i Hq0 Hq Hi Nf _ _. apply (R6 q k i Hq0 Hq Hi). unfold FP. rewrite Ea. exact Nf.
  + intros q k Hq. cbn [hs h_L h_A s_L s_A] in Hq |- *. pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Q1 Q2]. pose proof YM05.alloc_ceiling_lt as ALT. clear - Q1 Q2 ALT. split; lia.
- assert (DF' : frame_dflt (view 8304 regs mem mem') f0).
  { apply (frame_dflt_ext mem'); [|exact DF]. intros y Hy. exact (view_out 8304 regs mem mem' y ltac:(lia) (Hfp y Hy)). }
  split; [exact (dflt_spec (HS L' A' (view 8304 regs mem mem') md') f0 ltac:(lia) DF') | intros i Hi; exact (proj1 DF' (f0 + i) ltac:(lia))].
Qed.
End d.
End NativeWorldImage.
Print Assumptions av_frame_unref10_holds.
