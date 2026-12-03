(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** av_pix_fmt_count_planes(47) (40 instructions, av_pix_fmt_desc_get inlined): the contract [FfgbSpec.S_count_planes]
    with stack bound 16, by one engine run with the descriptor av_pix_fmt_descriptors[47] taken from [IMG_RO]. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.images Require Plain.
From NativeWorld Require Import YH00 YH02 ZImage.
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtBFrame EngBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Impl0.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv FnRet.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbArith Gb2Spec Gb2Eng Gb2SpecN.
From NativeWorld.Exp Require Import FfgbRo.
From NativeWorld.ZERO12V.Codec.Lang Require Import ImgRo.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec.
Import ListNotations.
Open Scope Z_scope.

Definition CP_RET : Z := FFGB_COUNT_PLANES + 156.
Definition cptbl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments FFGB_COUNT_PLANES 40 TEmpty.
Definition cp_rl : list sv := map (fun i => match i with 0 => SLit 0 | 10 => SLit 47 | _ => SOff i 0 end)%nat (seq 0 32).
Definition cstk : YP09.region := YP09.mkRegion (Some 2%nat) (-16) 0 (-16) 0 [].
Definition cdesc : YP09.region := YP09.mkRegion None FFGB_DESC47 (FFGB_DESC47 + 112) FFGB_DESC47 FFGB_DESC47 [mkChunk FFGB_DESC47 (CImg 112)].
Definition cp_inv : bx := BX (SX (mkSST FFGB_COUNT_PLANES cp_rl frs [cstk; cdesc] None (mkFacts [] [] [])) (XS [] [])) [] [] [] 210.
Definition cpLeaves : list bx :=
  Eval vm_compute in match exploreB Plain.M.loaded_segments cptbl 300 [CP_RET] 4 cp_inv with Some l => l | None => [] end.
Definition Lcp : bx := nth 0 cpLeaves cp_inv.

Lemma cp_rl_ok : forall regs fr xs, getr regs 10%bv = Z_to_bv 64 47 -> regs_ok (h_env regs fr xs) cp_rl regs.
Proof.
intros regs fr xs H10 r. destruct (reg_cases r) as (m & Hlt & ->).
do 32 (destruct m as [|m]; [
  lazymatch goal with |- getr ?rr ?r = _ =>
    let v := eval vm_compute in (sr_get cp_rl r) in change (getr rr r = sv_denot (h_env regs fr xs) v) end;
  first [ reflexivity | rewrite denot_off0; reflexivity
        | cbn [sv_denot]; replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : bv 5) by (apply bv_eq; reflexivity); exact H10 ] |]).
lia.
Qed.
Lemma zdec_c : forall lo a hi, lo <= a < hi \/ ~ (lo <= a < hi).
Proof. intros. lia. Qed.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation ztbl := NativeWorld.ZImage.ztbl (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).

Lemma cptbl_def : cptbl = build_table Plain.M.loaded_segments FFGB_COUNT_PLANES 40 TEmpty.
Proof. vm_compute. reflexivity. Qed.
Lemma cptbl_in_z : forallb (fun k => match clookup cptbl (FFGB_COUNT_PLANES + 4 * Z.of_nat k), clookup ztbl (FFGB_COUNT_PLANES + 4 * Z.of_nat k) with
  | Some a, Some b => Z.eqb a b | None, _ => true | _, _ => false end) (seq 0 40) = true.
Proof. vm_compute. reflexivity. Qed.
Lemma cptbl_ok_z : table_ok zsegs cptbl.
Proof.
intros q w H. apply NativeWorld.ZImage.ztbl_ok.
pose proof H as H0. rewrite cptbl_def in H0.
destruct (build_table_keys Plain.M.loaded_segments 40 FFGB_COUNT_PLANES TEmpty q w ltac:(unfold FFGB_COUNT_PLANES; lia) H0) as [H1|(k & Hk & ->)].
- unfold clookup in H1. destruct (0 <=? q); [destruct (ckey q); cbn in H1; discriminate | discriminate].
- pose proof cptbl_in_z as C. rewrite forallb_forall in C. specialize (C k (proj2 (in_seq 40 0 k) ltac:(lia))).
  rewrite H in C. destruct (clookup ztbl (FFGB_COUNT_PLANES + 4 * Z.of_nat k)) as [b|]; [|discriminate].
  apply Z.eqb_eq in C. subst. reflexivity.
Qed.
Lemma cpE_eq : exploreB zsegs cptbl 300 [CP_RET] 4 cp_inv = Some [Lcp].
Proof. vm_compute. reflexivity. Qed.
Lemma U64c : forall a, 0 <= a < 2 ^ 64 -> bv_unsigned (Z_to_bv 64 a) = a.
Proof. intros a Ha. rewrite Z_to_bv_unsigned. apply bv_wrap_small. unfold bv_modulus; cbn; lia. Qed.
Lemma img_some_c : forall i, 0 <= i < 112 -> img_byte zsegs (FFGB_DESC47 + i) <> None.
Proof.
assert (C : forallb (fun k => match img_byte zsegs (FFGB_DESC47 + Z.of_nat k) with Some _ => true | None => false end) (seq 0 112) = true)
  by (vm_compute; reflexivity).
intros i Hi. rewrite forallb_forall in C. specialize (C (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in C by lia.
destruct (img_byte zsegs (FFGB_DESC47 + i)); [discriminate | discriminate C].
Qed.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.

Theorem count_planes_holds : s_holds API (S_count_planes 16) FFGB_COUNT_PLANES.
Proof.
intros [fx L A regs mem md] fmt ((Hfrm & Harg & Hcp) & Hfp & Hpre).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_count_planes] in Hfrm, Harg, Hcp, Hfp, Hpre |- *.
destruct Hpre as (-> & Hro).
assert (Img : ro_same (HS L A mem md) FFGB_DESC47 112) by (apply (img_ro_get FFGB_RO _ FFGB_DESC47 112 Hro); left; reflexivity).
destruct Hcp as (HMR & HWF & Hbd & Hret & Hsp16 & Hceil & Hsp63 & Hstkw & Htp & Herr & _).
pose proof YM05.alloc_ceiling_val as ACV.
set (sp := spZ regs) in *.
pose proof (bv_unsigned_in_range 64 (getr regs 2)) as Rsp. change (bv_modulus 64) with (2 ^ 64) in Rsp. fold (spZ regs) sp in Rsp.
assert (G10 : getr regs 10%bv = Z_to_bv 64 47) by exact (Harg 0%nat 47 eq_refl ltac:(lia)).
set (E0 := h_env regs fp_regs (fun _ => Z_to_bv 64 0)).
assert (B2 : base_val E0 (Some 2%nat) = sp) by (cbn [base_val]; unfold E0; rewrite h_ew_r by lia; reflexivity).
set (s0 := FS fx L A regs mem md).
set (W := fun _ : Z => False).
assert (Wdec : forall a, W a \/ ~ W a) by (intros a; right; intros []).
assert (Wrange : forall a, scratch_k B 16 (s_regs s0) a \/ W a -> 0 <= a < 2 ^ 64)
  by (intros a [Ha|[]]; unfold scratch_k in Ha; change (s_regs s0) with regs in Ha; fold sp in Ha; destruct ERRNO_LOW; lia).
set (Ex := fun (_ : layout) (_ : astate) (_ : Z) => False).
set (ms0 := @mkst fx regs (Z_to_bv 64 FFGB_COUNT_PLANES) mem (seg_rom zsegs)).
assert (HFI0 : FI API s0 E0 210 16 W Ex L A md E0 cp_inv ms0).
{ split; [|split; [apply env_agree_refl|split; [exact HMR|split; [|split; [|split]]]]].
  - split; [split|].
    + unfold st_okF. cbn [cp_inv bss bx_e sx_ss ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts resv_denot].
      rewrite frs_h. split; [apply h_fregs_ok|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
      split; [exact Hfrm|]. split; [reflexivity|]. split; [apply cp_rl_ok; exact G10|]. split.
      * split; [reflexivity|]. split.
        -- constructor; [|constructor; [|constructor]]; unfold region_ok; cbn [cstk cdesc r_base r_lo r_hi r_wlo r_whi r_chunks].
           ++ rewrite B2. split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hstkw; lia | constructor].
           ++ cbn [base_val]. split; [unfold FFGB_DESC47; lia|]. split; [unfold FFGB_DESC47; lia|]. split; [intros o Ho; lia|].
              constructor; [|constructor].
              intros i Hi. cbn [c_len c_val cv_len c_off] in Hi |- *. cbn [cbyte]. rewrite Z.add_0_l.
              pose proof (Img i Hi) as Q. pose proof (img_some_c i Hi) as S.
              destruct (img_byte zsegs (FFGB_DESC47 + i)) as [b|] eqn:Eb; [|contradiction].
              exists b. split; [reflexivity|]. cbn [hs h_mem] in Q. exact Q.
        -- cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [cstk cdesc r_base r_lo r_hi]. rewrite B2. cbn [base_val].
           unfold FFGB_DESC47. repeat split; lia.
      * split; [exact I|]. split; exact I.
    + split; [constructor|]. split; [constructor|]. split; [constructor|]. intros i j x y _ Hi. destruct i; discriminate.
    + split; [constructor|]. split; constructor.
  - intros a _ _ _ _. cbn. split; [reflexivity | tauto].
  - intros x Hx. unfold scratch_k in Hx. change (s_regs s0) with regs in Hx. fold sp in Hx. destruct Hx as [Hx|Hx]; [apply Hstkw; exact Hx | apply Herr; exact Hx].
  - intros x [].
  - split; [exact Hfrm | intros r; reflexivity]. }
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh0 & Hlz & _).
change (SR zsegs (mkCfg ms0 md) (fc_out (to_fc API (S_count_planes 16)) s0 47)).
assert (SK : skB cp_inv = [(Some 2%nat, -16, 0, -16, 0); (None, FFGB_DESC47, FFGB_DESC47 + 112, FFGB_DESC47, FFGB_DESC47)]) by (vm_compute; reflexivity).
apply (FI_seg API AX cptbl cptbl_ok_z s0 E0 210 16 W Ex Wdec Wrange L A md E0 cp_inv ms0 Lcp 300 [CP_RET] 4 _ HFI0 cpE_eq
  ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(vm_compute; lia) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
- intros a (b & lo & hi & wl & wh & Ht & Ha). rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[]]]; injection Hq as <- <- <- <- <-; rewrite ?B2 in Ha; cbn [base_val] in Ha;
    first [lia | left; unfold scratch_k; change (s_regs s0) with regs; fold sp; left; lia].
- intros a (b & lo & hi & wl & wh & Ht & Ha). right. rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[]]]; injection Hq as <- <- <- <- <-; rewrite ?B2 in Ha; cbn [base_val] in Ha; intros Ho; try lia.
  pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho). lia.
- exact Hh0.
- exact Hlz.
- intros E1 ms1 HFI1 HA1.
  assert (EA : forall n, (n < 210)%nat -> ew E1 n = ew E0 n) by exact (proj1 HA1).
  apply (FI_ret API cptbl cptbl_ok_z s0 E0 210 16 W Ex L A md E1 Lcp ms1 _ HFI1 ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
  + replace (sr_get (ss_regs (bss Lcp)) 1%bv) with (SOff 1 0) by (vm_compute; reflexivity).
    rewrite denot_off0, EA by lia. unfold E0. rewrite h_ew_r by lia. reflexivity.
  + exact Hret.
  + intros r Hr. unfold callee_saved in Hr.
    assert (Hn : exists n : nat, r = Z.of_nat n /\ (n < 32)%nat) by (exists (Z.to_nat r); lia).
    destruct Hn as (n & -> & Hn).
    assert (Hv : sr_get (ss_regs (bss Lcp)) (Z_to_bv 5 (Z.of_nat n)) = SOff n 0).
    { assert (Hc : n = 2%nat \/ n = 3%nat \/ n = 4%nat \/ n = 8%nat \/ n = 9%nat \/ (18 <= n <= 27)%nat) by lia.
      destruct Hc as [->|[->|[->|[->|[->|Hc]]]]]; try (vm_compute; reflexivity).
      do 18 (destruct n as [|n]; [lia|]). do 10 (destruct n as [|n]; [vm_compute; reflexivity|]). lia. }
    rewrite Hv, denot_off0, EA by lia. unfold E0. apply h_ew_r. exact Hn.
  + exact Hh0.
  + exact Hlz.
  + intros s' SL SA Smd Smem Sregs Hstd Hscr HW Hout.
    pose proof HFI1 as (HS1 & _).
    pose proof HS1 as ((HF1 & _) & _).
    pose proof (st_okF_regs_ok zsegs E1 _ ms1 HF1) as R1.
    set (memF := ms_mem ms1) in *.
    set (eA := errno_addr B).
    set (h' := HS L A (mmerge (sp - 16) sp mem (mmerge eA (eA + 4) mem memF)) md).
    exists s'. left. split; [reflexivity|].
    split; [exact Hstd|]. split; [exact Hscr|].
    exists h'. split.
    * split; [rewrite SL; reflexivity|]. split; [rewrite SA; reflexivity|]. split; [rewrite Smd; reflexivity|].
      intros a Ha Hn. unfold scratch_k in Hn. cbn [s_regs s0 sc_stk S_count_planes] in Hn. fold sp in Hn.
      assert (Q : mmerge (sp - 16) sp mem (mmerge eA (eA + 4) mem memF) (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
      { rewrite mmerge_out by (rewrite U64c by exact Ha; lia). apply mmerge_out. rewrite U64c by exact Ha. unfold eA. lia. }
      rewrite Smem. destruct (mb_eq' memF _ a Q) as [Q1 Q2]. cbn [h_mem h']. split; [exact Q1 | tauto].
    * cbn [sc_ret S_count_planes]. split.
      -- rewrite Sregs. rewrite (R1 10%bv). replace (sr_get (ss_regs (sx_ss (bx_e Lcp))) 10%bv) with (SLit 3) by (vm_compute; reflexivity).
         reflexivity.
      -- split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. cbn [h_mem h' hs s0 s_mem].
         intros a Ha _. destruct (zdec_c (sp - 16) a sp) as [Wq|Wq].
         { apply mb_eq'. apply mmerge_in. rewrite U64c by exact Ha. exact Wq. }
         destruct (zdec_c eA a (eA + 4)) as [Er|Er].
         { apply mb_eq'. rewrite mmerge_out by (rewrite U64c by exact Ha; exact Wq). apply mmerge_in. rewrite U64c by exact Ha. exact Er. }
         assert (Q : mmerge (sp - 16) sp mem (mmerge eA (eA + 4) mem memF) (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
         { rewrite mmerge_out by (rewrite U64c by exact Ha; exact Wq). apply mmerge_out. rewrite U64c by exact Ha. exact Er. }
         destruct (mb_eq' memF _ _ Q) as [Q1 Q2].
         destruct (Hout a Ha ltac:(unfold scratch_k; change (s_regs s0) with regs; fold sp; unfold eA in Er; lia) (fun q => q) ltac:(unfold Ex; tauto)) as [Q3 Q4].
         rewrite Smem in Q3, Q4. cbn [s_mem s0] in Q3, Q4. split; [congruence|]. rewrite Q4. exact Q2.
Qed.
End c.
End NativeWorldImage.
Print Assumptions count_planes_holds.
