(* Experiment 16: av_freep as a contract. *)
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
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp FreeCall.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).
Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis FRH2 : s_holds API (@S_free2 native_image_ctx rc) (ms_free B).

(* av_freep(a) with *a = v, the live block (p, n) at v: the block is freed and *a := NULL. *)
Definition S_freep : scontract (Z * Z * Z * rbound) :=
  SC ALLOC_STACK (fun x => let '(a, _, _, _) := x in [a]) (fun _ x y => let '(a, _, _, _) := x in a <= y < a + 8)
     (fun h x => let '(a, v, n, b) := x in
        4096 <= a <= 2 ^ 47 /\ 1 <= n /\ (exists p, In (p, n) (user_blocks (h_A h)) /\ ptr_addr (h_L h) p = v) /\
        h8 h a v /\ (forall k, 0 <= k < 8 -> writable_at zsegs (h_mem h) (a + k)) /\ cell_in h a /\
        (a + 8 <= v \/ v + n <= a) /\ res_ok (h_A h) b)
     (fun h x h' _ => let '(a, v, n, b) := x in exists p l1 l2,
        user_blocks (h_A h) = l1 ++ (p, n) :: l2 /\ user_blocks (h_A h') = l1 ++ l2 /\ ptr_addr (h_L h) p = v /\
        res_ok (h_A h') (rb_free b n) /\ fstep (h_A h) p n (h_A h') /\
        hframe_nl (fun y => (a <= y < a + 8) \/ (v <= y < v + n)) (fun _ => False) h h' /\ h8 h' a 0)
     s_noexit.

Theorem av_freep_holds : s_holds API S_freep FP_ENTRY.
Proof.
intros [fx L A regs mem md] [[[a v] n] b] ((Hfrm & Harg & Hcp) & Hfp & (Ha & Hn0 & (p & Hin & Hpa) & Ca & Wc & Hcell & Dv & HR)).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_freep] in *.
unfold h8, fld8 in Ca. cbn [h_mem] in Ca.
unfold cell_in in Hcell. cbn [hs h_L h_A s_L s_A] in Hcell.
assert (H10 : getr regs 10 = Z_to_bv 64 a) by (apply (argn regs _ 0%nat a _ Harg eq_refl ltac:(lia)); apply bv_eq; reflexivity).
pose proof Hcp as (HMR0 & HWF0 & Hbd0 & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
destruct (mr_model B MR LAWS _ _ _ _ HMR0) as (Hh & Hlz & _).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (@errno_low native_image_ctx) as EL.
pose proof (mr_blocks_range B MR LAWS L A mem md p n HMR0 Hin) as [Rv1 Rv2]. rewrite Hpa in Rv1, Rv2.
pose proof (mr_blocks_aligned B MR LAWS L A mem md p n HMR0 Hin) as Hv16. rewrite Hpa in Hv16.
assert (Hini : st_init_done A = true) by exact (init_done_of_block A (p, n) HWF0 Hin).
assert (Ea : bv_unsigned (getr regs 10) = a) by (rewrite H10; apply U64g; lia).
set (sp := spZ regs) in *.
assert (Ncell : forall y, a <= y < a + 8 -> ~ owned B L A y).
{ intros y Hy. destruct Hcell as [Hc|(q & k & Hq & Q1 & Q2)]; [apply (high_not_owned API L A mem md y HMR0); lia|].
  destruct (mr_blocks B MR LAWS L A mem md q k (y - ptr_addr L q) HMR0 Hq ltac:(lia)) as (_ & _ & _ & Hno).
  replace (ptr_addr L q + (y - ptr_addr L q)) with y in Hno by lia. exact Hno. }
unfold f_entry, f_at. cbn [s_fx s_regs s_mem s_md].
eapply SR_bind.
{ apply (@fp_SR native_image_ctx fx regs mem md v Hfrm Hh Hlz).
  - rewrite Ea. exact Ha.
  - lia.
  - exact Hv16.
  - rewrite Ea. intros y Hy. replace y with (a + (y - a)) by lia. apply Wc. lia.
  - rewrite Ea. exact Ca. }
intros c2 (fx2 & regs2 & mem2 & -> & Hfrm2 & Hfx2 & G2_1 & G2_2 & G2_8 & G2_9 & G2_10 & GC2 & Fm2 & Wc2 & Zc2).
rewrite Ea in Fm2, Wc2, Zc2.
assert (E12 : forall y, 0 <= y < 2 ^ 64 -> ~ (a <= y < a + 8) -> eqv mem mem2 y) by (intros y Hy Hn'; apply eqv_w; apply Fm2; rewrite U64g by lia; exact Hn').
assert (SP2 : spZ regs2 = sp) by (unfold spZ; rewrite G2_2; reflexivity).
assert (PR2 : regs_preserved regs regs2) by exact (pres_intro regs regs2 G2_2 G2_8 G2_9 GC2).
assert (HMR2 : MR L A mem2 md).
{ apply (MR_after API AX L A mem mem2 md (fun y => a <= y < a + 8) HMR0); [intros y; lia | exact Fm2 | exact Ncell | intros y Hs _; apply Wc2; exact Hs]. }
assert (Hcp2 : call_pre_k B MR ALLOC_STACK L A regs2 mem2 md).
{ apply (next_pre API ALLOC_STACK L A regs2 mem2 md HMR2 HWF0 Hbd0 Hini).
  - rewrite G2_1. exact Hret.
  - rewrite SP2. exact Hal.
  - rewrite SP2. exact Hceil.
  - rewrite SP2. exact Hsp63.
  - intros x Hx. assert (Hs0 : scratch_k B ALLOC_STACK regs x) by (unfold scratch_k in Hx |- *; rewrite SP2 in Hx; exact Hx).
    assert (Nc : ~ (a <= x < a + 8)) by (intros Q; exact (Hfp x Q Hs0)).
    assert (Hx0 : 0 <= x < 2 ^ 64) by (unfold scratch_k in Hs0; fold sp in Hs0; unfold ALLOC_STACK in *; lia).
    apply (proj1 (proj2 (E12 x Hx0 Nc))). destruct Hs0 as [Hs|Hs]; [apply Hstk; exact Hs | apply Herr; exact Hs].
  - exact (eq_trans (GC2 4%nat ltac:(cbn; tauto)) Htp). }
change (mkCfg (@mkst fx2 regs2 (Z_to_bv 64 (ms_free B)) mem2 (seg_rom zsegs)) md) with (f_entry (ms_free B) (FS fx2 L A regs2 mem2 md)).
apply (free_call API AX (ms_free B) FRH2 fx2 L A regs2 mem2 md v n b _ Hfrm2 G2_10 Hcp2 (ex_intro _ p (conj Hin Hpa)) HR).
intros fx3 L3 A3 regs3 mem3 md3 p1 l1 l2 Hfk3 PRS3 HMR3 HWF3 Hbd3 E1 E2 Hpa1 HR3 Hfs1 Hadr1 Hvm1 H23 B23 S3.
apply SR_ret.
assert (NS2 : forall y, ~ scratch_k B ALLOC_STACK regs y -> ~ scratch_k B ALLOC_STACK regs2 y).
{ intros y Hn' Hs. apply Hn'. unfold scratch_k in Hs |- *. rewrite SP2 in Hs. exact Hs. }
exists (FS fx3 L3 A3 regs3 mem3 md3). left. split; [unfold f_at; cbn [s_regs]; rewrite G2_1; reflexivity|].
split; [split; [split|split; [|exact HMR3]]|].
{ exact (proj1 Hfk3). }
{ intros q. cbn [s_fx]. exact (eq_trans (proj2 Hfk3 q) (Hfx2 q)). }
{ intros k Hk. exact (eq_trans (PRS3 k Hk) (PR2 k Hk)). }
split.
{ intros x Hx. cbn [s_regs s_mem sc_stk S_freep] in Hx |- *. apply S3. unfold scratch_k in Hx |- *. rewrite SP2. exact Hx. }
exists (HS L3 A3 (view ALLOC_STACK regs mem mem3) md3). split; [apply view_off|].
cbn [h_L h_A h_mem h_md hs s_L s_A s_mem s_md s_regs sc_ret S_freep].
exists p1, l1, l2.
split; [exact E1|]. split; [exact E2|]. split; [exact Hpa1|]. split; [exact HR3|]. split; [exact Hfs1|].
assert (Hfp' : forall y, a <= y < a + 8 -> ~ scratch_k B ALLOC_STACK regs y) by (intros y Hy; exact (Hfp y Hy)).
split.
- apply view_hframe_nl; [exact HWF3 | exact Hbd3 | exact Hadr1 | exact Hvm1 | | |].
  + intros y Hy N1 N3 _ Nfp Ns.
    assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
    exact (eqv_trans _ _ _ _ (E12 y Hy0 (fun Q => Nfp (or_introl Q))) (H23 y Hy N1 N3 (NS2 y Ns) (fun Q => Nfp (or_intror Q)))).
  + intros q k i Hq Hq3 Hi Nfp Ns Hrng.
    exact (eq_trans (B23 q k i Hq Hq3 Hi) (proj1 (E12 (ptr_addr L q + i) Hrng (fun Q => Nfp (or_introl Q))))).
  + intros q k Hq. cbn [s_L s_A] in Hq |- *. pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Rq1 Rq2].
    pose proof YM05.alloc_ceiling_lt as ALT. clear - Rq1 Rq2 ALT. split; lia.
- unfold h8, fld8. cbn [h_mem]. intros k Hk. rewrite le_byte0.
  assert (Hk8 : 0 <= Z.of_nat k < 8) by lia.
  assert (Hns : ~ scratch_k B ALLOC_STACK regs (a + Z.of_nat k)) by (apply Hfp'; lia).
  refine (eq_trans (proj1 (view_out ALLOC_STACK regs mem mem3 (a + Z.of_nat k) ltac:(lia) Hns)) _).
  refine (eq_trans _ (Zc2 (Z.of_nat k) Hk8)).
  destruct Hcell as [Hc|(q & kq & Hq & Q1 & Q2)].
  + assert (Hc' : alloc_ceiling <= a + Z.of_nat k < 2 ^ 64) by lia.
    assert (No1 : ~ owned B L A (a + Z.of_nat k)) by (apply (high_not_owned API L A mem md (a + Z.of_nat k) HMR0); clear - Hc'; lia).
    assert (No3 : ~ owned B L3 A3 (a + Z.of_nat k)) by (apply (high_not_owned API L3 A3 mem3 md3 (a + Z.of_nat k) HMR3); clear - Hc'; lia).
    exact (proj1 (H23 (a + Z.of_nat k) (or_introl Hc') No1 No3 (NS2 _ Hns) ltac:(clear - Hc' Rv2; lia))).
  + assert (Hq3 : In (q, kq) (user_blocks A3)).
    { apply (split_keep L A A3 l1 l2 p1 n v q kq E1 E2 Hpa1 Hq). intros Eq.
      assert (Ne : (q, kq) <> (p, n)) by (intros Eq2; injection Eq2 as -> ->; rewrite Hpa in Q1, Q2; lia).
      pose proof (blk_disj API L A mem md p n q kq HMR0 Hin Hq Ne) as K1. rewrite Hpa, Eq in K1. lia. }
    replace (a + Z.of_nat k) with (ptr_addr L q + (a + Z.of_nat k - ptr_addr L q)) by lia.
    exact (B23 q kq (a + Z.of_nat k - ptr_addr L q) Hq Hq3 ltac:(lia)).
Qed.
End d.
End NativeWorldImage.
Print Assumptions av_freep_holds.
