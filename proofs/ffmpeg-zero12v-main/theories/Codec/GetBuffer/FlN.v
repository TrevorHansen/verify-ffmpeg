(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** av_image_fill_linesizes(linesizes, 47, w') (82 instructions at the av_image_fill_linesizes symbol, with
    av_pix_fmt_desc_get in the code table) as the corrected contract [Gb2SpecN.S_fill_linesizes_n], stack bound 64,
    by one engine run, in the shape of [FpsN]: the descriptor is an image-backed region; the six range tests of the
    two per-plane loops (max step, INT_MAX / width, the product's sign) are entry facts, checked for every aligned
    width w' in [16, 16384] by computation over the 1024 values ([ZdenW.forall_range]); the run has a single leaf,
    the return with 0; [FnInv.FI] carries the frame to [FnRet.FI_ret].  Writes: the 64-byte frame and the 16
    linesize bytes. *)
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
From Exp Require Import StepX LoopCov LoopX ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtBFrame EngBase ZdenBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Impl0.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv FnRet.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbArith Gb2Spec Gb2Eng Gb2SpecN ZdenW.
Import ListNotations.
Open Scope Z_scope.

Definition FL_RET : Z := FILL_LINESIZES + 324.
Definition fltbl : ctable := Eval vm_compute in
  build_table Plain.M.loaded_segments CA_av_image_fill_linesizes 82 (build_table Plain.M.loaded_segments CA_av_pix_fmt_desc_get 10 TEmpty).
Definition fp_rl : list sv := map (fun i => match i with 0 => SLit 0 | 11 => SLit 47 | _ => SOff i 0 end)%nat (seq 0 32).
Definition lstk : YP09.region := YP09.mkRegion (Some 2%nat) (-64) 0 (-64) 0 [].
Definition lpl : YP09.region := YP09.mkRegion (Some 10%nat) 0 16 0 16 [].
Definition ldesc : YP09.region := YP09.mkRegion None CA_pixdesc_yuv422p16 (CA_pixdesc_yuv422p16 + 112) CA_pixdesc_yuv422p16 CA_pixdesc_yuv422p16
  [mkChunk CA_pixdesc_yuv422p16 (CImg 112)].
Definition nw (k : Z) : sv := SAlu ALU_SUB (SLit 0) (SAluw ALU_SRA (SAlu ALU_SUB (SLit 0) (SOff 12 0)) (SLit k)).
Definition IMX : Z := 18446744071562067967.   (* INT_MAX, sign-extended through the high word *)
Definition fl_conds : list acond :=
  [mkAC BC_GE (SMdw M_MUL (SLit 0) (nw 0)) (SLit 0); mkAC BC_GE (SMdw M_DIV (SLit IMX) (nw 0)) (SLit 0);
   mkAC BC_GE (SMdw M_MUL (SLit 2) (nw 1)) (SLit 0); mkAC BC_GE (SMdw M_DIV (SLit IMX) (nw 1)) (SLit 2);
   mkAC BC_GE (SMdw M_MUL (SLit 2) (nw 0)) (SLit 0); mkAC BC_GE (SMdw M_DIV (SLit IMX) (nw 0)) (SLit 2)].
Definition fl_facts : facts := mkFacts [(12%nat, mkAF 16 16384 4)] fl_conds [].
Definition fl_inv : bx := BX (SX (mkSST FILL_LINESIZES fp_rl frs [lstk; lpl; ldesc] None fl_facts) (XS [] [])) [] [] [] 210.
Definition flLeaves : list bx :=
  Eval vm_compute in match exploreB Plain.M.loaded_segments fltbl 400 [FL_RET] 8 fl_inv with Some l => l | None => [] end.
Definition Lfl : bx := nth 0 flLeaves fl_inv.

(* every aligned width passes the six tests, and the three stored values are 2 w', w', 0 *)
Definition fl_check (w : Z) : bool :=
  forallb (cond_check w) fl_conds &&
  Z.eqb (evz w (SMdw M_MUL (SLit 2) (nw 0))) (2 * w) && Z.eqb (evz w (SMdw M_MUL (SLit 2) (nw 1))) w &&
  Z.eqb (evz w (SMdw M_MUL (SLit 0) (nw 0))) 0.
Lemma fl_check_all : forallb (fun i => fl_check (16 * Z.of_nat i)) (seq 1 1024) = true.
Proof. vm_compute. reflexivity. Qed.
Lemma fl_check_ok : forall w, 16 <= w <= 16384 -> w mod 16 = 0 -> fl_check w = true.
Proof. intros w Hw Hm. apply (forall_range fl_check 16 1024 w fl_check_all); [lia | cbn; lia | exact Hm]. Qed.

Lemma fp_rl_ok : forall regs fr xs, getr regs 11%bv = Z_to_bv 64 47 -> regs_ok (h_env regs fr xs) fp_rl regs.
Proof.
intros regs fr xs H11 r. destruct (reg_cases r) as (m & Hlt & ->).
do 32 (destruct m as [|m]; [
  lazymatch goal with |- getr ?rr ?r = _ =>
    let v := eval vm_compute in (sr_get fp_rl r) in change (getr rr r = sv_denot (h_env regs fr xs) v) end;
  first [ reflexivity | rewrite denot_off0; reflexivity
        | cbn [sv_denot]; replace (Z_to_bv 5 (Z.of_nat 11)) with (11%bv : bv 5) by (apply bv_eq; reflexivity); exact H11 ] |]).
lia.
Qed.

Lemma zdec_f : forall lo a hi, lo <= a < hi \/ ~ (lo <= a < hi).
Proof. intros. lia. Qed.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation ztbl := NativeWorld.ZImage.ztbl (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).

Lemma fltbl_def : fltbl = build_table Plain.M.loaded_segments CA_av_image_fill_linesizes 82
  (build_table Plain.M.loaded_segments CA_av_pix_fmt_desc_get 10 TEmpty).
Proof. vm_compute. reflexivity. Qed.
Lemma fltbl_in_z : forallb (fun q => match clookup fltbl q, clookup ztbl q with
  | Some a, Some b => Z.eqb a b | None, _ => true | _, _ => false end)
  (map (fun k => CA_av_image_fill_linesizes + 4 * Z.of_nat k) (seq 0 82) ++ map (fun k => CA_av_pix_fmt_desc_get + 4 * Z.of_nat k) (seq 0 10)) = true.
Proof. vm_compute. reflexivity. Qed.
Lemma fltbl_ok_z : table_ok zsegs fltbl.
Proof.
intros q w H. apply NativeWorld.ZImage.ztbl_ok.
assert (Hq : In q (map (fun k => CA_av_image_fill_linesizes + 4 * Z.of_nat k) (seq 0 82) ++ map (fun k => CA_av_pix_fmt_desc_get + 4 * Z.of_nat k) (seq 0 10))).
{ pose proof H as H0. rewrite fltbl_def in H0.
  destruct (build_table_keys Plain.M.loaded_segments 82 CA_av_image_fill_linesizes _ q w ltac:(lia) H0) as [H1|(k & Hk & ->)].
  - destruct (build_table_keys Plain.M.loaded_segments 10 CA_av_pix_fmt_desc_get TEmpty q w ltac:(lia) H1) as [H2|(k & Hk & ->)].
    + unfold clookup in H2. destruct (0 <=? q); [destruct (ckey q); cbn in H2; discriminate | discriminate].
    + apply in_or_app. right. apply in_map_iff. exists k. split; [reflexivity | apply in_seq; lia].
  - apply in_or_app. left. apply in_map_iff. exists k. split; [reflexivity | apply in_seq; lia]. }
pose proof fltbl_in_z as C. rewrite forallb_forall in C. specialize (C q Hq).
rewrite H in C. destruct (clookup ztbl q) as [b|]; [|discriminate]. apply Z.eqb_eq in C. subst. reflexivity.
Qed.
Lemma flE_eq : exploreB zsegs fltbl 400 [FL_RET] 8 fl_inv = Some [Lfl].
Proof. vm_compute. reflexivity. Qed.

Lemma U64f : forall a, 0 <= a < 2 ^ 64 -> bv_unsigned (Z_to_bv 64 a) = a.
Proof. intros a Ha. rewrite Z_to_bv_unsigned. apply bv_wrap_small. unfold bv_modulus; cbn; lia. Qed.
Lemma img_some : forall i, 0 <= i < 112 -> img_byte zsegs (CA_pixdesc_yuv422p16 + i) <> None.
Proof.
assert (C : forallb (fun k => match img_byte zsegs (CA_pixdesc_yuv422p16 + Z.of_nat k) with Some _ => true | None => false end) (seq 0 112) = true)
  by (vm_compute; reflexivity).
intros i Hi. rewrite forallb_forall in C. specialize (C (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in C by lia.
destruct (img_byte zsegs (CA_pixdesc_yuv422p16 + i)); [discriminate | discriminate C].
Qed.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.

Theorem fl_n_holds : s_holds API (S_fill_linesizes_n PIXDESC47 64) FILL_LINESIZES.
Proof.
intros [fx L A regs mem md] [[pl fmt] w] ((Hfrm & Harg & Hcp) & Hfp & Hpre).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_fill_linesizes_n] in Hfrm, Harg, Hcp, Hfp, Hpre |- *.
destruct Hpre as (-> & Hw & Hw16 & Wpl & Hpl0 & Hpl1 & Npl & Img & Dld).
unfold PIXDESC47 in *.
pose proof (fl_check_ok w Hw Hw16) as CK. unfold fl_check in CK.
apply andb_prop in CK as [CK V3]. apply andb_prop in CK as [CK V2]. apply andb_prop in CK as [CC V1].
apply Z.eqb_eq in V1, V2, V3.
destruct Hcp as (HMR & HWF & Hbd & Hret & Hsp16 & Hceil & Hsp63 & Hstkw & Htp & Herr & _).
pose proof YM05.alloc_ceiling_val as ACV.
set (sp := spZ regs) in *.
pose proof (bv_unsigned_in_range 64 (getr regs 2)) as Rsp. change (bv_modulus 64) with (2 ^ 64) in Rsp. fold (spZ regs) sp in Rsp.
assert (Ra0 : forall i v, nth_error [pl; 47; w] i = Some v -> (i < 8)%nat -> getr regs (Z_to_bv 5 (10 + Z.of_nat i)) = Z_to_bv 64 v)
  by exact Harg.
assert (G11 : getr regs 11%bv = Z_to_bv 64 47) by exact (Ra0 1%nat 47 eq_refl ltac:(lia)).
set (xs := fun i : nat => Z_to_bv 64 0).
set (E0 := h_env regs fp_regs xs).
assert (Breg : forall (n : nat) v, (n < 3)%nat -> nth_error [pl; 47; w] n = Some v -> 0 <= v < 2 ^ 64 ->
  bv_unsigned (ew E0 (10 + n)) = v).
{ intros n v Hn Hv Hr. unfold E0. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat (10 + n))) with (Z_to_bv 5 (10 + Z.of_nat n)) by (f_equal; lia).
  rewrite (Ra0 n v Hv ltac:(lia)). apply U64f. exact Hr. }
assert (B2 : base_val E0 (Some 2%nat) = sp) by (cbn [base_val]; unfold E0; rewrite h_ew_r by lia; reflexivity).
assert (B10 : base_val E0 (Some 10%nat) = pl) by (cbn [base_val]; exact (Breg 0%nat pl ltac:(lia) eq_refl ltac:(lia))).
assert (U12 : u E0 12 = w) by (unfold u; exact (Breg 2%nat w ltac:(lia) eq_refl ltac:(lia))).
assert (NSpl : forall x, pl <= x < pl + 16 -> ~ (sp - 64 <= x < sp)) by (intros x Hx Hs; apply (Hfp x Hx); left; exact Hs).
assert (Spl : pl + 16 <= sp - 64 \/ sp <= pl).
{ destruct (Z_le_gt_dec (pl + 16) (sp - 64)) as [|G]; [left; lia|]. right.
  destruct (Z_le_gt_dec sp pl) as [|G2]; [lia|]. exfalso. apply (NSpl (Z.max pl (sp - 64))); lia. }
set (s0 := FS fx L A regs mem md).
set (W := fun a => pl <= a < pl + 16).
assert (Wdec : forall a, W a \/ ~ W a) by (intros a; unfold W; lia).
assert (Wrange : forall a, scratch_k B 64 (s_regs s0) a \/ W a -> 0 <= a < 2 ^ 64)
  by (intros a [Ha|Ha]; [unfold scratch_k in Ha; change (s_regs s0) with regs in Ha; fold sp in Ha; destruct ERRNO_LOW; lia | unfold W in Ha; lia]).
set (Ex := fun (_ : layout) (_ : astate) (_ : Z) => False).
set (ms0 := @mkst fx regs (Z_to_bv 64 FILL_LINESIZES) mem (seg_rom zsegs)).
assert (HFI0 : FI API s0 E0 210 64 W Ex L A md E0 fl_inv ms0).
{ split; [|split; [apply env_agree_refl|split; [exact HMR|split; [|split; [|split]]]]].
  - split; [split|].
    + unfold st_okF. cbn [fl_inv bss bx_e sx_ss ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts resv_denot].
      rewrite frs_h. split; [apply h_fregs_ok|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
      split; [exact Hfrm|]. split; [reflexivity|]. split; [apply fp_rl_ok; exact G11|]. split.
      * split; [reflexivity|]. split.
        -- constructor; [|constructor; [|constructor; [|constructor]]];
             unfold region_ok; cbn [lstk lpl ldesc r_base r_lo r_hi r_wlo r_whi r_chunks].
           ++ rewrite B2. split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hstkw; lia | constructor].
           ++ rewrite B10. split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wpl; lia | constructor].
           ++ cbn [base_val]. split; [lia|]. split; [lia|]. split; [intros o Ho; lia|]. constructor; [|constructor].
              intros i Hi. cbn [c_len c_val cv_len c_off] in Hi |- *. cbn [cbyte].
              rewrite Z.add_0_l. pose proof (Img i Hi) as Q. pose proof (img_some i Hi) as S.
              destruct (img_byte zsegs (CA_pixdesc_yuv422p16 + i)) as [b|] eqn:Eb; [|contradiction].
              exists b. split; [reflexivity|]. cbn [hs h_mem] in Q. exact Q.
        -- cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint.
           cbn [lstk lpl ldesc r_base r_lo r_hi]. rewrite B2, B10. cbn [base_val].
           repeat split; lia.
      * split; [|split; [|exact I]].
        -- cbn [atoms_ok fl_facts f_atoms]. unfold afact_ok. cbn [af_lo af_hi af_al2].
           fold (u E0 12). rewrite U12. change (2 ^ 4) with 16. repeat split; lia.
        -- cbn [fl_facts f_conds]. apply (conds_of_check 12%nat); [vm_compute; reflexivity | rewrite U12; exact CC].
    + split; [constructor|]. split; [constructor|]. split; [constructor|]. intros i j x y _ Hi. destruct i; discriminate.
    + split; [constructor|]. split; constructor.
  - intros a _ _ _ _. cbn. split; [reflexivity | tauto].
  - intros x Hx. unfold scratch_k in Hx. change (s_regs s0) with regs in Hx. fold sp in Hx. destruct Hx as [Hx|Hx]; [apply Hstkw; exact Hx | apply Herr; exact Hx].
  - intros x Hx. unfold W in Hx. replace x with (pl + (x - pl)) by lia. apply Wpl. lia.
  - split; [exact Hfrm | intros r; reflexivity]. }
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh0 & Hlz & _).
change (SR zsegs (mkCfg ms0 md) (fc_out (to_fc API (S_fill_linesizes_n CA_pixdesc_yuv422p16 64)) s0 (pl, 47, w))).
assert (SK : skB fl_inv = [(Some 2%nat, -64, 0, -64, 0); (Some 10%nat, 0, 16, 0, 16);
  (None, CA_pixdesc_yuv422p16, CA_pixdesc_yuv422p16 + 112, CA_pixdesc_yuv422p16, CA_pixdesc_yuv422p16)]) by (vm_compute; reflexivity).
apply (FI_seg API AX fltbl fltbl_ok_z s0 E0 210 64 W Ex Wdec Wrange L A md E0 fl_inv ms0 Lfl 400 [FL_RET] 8 _ HFI0 flE_eq
  ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(vm_compute; lia) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
- intros a (b & lo & hi & wl & wh & Ht & Ha). rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[Hq|[]]]]; injection Hq as <- <- <- <- <-;
    rewrite ?B2, ?B10 in Ha; cbn [base_val] in Ha; first [lia | left; unfold scratch_k; change (s_regs s0) with regs; fold sp; left; lia | right; unfold W; lia].
- intros a (b & lo & hi & wl & wh & Ht & Ha). right. rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[Hq|[]]]]; injection Hq as <- <- <- <- <-;
    rewrite ?B2, ?B10 in Ha; cbn [base_val] in Ha; intros Ho; try lia.
  + pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho). lia.
  + apply (Npl (a - pl)); [lia|]. replace (pl + (a - pl)) with a by lia. exact Ho.
- exact Hh0.
- exact Hlz.
- intros E1 ms1 HFI1 HA1.
  assert (EA : forall n, (n < 210)%nat -> ew E1 n = ew E0 n) by exact (proj1 HA1).
  apply (FI_ret API fltbl fltbl_ok_z s0 E0 210 64 W Ex L A md E1 Lfl ms1 _ HFI1 ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
  + replace (sr_get (ss_regs (bss Lfl)) 1%bv) with (SOff 1 0) by (vm_compute; reflexivity).
    rewrite denot_off0, EA by lia. unfold E0. rewrite h_ew_r by lia. reflexivity.
  + exact Hret.
  + intros r Hr. unfold callee_saved in Hr.
    assert (Hn : exists n : nat, r = Z.of_nat n /\ (n < 32)%nat) by (exists (Z.to_nat r); lia).
    destruct Hn as (n & -> & Hn).
    assert (Hv : sr_get (ss_regs (bss Lfl)) (Z_to_bv 5 (Z.of_nat n)) = SOff n 0).
    { assert (Hc : n = 2%nat \/ n = 3%nat \/ n = 4%nat \/ n = 8%nat \/ n = 9%nat \/ (18 <= n <= 27)%nat) by lia.
      destruct Hc as [->|[->|[->|[->|[->|Hc]]]]]; try (vm_compute; reflexivity).
      do 18 (destruct n as [|n]; [lia|]). do 10 (destruct n as [|n]; [vm_compute; reflexivity|]). lia. }
    rewrite Hv, denot_off0, EA by lia. unfold E0. apply h_ew_r. exact Hn.
  + exact Hh0.
  + exact Hlz.
  + intros s' SL SA Smd Smem Sregs Hstd Hscr HW Hout.
    pose proof HFI1 as (HS1 & _ & _ & _ & _ & HW1 & _).
    pose proof HS1 as ((HF1 & _) & _). pose proof HF1 as (_ & _ & _ & _ & _ & _ & _ & HM1 & _).
    pose proof (st_okF_regs_ok zsegs E1 _ ms1 HF1) as R1.
    set (memF := ms_mem ms1) in *.
    set (r1 := nth 1 (ss_mem (bss Lfl)) lpl).
    assert (Hr1 : In r1 (ss_mem (bss Lfl))) by (apply nth_In; vm_compute; lia).
    assert (Pr1 : r_base r1 = Some 10%nat /\ r_chunks r1 =
      [mkChunk 12 (CVal 4 (SMdw M_MUL (SLit 0) (nw 0))); mkChunk 8 (CVal 4 (SMdw M_MUL (SLit 2) (nw 1)));
       mkChunk 4 (CVal 4 (SMdw M_MUL (SLit 2) (nw 1))); mkChunk 0 (CVal 4 (SMdw M_MUL (SLit 2) (nw 0)))]) by (vm_compute; split; reflexivity).
    destruct (mem_ok_region zsegs E1 memF _ r1 HM1 Hr1) as (_ & _ & _ & Hch).
    destruct Pr1 as (Pb & Pc). rewrite Pb, Pc in Hch.
    assert (B10' : base_val E1 (Some 10%nat) = pl) by (cbn [base_val]; rewrite EA by lia; exact B10).
    rewrite B10' in Hch.
    assert (U1 : u E1 12 = w) by (unfold u; rewrite EA by lia; exact U12).
    assert (DV : forall v z, only_atom 12 v = true -> evz w v = z -> sv_denot E1 v = Z_to_bv 64 z)
      by (intros v z Ho Hz; rewrite (denot_evz 12 E1 v Ho), U1, Hz; reflexivity).
    rewrite Forall_forall in Hch.
    pose proof (Hch _ (or_introl eq_refl)) as C12. pose proof (Hch _ (or_intror (or_introl eq_refl))) as C8.
    pose proof (Hch _ (or_intror (or_intror (or_introl eq_refl)))) as C4.
    pose proof (Hch _ (or_intror (or_intror (or_intror (or_introl eq_refl))))) as C0.
    assert (F0 : fld4 memF pl (2 * w)) by (replace pl with (pl + 0) by lia; apply (chunk_fld4 E1 memF pl 0 (SMdw M_MUL (SLit 2) (nw 0)) (2 * w)); [lia | apply DV; [vm_compute; reflexivity | exact V1] | exact C0]).
    assert (F4 : fld4 memF (pl + 4) w) by (apply (chunk_fld4 E1 memF pl 4 (SMdw M_MUL (SLit 2) (nw 1)) w); [lia | apply DV; [vm_compute; reflexivity | exact V2] | exact C4]).
    assert (F8 : fld4 memF (pl + 8) w) by (apply (chunk_fld4 E1 memF pl 8 (SMdw M_MUL (SLit 2) (nw 1)) w); [lia | apply DV; [vm_compute; reflexivity | exact V2] | exact C8]).
    assert (F12 : fld4 memF (pl + 12) 0) by (apply (chunk_fld4 E1 memF pl 12 (SMdw M_MUL (SLit 0) (nw 0)) 0); [lia | apply DV; [vm_compute; reflexivity | exact V3] | exact C12]).
    set (eA := errno_addr B).
    set (h' := HS L A (mmerge (sp - 64) sp mem (mmerge eA (eA + 4) mem memF)) md).
    assert (NE : forall y, pl <= y < pl + 16 -> ~ (eA <= y < eA + 4))
      by (intros y Hy He; apply (Hfp y Hy); right; exact He).
    assert (HPS : forall y, pl <= y < pl + 16 -> mmerge (sp - 64) sp mem (mmerge eA (eA + 4) mem memF) (Z_to_bv 64 y) = memF (Z_to_bv 64 y)).
    { intros y Hy. rewrite mmerge_out by (rewrite U64f by lia; apply NSpl; exact Hy). apply mmerge_out. rewrite U64f by lia. apply NE. exact Hy. }
    assert (T4 : forall a z, pl <= a -> a + 4 <= pl + 16 -> fld4 memF a z -> h4 h' a z).
    { intros a z H1 H2 F k Hk. unfold mbyte. cbn [h_mem h']. rewrite HPS by lia. exact (F k Hk). }
    exists s'. left. split; [reflexivity|].
    split; [exact Hstd|]. split; [exact Hscr|].
    exists h'. split.
    * split; [rewrite SL; reflexivity|]. split; [rewrite SA; reflexivity|]. split; [rewrite Smd; reflexivity|].
      intros a Ha Hn. unfold scratch_k in Hn. cbn [s_regs s0 sc_stk S_fill_linesizes_n] in Hn. fold sp in Hn.
      assert (Q : mmerge (sp - 64) sp mem (mmerge eA (eA + 4) mem memF) (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
      { rewrite mmerge_out by (rewrite U64f by exact Ha; lia). apply mmerge_out. rewrite U64f by exact Ha. unfold eA. lia. }
      rewrite Smem. destruct (mb_eq' memF _ a Q) as [Q1 Q2]. cbn [h_mem h']. split; [exact Q1 | tauto].
    * cbn [sc_ret S_fill_linesizes_n]. split; [|split; [|split; [|split; [|split; [|split]]]]].
      -- rewrite Sregs. rewrite (R1 10%bv). replace (sr_get (ss_regs (sx_ss (bx_e Lfl))) 10%bv) with (SLit 0) by (vm_compute; reflexivity).
         reflexivity.
      -- split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. cbn [h_mem h' hs s0 s_mem].
         intros a Ha Hn. destruct (zdec_f (sp - 64) a sp) as [Wq|Wq].
         { apply mb_eq'. apply mmerge_in. rewrite U64f by exact Ha. exact Wq. }
         destruct (zdec_f eA a (eA + 4)) as [Er|Er].
         { apply mb_eq'. rewrite mmerge_out by (rewrite U64f by exact Ha; exact Wq). apply mmerge_in. rewrite U64f by exact Ha. exact Er. }
         assert (Q : mmerge (sp - 64) sp mem (mmerge eA (eA + 4) mem memF) (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
         { rewrite mmerge_out by (rewrite U64f by exact Ha; exact Wq). apply mmerge_out. rewrite U64f by exact Ha. exact Er. }
         destruct (mb_eq' memF _ _ Q) as [Q1 Q2].
         destruct (Hout a Ha ltac:(unfold scratch_k; change (s_regs s0) with regs; fold sp; unfold eA in Er; lia) Hn ltac:(unfold Ex; tauto)) as [Q3 Q4].
         rewrite Smem in Q3, Q4. cbn [s_mem s0] in Q3, Q4. split; [congruence|]. rewrite Q4. exact Q2.
      -- apply T4; [lia | lia | exact F0].
      -- apply T4; [lia | lia | exact F4].
      -- apply T4; [lia | lia | exact F8].
      -- apply T4; [lia | lia | exact F12].
      -- intros i Hi. unfold writable_at, wview. cbn [h_mem h']. rewrite HPS by lia.
         pose proof (HW (pl + i) ltac:(unfold W; lia)) as Hw'. rewrite Smem in Hw'. exact Hw'.
Qed.
End c.
End NativeWorldImage.
Print Assumptions fl_n_holds.
