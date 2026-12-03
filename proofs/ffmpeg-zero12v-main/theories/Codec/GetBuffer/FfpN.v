(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(** fill_frame_props(avctx, frame) on a defaulted frame of a video context (0x97514, a callee of
    ff_decode_frame_props): [FfgbSpec.S_fill_frame_props], no stack, by one engine run.  The copied values are atoms
    (the enum fields below 2^31, so the sign-extending loads keep them); the SAR is copied as two 4-byte halves of the
    8-byte value ([sar_fld8]). *)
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
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbArith Gb2Spec Gb2Eng Gb2SpecN.
From NativeWorld.Exp Require Import FfgbRo.
From NativeWorld.ZERO12V.Codec.Lang Require Import ImgRo.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz2.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import FfgbSpec ZdenW.
Import ListNotations.
Open Scope Z_scope.
Definition FFP : Z := FFGB_FRAME_PROPS + 488.
Definition FF_RET : Z := FFP + 160.
Definition fftbl : ctable := Eval vm_compute in build_table Plain.M.loaded_segments FFP 92 TEmpty.
Definition fctx : YP09.region := YP09.mkRegion (Some 10%nat) 12 864 12 12
  [mkChunk 12 (CVal 4 (SLit 0)); mkChunk 128 (CVal 8 (SOff 206 0)); mkChunk 136 (CVal 4 (SOff 207 0));
   mkChunk 144 (CVal 4 (SOff 200 0)); mkChunk 148 (CVal 4 (SOff 201 0)); mkChunk 152 (CVal 4 (SOff 202 0));
   mkChunk 156 (CVal 4 (SOff 203 0)); mkChunk 160 (CVal 4 (SOff 204 0)); mkChunk 860 (CVal 4 (SOff 205 0))].
Definition ffa : YP09.region := YP09.mkRegion (Some 11%nat) 116 120 116 120 [mkChunk 116 (CVal 4 (SLit 4294967295))].
Definition ffb : YP09.region := YP09.mkRegion (Some 11%nat) 124 132 124 132 [mkChunk 124 (CVal 4 (SLit 0))].
Definition ffc : YP09.region := YP09.mkRegion (Some 11%nat) 280 300 280 300
  [mkChunk 280 (CVal 4 (SLit 0)); mkChunk 284 (CVal 4 (SLit 2)); mkChunk 288 (CVal 4 (SLit 2)); mkChunk 292 (CVal 4 (SLit 2)); mkChunk 296 (CVal 4 (SLit 0))].
Definition ffd : YP09.region := YP09.mkRegion (Some 11%nat) 416 420 416 420 [mkChunk 416 (CVal 4 (SLit 0))].
Definition ff_facts : facts := mkFacts [(200%nat, mkAF 0 (2^32-1) 0); (201%nat, mkAF 0 (2^32-1) 0); (202%nat, mkAF 0 (2^32-1) 0); (203%nat, mkAF 0 (2^32-1) 0); (204%nat, mkAF 0 (2^32-1) 0); (205%nat, mkAF 0 (2^32-1) 0); (207%nat, mkAF 0 (2^32-1) 0)] [] [].
Definition ff_inv : bx := BX (SX (mkSST FFP h_regs frs [fctx; ffa; ffb; ffc; ffd] None ff_facts) (XS [] [])) [] [] [] 210.
Definition ffLeaves : list bx :=
  Eval vm_compute in match exploreB Plain.M.loaded_segments fftbl 300 [FF_RET] 6 ff_inv with Some l => l | None => [] end.
Definition Lff : bx := nth 0 ffLeaves ff_inv.
Lemma zdec_f2 : forall lo a hi, lo <= a < hi \/ ~ (lo <= a < hi).
Proof. intros. lia. Qed.
Lemma uns64 : forall z, 0 <= z < 2 ^ 64 -> bv_unsigned (Z_to_bv 64 z) = z.
Proof. intros z Hz. rewrite Z_to_bv_unsigned. apply bv_wrap_small. unfold bv_modulus; cbn; lia. Qed.
(* a sign-extended 32-bit load of a small atom is the atom *)
Lemma sext_small : forall E n v, u E n = v -> 0 <= v < 2 ^ 31 -> sv_denot E (SExt true 32 (SOff n 0)) = Z_to_bv 64 v.
Proof.
intros E n v H Hv. rewrite zdenw_ok. f_equal. cbn [zdenw]. rewrite Z.add_0_r, H. unfold zext_low, zcanon, M64.
rewrite !(Z.mod_small v (2 ^ 64)) by lia. change (2 ^ Z.of_N 32) with (2 ^ 32). rewrite (Z.mod_small v (2 ^ 32)) by lia.
rewrite bv_swrap_small by (unfold bv_half_modulus, bv_modulus; cbn; lia). apply Z.mod_small. lia.
Qed.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation ztbl := NativeWorld.ZImage.ztbl (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).

Lemma fftbl_def : fftbl = build_table Plain.M.loaded_segments FFP 92 TEmpty.
Proof. vm_compute. reflexivity. Qed.
Lemma fftbl_in_z : forallb (fun k => match clookup fftbl (FFP + 4 * Z.of_nat k), clookup ztbl (FFP + 4 * Z.of_nat k) with
  | Some a, Some b => Z.eqb a b | None, _ => true | _, _ => false end) (seq 0 92) = true.
Proof. vm_compute. reflexivity. Qed.
Lemma fftbl_ok_z : table_ok zsegs fftbl.
Proof.
intros q w H. apply NativeWorld.ZImage.ztbl_ok.
pose proof H as H0. rewrite fftbl_def in H0.
destruct (build_table_keys Plain.M.loaded_segments 92 FFP TEmpty q w ltac:(unfold FFP, FFGB_FRAME_PROPS; lia) H0) as [H1|(k & Hk & ->)].
- unfold clookup in H1. destruct (0 <=? q); [destruct (ckey q); cbn in H1; discriminate | discriminate].
- pose proof fftbl_in_z as C. rewrite forallb_forall in C. specialize (C k (proj2 (in_seq 92 0 k) ltac:(lia))).
  rewrite H in C. destruct (clookup ztbl (FFP + 4 * Z.of_nat k)) as [b|]; [|discriminate].
  apply Z.eqb_eq in C. subst. reflexivity.
Qed.
Lemma ffE_eq : exploreB zsegs fftbl 300 [FF_RET] 6 ff_inv = Some [Lff].
Proof. vm_compute. reflexivity. Qed.


(* the SAR: two 4-byte stores of the low and high halves give the 8-byte value *)
Lemma sar_fld8 : forall E (m : word -> option byte) base s, 0 <= s < 2 ^ 64 -> u E 206 = s ->
  chunk_ok zsegs E m base (mkChunk 124 (CVal 4 (SOff 206 0))) ->
  chunk_ok zsegs E m base (mkChunk 128 (CVal 4 (SAlu ALU_SRL (SOff 206 0) (SLit 32)))) ->
  fld8 m (base + 124) s.
Proof.
intros E m base s Hs Hu C1 C2 k Hk.
assert (D1 : sv_denot E (SOff 206 0) = Z_to_bv 64 s).
{ rewrite zdenw_ok. f_equal. cbn [zdenw]. rewrite Z.add_0_r, Hu. unfold zcanon, M64. apply Z.mod_small. exact Hs. }
assert (D2 : sv_denot E (SAlu ALU_SRL (SOff 206 0) (SLit 32)) = Z_to_bv 64 (Z.shiftr s 32)).
{ rewrite zdenw_ok. f_equal. cbn [zdenw]. rewrite Z.add_0_r, Hu. unfold zalu64, zalu_raw, zcanon, M64.
  rewrite !(Z.mod_small s (2 ^ 64)) by lia. change (Z.land (32 mod 2 ^ 64 mod 2 ^ 64) 63) with 32.
  apply Z.mod_small. rewrite Z.shiftr_div_pow2 by lia. split; [apply Z.div_pos; lia | apply Z.div_lt_upper_bound; lia]. }
assert (Hlo : forall i : Z, 0 <= i < 8 -> Z_to_bv 8 (Z.shiftr s (8 * i)) = Z_to_bv 8 (le_byte s 8 (Z.to_nat i))).
{ intros i Hi. unfold le_byte. rewrite Z2Nat.id by lia. rewrite (Z.mod_small s (2 ^ (8 * Z.of_nat 8))) by (cbn; lia).
  apply bv_eq. rewrite !Z_to_bv_unsigned. unfold bv_wrap. change (bv_modulus 8) with 256. rewrite Z.mod_mod by lia. reflexivity. }
destruct (Nat.lt_ge_cases k 4) as [K|K].
- destruct (C1 (Z.of_nat k) ltac:(unfold c_len; cbn; lia)) as (b & B1 & B2). unfold cbyte in B1. cbn [c_off c_val] in B1, B2.
  rewrite D1 in B1. rewrite B2. injection B1 as <-.
  unfold byte_of_word. rewrite uns64 by exact Hs. rewrite <- (Nat2Z.id k) at 2. apply f_equal, Hlo. lia.
- destruct (C2 (Z.of_nat k - 4) ltac:(unfold c_len; cbn; lia)) as (b & B1 & B2). unfold cbyte in B1. cbn [c_off c_val] in B1, B2.
  rewrite D2 in B1.
  replace (base + 128 + (Z.of_nat k - 4)) with (base + 124 + Z.of_nat k) in B2 by lia. rewrite B2. injection B1 as <-.
  unfold byte_of_word. rewrite uns64 by (rewrite Z.shiftr_div_pow2 by lia; split; [apply Z.div_pos; lia | apply Z.div_lt_upper_bound; lia]).
  rewrite Z.shiftr_shiftr by lia. replace (32 + 8 * (Z.of_nat k - 4)) with (8 * Z.of_nat k) by lia.
  rewrite <- (Nat2Z.id k) at 2. apply f_equal, Hlo. lia.
Qed.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis ERRNO_LOW : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.

Theorem fill_frame_props_holds : s_holds API S_fill_frame_props FFP.
Proof.
intros [fx L A regs mem md] [c f] ((Hfrm & Harg & Hcp) & Hfp & Hpre).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_fill_frame_props] in Hfrm, Harg, Hcp, Hfp, Hpre |- *.
destruct Hpre as (Hc0 & Hc1 & Hf0 & Hf1 & Dcf & H12 & (v1 & v2 & v3 & v4 & v5 & v6 & sr & pf & K1 & K2 & K3 & K4 & K5 & K6 & K7 & K8 & R1 & R2 & R3 & R4 & R5 & R6 & R7 & R8) &
  F116 & F124 & F280 & F284 & F288 & F292 & F296 & F416 & Wf).
destruct Hcp as (HMR & HWF & Hbd & Hret & Hsp16 & Hceil & Hsp63 & Hstkw & Htp & Herr & _).
pose proof YM05.alloc_ceiling_val as ACV.
set (sp := spZ regs) in *.
pose proof (bv_unsigned_in_range 64 (getr regs 2)) as Rsp. change (bv_modulus 64) with (2 ^ 64) in Rsp. fold (spZ regs) sp in Rsp.
assert (Ra0 : forall i v, nth_error [c; f] i = Some v -> (i < 8)%nat -> getr regs (Z_to_bv 5 (10 + Z.of_nat i)) = Z_to_bv 64 v) by exact Harg.
set (xs := fun i : nat => Z_to_bv 64 (match i with 0%nat => v1 | 1%nat => v2 | 2%nat => v3 | 3%nat => v4 | 4%nat => v5 | 5%nat => v6 | 6%nat => sr | _ => pf end)).
set (E0 := h_env regs fp_regs xs).
assert (X : forall (i : nat) z, (i < 8)%nat -> xs i = Z_to_bv 64 z -> 0 <= z < 2 ^ 64 -> u E0 (200 + i) = z /\ ew E0 (200 + i) = Z_to_bv 64 z).
{ intros i z Hi Hx Hz. unfold u, E0. rewrite h_ew_x, Hx. split; [apply uns64; exact Hz | reflexivity]. }
destruct (X 0%nat v1 ltac:(lia) eq_refl ltac:(lia)) as [U200 X200].
destruct (X 1%nat v2 ltac:(lia) eq_refl ltac:(lia)) as [U201 X201].
destruct (X 2%nat v3 ltac:(lia) eq_refl ltac:(lia)) as [U202 X202].
destruct (X 3%nat v4 ltac:(lia) eq_refl ltac:(lia)) as [U203 X203].
destruct (X 4%nat v5 ltac:(lia) eq_refl ltac:(lia)) as [U204 X204].
destruct (X 5%nat v6 ltac:(lia) eq_refl ltac:(lia)) as [U205 X205].
destruct (X 6%nat sr ltac:(lia) eq_refl ltac:(lia)) as [U206 X206].
destruct (X 7%nat pf ltac:(lia) eq_refl ltac:(lia)) as [U207 X207].
clear X. cbn [Nat.add] in U200, U201, U202, U203, U204, U205, U206, U207, X200, X201, X202, X203, X204, X205, X206, X207.
assert (Breg : forall (n : nat) v, (n < 2)%nat -> nth_error [c; f] n = Some v -> 0 <= v < 2 ^ 64 -> base_val E0 (Some (10 + n)%nat) = v).
{ intros n v Hn Hv Hr. cbn [base_val]. unfold E0. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat (10 + n))) with (Z_to_bv 5 (10 + Z.of_nat n)) by (f_equal; lia).
  rewrite (Ra0 n v Hv ltac:(lia)). apply uns64. exact Hr. }
assert (B10 : base_val E0 (Some 10%nat) = c) by exact (Breg 0%nat c ltac:(lia) eq_refl ltac:(lia)).
assert (B11 : base_val E0 (Some 11%nat) = f) by exact (Breg 1%nat f ltac:(lia) eq_refl ltac:(lia)).
set (s0 := FS fx L A regs mem md).
set (W := fun a => ffp_cells f a).
assert (Wdec : forall a, W a \/ ~ W a) by (intros a; unfold W, ffp_cells; lia).
assert (Wrange : forall a, scratch_k B 0 (s_regs s0) a \/ W a -> 0 <= a < 2 ^ 64)
  by (intros a [Ha|Ha]; [unfold scratch_k in Ha; change (s_regs s0) with regs in Ha; fold sp in Ha; destruct ERRNO_LOW; lia | unfold W, ffp_cells in Ha; lia]).
set (Ex := fun (_ : layout) (_ : astate) (_ : Z) => False).
set (ms0 := @mkst fx regs (Z_to_bv 64 FFP) mem (seg_rom zsegs)).
assert (CV : forall base off n z, 0 <= z < 2 ^ 32 -> ew E0 n = Z_to_bv 64 z -> fld4 mem (base + off) z ->
  chunk_ok zsegs E0 mem base (mkChunk off (CVal 4 (SOff n 0)))).
{ intros base off n z Hz He Hf. apply (chunkv4_ok E0 mem base off (SOff n 0) z Hz); [rewrite denot_off0; exact He | exact Hf]. }
assert (HFI0 : FI API s0 E0 210 0 W Ex L A md E0 ff_inv ms0).
{ split; [|split; [apply env_agree_refl|split; [exact HMR|split; [|split; [|split]]]]].
  - split; [split|].
    + unfold st_okF. cbn [ff_inv bss bx_e sx_ss ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts resv_denot].
      rewrite frs_h. split; [apply h_fregs_ok|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
      split; [exact Hfrm|]. split; [reflexivity|]. split; [apply h_regs_ok|]. split.
      * split; [reflexivity|]. split.
        -- constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]]];
             unfold region_ok; cbn [fctx ffa ffb ffc ffd r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B10, ?B11.
           ++ split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
              repeat constructor.
              ** apply (chunkv4_ok E0 _ c 12 (SLit 0) 0); [lia | reflexivity | exact H12].
              ** apply (chunkv8_ok E0 _ c 128 (SOff 206 0) sr); [lia | rewrite denot_off0; exact X206 | exact K7].
              ** apply (CV c 136 207%nat pf); [lia | exact X207 | exact K8].
              ** apply (CV c 144 200%nat v1); [lia | exact X200 | exact K1].
              ** apply (CV c 148 201%nat v2); [lia | exact X201 | exact K2].
              ** apply (CV c 152 202%nat v3); [lia | exact X202 | exact K3].
              ** apply (CV c 156 203%nat v4); [lia | exact X203 | exact K4].
              ** apply (CV c 160 204%nat v5); [lia | exact X204 | exact K5].
              ** apply (CV c 860 205%nat v6); [lia | exact X205 | exact K6].
           ++ split; [lia|]. split; [lia|]. split; [intros o Ho; apply (proj1 (Wf (f + o) ltac:(unfold ffp_cells; lia)))|].
              repeat constructor. apply (chunkv4_ok E0 _ f 116 (SLit 4294967295) (2 ^ 32 - 1)); [lia | reflexivity | exact F116].
           ++ split; [lia|]. split; [lia|]. split; [intros o Ho; apply (proj1 (Wf (f + o) ltac:(unfold ffp_cells; lia)))|].
              repeat constructor. apply (chunkv4_ok E0 _ f 124 (SLit 0) 0); [lia | reflexivity | exact F124].
           ++ split; [lia|]. split; [lia|]. split; [intros o Ho; apply (proj1 (Wf (f + o) ltac:(unfold ffp_cells; lia)))|].
              repeat constructor.
              ** apply (chunkv4_ok E0 _ f 280 (SLit 0) 0); [lia | reflexivity | exact F280].
              ** apply (chunkv4_ok E0 _ f 284 (SLit 2) 2); [lia | reflexivity | exact F284].
              ** apply (chunkv4_ok E0 _ f 288 (SLit 2) 2); [lia | reflexivity | exact F288].
              ** apply (chunkv4_ok E0 _ f 292 (SLit 2) 2); [lia | reflexivity | exact F292].
              ** apply (chunkv4_ok E0 _ f 296 (SLit 0) 0); [lia | reflexivity | exact F296].
           ++ split; [lia|]. split; [lia|]. split; [intros o Ho; apply (proj1 (Wf (f + o) ltac:(unfold ffp_cells; lia)))|].
              repeat constructor. apply (chunkv4_ok E0 _ f 416 (SLit 0) 0); [lia | reflexivity | exact F416].
        -- cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [fctx ffa ffb ffc ffd r_base r_lo r_hi]. rewrite B10, B11.
           assert (D : forall o n, (forall x, f + o <= x < f + o + n -> ffp_cells f x) -> 0 < n -> c + 864 <= f + o \/ f + o + n <= c + 12).
           { intros o n Hin Hn. destruct (Z_le_gt_dec (c + 864) (f + o)) as [|G]; [left; lia|]. right.
             destruct (Z_le_gt_dec (f + o + n) (c + 12)) as [|G2]; [lia|]. exfalso.
             apply (Dcf (Z.max (f + o) (c + 12)) (Hin (Z.max (f + o) (c + 12)) ltac:(lia))). lia. }
           pose proof (D 116 4 ltac:(intros x Hx; unfold ffp_cells; lia) ltac:(lia)).
           pose proof (D 124 8 ltac:(intros x Hx; unfold ffp_cells; lia) ltac:(lia)).
           pose proof (D 280 20 ltac:(intros x Hx; unfold ffp_cells; lia) ltac:(lia)).
           pose proof (D 416 4 ltac:(intros x Hx; unfold ffp_cells; lia) ltac:(lia)).
           clear D. repeat split; lia.
      * split; [|split; [exact I | exact I]].
        cbn [atoms_ok ff_facts f_atoms]. unfold afact_ok. cbn [af_lo af_hi af_al2].
        fold (u E0 200) (u E0 201) (u E0 202) (u E0 203) (u E0 204) (u E0 205) (u E0 207).
        rewrite U200, U201, U202, U203, U204, U205, U207, !Z.mod_1_r. repeat split; lia.
    + split; [constructor|]. split; [constructor|]. split; [constructor|]. intros i j x y _ Hi. destruct i; discriminate.
    + split; [constructor|]. split; constructor.
  - intros a _ _ _ _. cbn. split; [reflexivity | tauto].
  - intros x Hx. unfold scratch_k in Hx. change (s_regs s0) with regs in Hx. fold sp in Hx. destruct Hx as [Hx|Hx]; [lia | apply Herr; exact Hx].
  - intros x Hx. exact (proj1 (Wf x Hx)).
  - split; [exact Hfrm | intros r; reflexivity]. }
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh0 & Hlz & _).
change (SR zsegs (mkCfg ms0 md) (fc_out (to_fc API S_fill_frame_props) s0 (c, f))).
assert (SK : skB ff_inv = [(Some 10%nat, 12, 864, 12, 12); (Some 11%nat, 116, 120, 116, 120); (Some 11%nat, 124, 132, 124, 132);
  (Some 11%nat, 280, 300, 280, 300); (Some 11%nat, 416, 420, 416, 420)]) by (vm_compute; reflexivity).
apply (FI_seg API AX fftbl fftbl_ok_z s0 E0 210 0 W Ex Wdec Wrange L A md E0 ff_inv ms0 Lff 300 [FF_RET] 6 _ HFI0 ffE_eq
  ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(vm_compute; lia) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
- intros a (b & lo & hi & wl & wh & Ht & Ha). rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[Hq|[Hq|[Hq|[]]]]]]; injection Hq as <- <- <- <- <-; rewrite ?B10, ?B11 in Ha;
    first [lia | right; unfold W, ffp_cells; lia].
- intros a (b & lo & hi & wl & wh & Ht & Ha). right. rewrite SK in Ht.
  destruct Ht as [Hq|[Hq|[Hq|[Hq|[Hq|[]]]]]]; injection Hq as <- <- <- <- <-; rewrite ?B10, ?B11 in Ha; try lia;
    apply (proj2 (Wf a ltac:(unfold ffp_cells; lia))).
- exact Hh0.
- exact Hlz.
- intros E1 ms1 HFI1 HA1.
  assert (EA : forall n, (n < 210)%nat -> ew E1 n = ew E0 n) by exact (proj1 HA1).
  apply (FI_ret API fftbl fftbl_ok_z s0 E0 210 0 W Ex L A md E1 Lff ms1 _ HFI1 ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)).
  + replace (sr_get (ss_regs (bss Lff)) 1%bv) with (SOff 1 0) by (vm_compute; reflexivity).
    rewrite denot_off0, EA by lia. unfold E0. rewrite h_ew_r by lia. reflexivity.
  + exact Hret.
  + intros r Hr. unfold callee_saved in Hr.
    assert (Hn : exists n : nat, r = Z.of_nat n /\ (n < 32)%nat) by (exists (Z.to_nat r); lia).
    destruct Hn as (n & -> & Hn).
    assert (Hv : sr_get (ss_regs (bss Lff)) (Z_to_bv 5 (Z.of_nat n)) = SOff n 0).
    { assert (Hc : n = 2%nat \/ n = 3%nat \/ n = 4%nat \/ n = 8%nat \/ n = 9%nat \/ (18 <= n <= 27)%nat) by lia.
      destruct Hc as [->|[->|[->|[->|[->|Hc]]]]]; try (vm_compute; reflexivity).
      do 18 (destruct n as [|n]; [lia|]). do 10 (destruct n as [|n]; [vm_compute; reflexivity|]). lia. }
    rewrite Hv, denot_off0, EA by lia. unfold E0. apply h_ew_r. exact Hn.
  + exact Hh0.
  + exact Hlz.
  + intros s' SL SA Smd Smem Sregs Hstd Hscr HW Hout.
    pose proof HFI1 as (HS1 & _).
    pose proof HS1 as ((HF1 & _) & _). pose proof HF1 as (_ & _ & _ & _ & _ & _ & _ & HM1 & _).
    pose proof (st_okF_regs_ok zsegs E1 _ ms1 HF1) as RR.
    set (memF := ms_mem ms1) in *.
    assert (U1 : forall n, (n < 210)%nat -> u E1 n = u E0 n) by (intros n Hn; unfold u; rewrite EA by lia; reflexivity).
    assert (CHK : forall k b ch, nth_error (ss_mem (bss Lff)) k = Some ch -> r_base ch = Some b -> (b < 210)%nat ->
       Forall (chunk_ok zsegs E1 memF (base_val E0 (Some b))) (r_chunks ch)).
    { intros k b ch Hk Hb Hb2. destruct (mem_ok_region zsegs E1 memF _ ch HM1 (nth_error_In _ _ Hk)) as (_ & _ & _ & Hch).
      rewrite Hb in Hch. cbn [base_val] in Hch |- *. rewrite EA in Hch by exact Hb2. exact Hch. }
    pose proof (CHK 1%nat 11%nat (nth 1 (ss_mem (bss Lff)) ffa) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(lia)) as Ca.
    pose proof (CHK 2%nat 11%nat (nth 2 (ss_mem (bss Lff)) ffb) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(lia)) as Cb.
    pose proof (CHK 3%nat 11%nat (nth 3 (ss_mem (bss Lff)) ffc) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(lia)) as Cc.
    pose proof (CHK 4%nat 11%nat (nth 4 (ss_mem (bss Lff)) ffd) ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(lia)) as Cd.
    assert (RCa : r_chunks (nth 1 (ss_mem (bss Lff)) ffa) = [mkChunk 116 (CVal 4 (SExt true 32 (SOff 207 0)))]) by (vm_compute; reflexivity).
    assert (RCb : r_chunks (nth 2 (ss_mem (bss Lff)) ffb) = [mkChunk 128 (CVal 4 (SAlu ALU_SRL (SOff 206 0) (SLit 32))); mkChunk 124 (CVal 4 (SOff 206 0))]) by (vm_compute; reflexivity).
    assert (RCc : r_chunks (nth 3 (ss_mem (bss Lff)) ffc) = [mkChunk 296 (CVal 4 (SExt true 32 (SOff 204 0))); mkChunk 280 (CVal 4 (SExt true 32 (SOff 203 0)));
      mkChunk 292 (CVal 4 (SExt true 32 (SOff 202 0))); mkChunk 288 (CVal 4 (SExt true 32 (SOff 201 0))); mkChunk 284 (CVal 4 (SExt true 32 (SOff 200 0)))]) by (vm_compute; reflexivity).
    assert (RCd : r_chunks (nth 4 (ss_mem (bss Lff)) ffd) = [mkChunk 416 (CVal 4 (SExt true 32 (SOff 205 0)))]) by (vm_compute; reflexivity).
    rewrite RCa in Ca. rewrite RCb in Cb. rewrite RCc in Cc. rewrite RCd in Cd. rewrite B11 in Ca, Cb, Cc, Cd.
    rewrite Forall_forall in Ca, Cb, Cc, Cd.
    assert (SX : forall n o z, (n < 210)%nat -> u E0 n = z -> 0 <= z < 2 ^ 31 ->
      chunk_ok zsegs E1 memF f (mkChunk o (CVal 4 (SExt true 32 (SOff n 0)))) -> fld4 memF (f + o) z).
    { intros n o z Hn Hz Hr C. apply (chunk_fld4 E1 memF f o (SExt true 32 (SOff n 0)) z); [lia | | exact C]. apply sext_small; [rewrite U1 by exact Hn; exact Hz | exact Hr]. }
    assert (G116 : fld4 memF (f + 116) pf) by (apply (SX 207%nat 116 pf); [lia | exact U207 | lia | apply Ca; left; reflexivity]).
    assert (G284 : fld4 memF (f + 284) v1) by (apply (SX 200%nat 284 v1); [lia | exact U200 | lia | apply Cc; right; right; right; right; left; reflexivity]).
    assert (G288 : fld4 memF (f + 288) v2) by (apply (SX 201%nat 288 v2); [lia | exact U201 | lia | apply Cc; right; right; right; left; reflexivity]).
    assert (G292 : fld4 memF (f + 292) v3) by (apply (SX 202%nat 292 v3); [lia | exact U202 | lia | apply Cc; right; right; left; reflexivity]).
    assert (G280 : fld4 memF (f + 280) v4) by (apply (SX 203%nat 280 v4); [lia | exact U203 | lia | apply Cc; right; left; reflexivity]).
    assert (G296 : fld4 memF (f + 296) v5) by (apply (SX 204%nat 296 v5); [lia | exact U204 | lia | apply Cc; left; reflexivity]).
    assert (G416 : fld4 memF (f + 416) v6) by (apply (SX 205%nat 416 v6); [lia | exact U205 | lia | apply Cd; left; reflexivity]).
    assert (G124 : fld8 memF (f + 124) sr) by (apply (sar_fld8 E1 memF f sr); [lia | rewrite U1 by lia; exact U206 | apply Cb; right; left; reflexivity | apply Cb; left; reflexivity]).
    set (eA := errno_addr B).
    set (h' := HS L A (mmerge eA (eA + 4) mem memF) md).
    assert (NE : forall y, ffp_cells f y -> ~ (eA <= y < eA + 4)) by (intros y Hy He; apply (Hfp y Hy); right; exact He).
    assert (HPS : forall y, ffp_cells f y -> mmerge eA (eA + 4) mem memF (Z_to_bv 64 y) = memF (Z_to_bv 64 y)).
    { intros y Hy. assert (Hr : 0 <= y < 2 ^ 64) by (unfold ffp_cells in Hy; lia). apply mmerge_out. rewrite uns64 by exact Hr. apply NE. exact Hy. }
    assert (T : forall n a z, (n = 4 \/ n = 8) -> (forall k, 0 <= k < n -> ffp_cells f (a + k)) -> 0 <= a -> a + n <= alloc_ceiling ->
      (forall k, (k < Z.to_nat n)%nat -> mbyte zsegs memF (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte z (Z.to_nat n) k))) ->
      fldL h' n a z).
    { intros n a z Hn H1 H2 H3 F. split; [exact H2|]. split; [exact H3|]. split; [lia|]. intros k Hk. unfold mbyte. cbn [h_mem h'].
      rewrite HPS by (apply H1; destruct Hn as [->| ->]; cbn in Hk; lia). exact (F k Hk). }
    assert (S0 : forall n a z, 0 <= a -> a + n <= alloc_ceiling -> 0 <= n ->
      (forall k, (k < Z.to_nat n)%nat -> mbyte zsegs mem (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte z (Z.to_nat n) k))) ->
      fldL (HS L A mem md) n a z).
    { intros n a z H1 H2 H3 F. split; [exact H1|]. split; [exact H2|]. split; [exact H3|]. exact F. }
    exists s'. left. split; [reflexivity|].
    split; [exact Hstd|]. split; [exact Hscr|].
    exists h'. split.
    * split; [rewrite SL; reflexivity|]. split; [rewrite SA; reflexivity|]. split; [rewrite Smd; reflexivity|].
      intros a Ha Hn. unfold scratch_k in Hn. cbn [s_regs s0 sc_stk S_fill_frame_props] in Hn. fold sp in Hn.
      assert (Q : mmerge eA (eA + 4) mem memF (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
      { apply mmerge_out. rewrite uns64 by exact Ha. unfold eA. lia. }
      rewrite Smem. destruct (mb_eq' memF _ a Q) as [Q1 Q2]. cbn [h_mem h']. split; [exact Q1 | tauto].
    * cbn [sc_ret S_fill_frame_props]. split; [|split].
      -- rewrite Sregs. rewrite (RR 10%bv). replace (sr_get (ss_regs (sx_ss (bx_e Lff))) 10%bv) with (SLit 0) by (vm_compute; reflexivity).
         reflexivity.
      -- split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. cbn [h_mem h' hs s0 s_mem].
         intros a Ha Hn. destruct (zdec_f2 eA a (eA + 4)) as [Er|Er].
         { apply mb_eq'. apply mmerge_in. rewrite uns64 by exact Ha. exact Er. }
         assert (Q : mmerge eA (eA + 4) mem memF (Z_to_bv 64 a) = memF (Z_to_bv 64 a)).
         { apply mmerge_out. rewrite uns64 by exact Ha. exact Er. }
         destruct (mb_eq' memF _ _ Q) as [Q1 Q2].
         destruct (Hout a Ha ltac:(unfold scratch_k; change (s_regs s0) with regs; fold sp; unfold eA in Er; lia) Hn ltac:(unfold Ex; tauto)) as [Q3 Q4].
         rewrite Smem in Q3, Q4. cbn [s_mem s0] in Q3, Q4. split; [congruence|]. rewrite Q4. exact Q2.
      -- unfold ffp_copies, copied. repeat constructor.
         ++ exists v1. split; [apply S0; [lia | lia | lia | exact K1] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G284]].
         ++ exists v2. split; [apply S0; [lia | lia | lia | exact K2] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G288]].
         ++ exists v3. split; [apply S0; [lia | lia | lia | exact K3] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G292]].
         ++ exists v4. split; [apply S0; [lia | lia | lia | exact K4] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G280]].
         ++ exists v5. split; [apply S0; [lia | lia | lia | exact K5] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G296]].
         ++ exists v6. split; [apply S0; [lia | lia | lia | exact K6] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G416]].
         ++ exists sr. split; [apply S0; [lia | lia | lia | exact K7] | apply T; [right; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G124]].
         ++ exists pf. split; [apply S0; [lia | lia | lia | exact K8] | apply T; [left; reflexivity | intros k Hk; unfold ffp_cells; lia | lia | lia | exact G116]].
Qed.
End c.
End NativeWorldImage.
Print Assumptions fill_frame_props_holds.
