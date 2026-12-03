(* Experiment 17: av_frame_unref.  Part 1: a frame that holds nothing, at machine level. *)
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
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp.
From NativeWorld.Exp Require Import FuRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FuKit.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YN01.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation src0tbl := NativeWorld.YH00.src0tbl (only parsing).
Local Notation src0tbl_ok := (@NativeWorld.YH00.src0tbl_ok native_image_ctx) (only parsing).

Lemma wm_keep : forall (m m' : word -> option byte) a v, (forall y, a <= y < a + 8 -> m' (Z_to_bv 64 y) = m (Z_to_bv 64 y)) ->
  word_mem src0segs m a v -> word_mem src0segs m' a v.
Proof. intros m m' a v He H k Hk. refine (eq_trans _ (H k Hk)). unfold mbyte. rewrite (He (a + Z.of_nat k) ltac:(lia)). reflexivity. Qed.
Lemma mb_keep : forall (m m' : word -> option byte) y, m' (Z_to_bv 64 y) = m (Z_to_bv 64 y) -> mbyte src0segs m' y = mbyte src0segs m y.
Proof. intros m m' y He. unfold mbyte. rewrite He. reflexivity. Qed.
Lemma a_val : forall (regsk regsc : bvmap 5 word) fregs xs o f, getr regsk 8 = Z_to_bv 64 f -> 0 <= f < 2 ^ 64 ->
  getr regsc 10 = sv_denot (h_env regsk fregs xs) (SOff 8 o) -> 0 <= f + o < 2 ^ 64 -> bv_unsigned (getr regsc 10) = f + o.
Proof.
intros regsk regsc fregs xs o f H8 Hf H10 Ho. rewrite H10. cbn [sv_denot]. rewrite (h_ew_r regsk fregs xs 8%nat ltac:(lia)).
replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite H8, (U64g f Hf). apply U64g. exact Ho.
Qed.

(* the frame after get_frame_defaults: zero except extended_data = data, format -1, key_frame-era default 1 at +128,
   pts / pkt_dts / best_effort_timestamp = AV_NOPTS_VALUE, time_base 0/1 (2^32 at +152), the two words at +280 / +288,
   and the bytes the compiler writes with the 64-bit constant at +116 *)
Definition frame_dflt (m : word -> option byte) (f : Z) : Prop :=
  (forall y, f <= y < f + 424 -> writable_at src0segs m y) /\
  word_mem src0segs m (f + 96) f /\
  (forall k, (k < 4)%nat -> mbyte src0segs m (f + 116 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 18446744073709551615 8 k))) /\
  (forall k, (k < 4)%nat -> mbyte src0segs m (f + 128 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 1 4 k))) /\
  word_mem src0segs m (f + 136) NOPTSv /\ word_mem src0segs m (f + 144) NOPTSv /\ word_mem src0segs m (f + 152) 4294967296 /\
  word_mem src0segs m (f + 280) 8589934592 /\ word_mem src0segs m (f + 288) 8589934594 /\ word_mem src0segs m (f + 304) NOPTSv /\
  (forall y, f <= y < f + 424 -> ~ (f + 96 <= y < f + 104) -> ~ (f + 116 <= y < f + 120) -> ~ (f + 128 <= y < f + 132) ->
     ~ (f + 136 <= y < f + 160) -> ~ (f + 280 <= y < f + 296) -> ~ (f + 304 <= y < f + 312) -> mbyte src0segs m y = Some (Z_to_bv 8 0)).
Lemma chunk4_as8 : forall E (m : word -> option byte) base off z, 0 <= z < 2 ^ 64 ->
  chunk_ok src0segs E m base (mkChunk off (CVal 4 (SLit z))) ->
  forall k, (k < 4)%nat -> mbyte src0segs m (base + off + Z.of_nat k) = Some (Z_to_bv 8 (le_byte z 8 k)).
Proof.
intros E m base off z Hz Hc k Hk. destruct (Hc (Z.of_nat k) ltac:(cbn; lia)) as (b & Hb1 & Hb2).
cbn [c_off c_val cbyte] in Hb1, Hb2. rewrite Hb2. injection Hb1 as <-. rewrite byte8 by lia. reflexivity.
Qed.
Lemma f4z : forall (m : word -> option byte) a, (forall k, (k < 4)%nat -> mbyte src0segs m (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))) ->
  forall y, a <= y < a + 4 -> mbyte src0segs m y = Some (Z_to_bv 8 0).
Proof. intros m a H y Hy. pose proof (H (Z.to_nat (y - a)) ltac:(lia)) as Q. rewrite le_byte0, Z2Nat.id in Q by lia. replace (a + (y - a)) with y in Q by lia. exact Q. Qed.
Lemma w8z : forall (m : word -> option byte) a, word_mem src0segs m a 0 -> forall y, a <= y < a + 8 -> mbyte src0segs m y = Some (Z_to_bv 8 0).
Proof. intros m a H y Hy. replace y with (a + (y - a)) by lia. apply (w0_bytes m a H). lia. Qed.

(* ================= av_frame_unref on a frame that holds nothing ================= *)
Section fu. Context {rc : RunCeil}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (fx0 : FPState).
Let f := bv_unsigned (getr regs 10).
Let sp := spZ regs.
(* the fields that read zero for a frame that holds nothing: buf[0..7], extended_buf, nb_extended_buf; side_data,
   nb_side_data; metadata; hw_frames_ctx, opaque_ref; private_ref and ch_layout *)
Definition zr0 (y : Z) : Prop :=
  (f + 184 <= y < f + 260) \/ (f + 264 <= y < f + 276) \/ (f + 312 <= y < f + 320) \/ (f + 328 <= y < f + 344) \/ (f + 376 <= y < f + 408).
(* zr: the frame bytes known to read zero in mem (zr0 for an empty frame; each step asks for the cells it uses) *)
Variable zr : Z -> Prop.
Hypothesis zr_in : forall y, zr y -> f + 184 <= y < f + 408.
Hypothesis Hfrm0 : frm_zero (@fp_csr fx0).
Hypothesis Hh : m_halted md = None.
Hypothesis Hl : m_vm_lazy md = [].
Hypothesis Hret : Hoare.ret_ok (getr regs 1).
Hypothesis Hal : sp mod 16 = 0.
Hypothesis Hsp : CEIL_MIN + 8192 + 48 <= sp < 2 ^ 63.
Hypothesis Wstk : forall y, sp - 112 <= y < sp -> writable_at src0segs mem y.
Hypothesis Hf : 4096 <= f /\ f + 424 <= 2 ^ 47.
Hypothesis Wfr : forall y, f <= y < f + 424 -> writable_at src0segs mem y.
Hypothesis Zfr : forall y, zr y -> mbyte src0segs mem y = Some (Z_to_bv 8 0).
Hypothesis Hself : word_mem src0segs mem (f + 96) f.
Hypothesis Dfs : f + 424 <= sp - 112 \/ sp <= f.

Definition SV (m : word -> option byte) : Prop :=
  word_mem src0segs m (sp - 40) (bv_unsigned (getr regs 19)) /\ word_mem src0segs m (sp - 32) (bv_unsigned (getr regs 18)) /\
  word_mem src0segs m (sp - 24) (bv_unsigned (getr regs 9)) /\ word_mem src0segs m (sp - 16) (bv_unsigned (getr regs 8)) /\
  word_mem src0segs m (sp - 8) (bv_unsigned (getr regs 1)).
Definition Jm (m : word -> option byte) : Prop :=
  (forall x : word, ~ (f <= bv_unsigned x < f + 424) -> ~ (sp - 112 <= bv_unsigned x < sp) -> m x = mem x) /\
  SV m /\
  (forall y, f <= y < f + 424 -> writable_at src0segs m y /\ mbyte src0segs m y = mbyte src0segs mem y) /\
  (forall y, sp - 112 <= y < sp -> writable_at src0segs m y).
Definition J (w9 w18 : word) (fx' : FPState) (regs' : bvmap 5 word) (mem' : word -> option byte) : Prop :=
  frm_zero (@fp_csr fx') /\ (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx0) r) /\
  getr regs' 2 = Z_to_bv 64 (sp - 48) /\ getr regs' 8 = Z_to_bv 64 f /\ getr regs' 9 = w9 /\ getr regs' 18 = w18 /\
  (forall i, In i rest2 -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\ Jm mem'.
Definition JD (pc : Z) (c : config) : Prop :=
  exists (fx' : FPState) regs' mem' w9 w18, c = mkCfg (@mkst fx' regs' (Z_to_bv 64 pc) mem' (seg_rom src0segs)) md /\ J w9 w18 fx' regs' mem'.
Definition JS (o9 o18 pc : Z) (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 pc) mem' (seg_rom src0segs)) md /\
    J (Z_to_bv 64 (f + o9)) (Z_to_bv 64 (f + o18)) fx' regs' mem'.

Lemma Jm_ext : forall m m', (forall x, m' x = m x) -> Jm m -> Jm m'.
Proof.
intros m m' He (M1 & (S1 & S2 & S3 & S4 & S5) & M3 & M4).
split; [intros x H1 H2; rewrite He; exact (M1 x H1 H2)|].
split; [repeat split; (eapply wm_keep; [intros y _; apply He | assumption])|].
split; [intros y Hy; destruct (M3 y Hy) as [W E]; split; [exact (wr_eq m m' y (He _) W) | exact (eq_trans (mb_keep m m' y (He _)) E)]|].
intros y Hy. exact (wr_eq m m' y (He _) (M4 y Hy)).
Qed.
Lemma J_frag : forall w9 w18 (fxk : FPState) regsk memk (fxc : FPState) regsc memc, J w9 w18 fxk regsk memk ->
  frm_zero (@fp_csr fxc) -> (forall r, reg_get (@fp_regs fxc) r = reg_get (@fp_regs fxk) r) ->
  getr regsc 2 = getr regsk 2 -> getr regsc 8 = getr regsk 8 ->
  (forall i, In i rest2 -> getr regsc (nat_to_reg i) = getr regsk (nat_to_reg i)) -> (forall x, memc x = memk x) ->
  J (getr regsc 9) (getr regsc 18) fxc regsc memc.
Proof.
intros w9 w18 fxk regsk memk fxc regsc memc (Jf & Jfr & J2 & J8 & J9 & J18 & JR & JM) Hfc Hfr G2 G8 RC Mc.
split; [exact Hfc|]. split; [intros r; exact (eq_trans (Hfr r) (Jfr r))|]. split; [exact (eq_trans G2 J2)|]. split; [exact (eq_trans G8 J8)|].
split; [reflexivity|]. split; [reflexivity|]. split; [intros i Hi; exact (eq_trans (RC i Hi) (JR i Hi))|]. exact (Jm_ext memk memc Mc JM).
Qed.
Lemma J_sp : forall w9 w18 (fx' : FPState) regs' mem', J w9 w18 fx' regs' mem' -> spZ regs' = sp - 48.
Proof. intros w9 w18 fx' regs' mem' (_ & _ & J2 & _). unfold spZ. rewrite J2. apply U64g. lia. Qed.
Lemma f_rng : 0 <= f < 2 ^ 64. Proof. lia. Qed.
Lemma mpre_c : forall w9 w18 (fxc : FPState) regsc memc stk, J w9 w18 fxc regsc memc -> Hoare.ret_ok (getr regsc 1) -> 0 <= stk <= 64 ->
  @mpre native_image_ctx fxc regsc memc md stk.
Proof.
intros w9 w18 fxc regsc memc stk HJ Hr Hs. pose proof (J_sp _ _ _ _ _ HJ) as SPc. destruct HJ as (Jf & _ & _ & _ & _ & _ & _ & (_ & _ & _ & M4)).
split; [exact Jf|]. split; [exact Hh|]. split; [exact Hl|]. split; [exact Hr|]. rewrite SPc.
split; [replace (sp - 48) with (sp + (-3) * 16) by lia; rewrite Z_mod_plus_full; exact Hal|]. split; [lia|]. intros y Hy. apply M4. lia.
Qed.
Lemma J_cell0 : forall w9 w18 (fxc : FPState) regsc memc a n, J w9 w18 fxc regsc memc -> (forall k, 0 <= k < n -> zr (a + k)) ->
  f <= a -> a + n <= f + 424 -> cell0 memc a n.
Proof.
intros w9 w18 fxc regsc memc a n (_ & _ & _ & _ & _ & _ & _ & (_ & _ & M3 & _)) Hz H1 H2 k Hk.
destruct (M3 (a + k) ltac:(lia)) as [W E]. split; [exact W | exact (eq_trans E (Zfr _ (Hz k Hk)))].
Qed.
(* a callee that rewrites zero cells of the frame with zero, and uses at most 64 bytes of stack, keeps J *)
Lemma J_step : forall w9 w18 (fxc : FPState) regsc memc stk (W : Z -> Prop) (R : (word -> option byte) -> Prop) c,
  J w9 w18 fxc regsc memc -> 0 <= stk <= 64 -> (forall y, W y \/ ~ W y) -> (forall y, W y -> zr y) ->
  (forall m'', R m'' -> forall y, W y -> writable_at src0segs m'' y /\ mbyte src0segs m'' y = Some (Z_to_bv 8 0)) ->
  @mret native_image_ctx fxc regsc memc md stk W R c ->
  exists (fx2 : FPState) regs2 mem2, c = mkCfg (@mkst fx2 regs2 (getr regsc 1) mem2 (seg_rom src0segs)) md /\ J w9 w18 fx2 regs2 mem2.
Proof.
intros w9 w18 fxc regsc memc stk W R c HJ Hs Wd Wz HR (fx2 & regs2 & mem2 & -> & Hf2 & Hfr2 & PR & Fm & Ws & HR2).
pose proof (J_sp _ _ _ _ _ HJ) as SPc. rewrite SPc in Fm, Ws.
destruct HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & (S1 & S2 & S3 & S4 & S5) & M3 & M4)).
assert (Wf : forall y, W y -> f + 184 <= y < f + 408) by (intros y Hy; exact (zr_in y (Wz y Hy))).
assert (E2 : forall y, 0 <= y < 2 ^ 64 -> ~ W y -> ~ (sp - 48 - stk <= y < sp - 48) -> mem2 (Z_to_bv 64 y) = memc (Z_to_bv 64 y)).
{ intros y Hy H1 H2. apply Fm; rewrite U64g by exact Hy; assumption. }
exists fx2, regs2, mem2. split; [reflexivity|].
split; [exact Hf2|]. split; [intros r; exact (eq_trans (Hfr2 r) (Jfr r))|].
split; [rewrite (prs_lit regsc regs2 2 2%bv PR ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact J2|].
split; [rewrite (prs_lit regsc regs2 8 8%bv PR ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact J8|].
split; [rewrite (prs_lit regsc regs2 9 9%bv PR ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact J9|].
split; [rewrite (prs_lit regsc regs2 18 18%bv PR ltac:(unfold callee_saved; lia) ltac:(apply bv_eq; reflexivity)); exact J18|].
split.
{ intros i Hi. destruct (rest2_ok i Hi) as (Hlt & Hreg & Hcs). rewrite Hreg. rewrite (PR _ Hcs). rewrite <- Hreg. exact (JR i Hi). }
split.
{ intros x H1 H2. rewrite (Fm x ltac:(intros Q; apply Wf in Q; lia) ltac:(lia)). exact (M1 x H1 H2). }
split.
{ repeat split; (eapply wm_keep; [intros y Hy; apply E2; [lia | intros Q; apply Wf in Q; lia | lia] | assumption]). }
split.
{ intros y Hy. destruct (Wd y) as [Hw|Hn].
  - destruct (HR _ HR2 y Hw) as [Q1 Q2]. split; [exact Q1 | rewrite Q2; symmetry; exact (Zfr y (Wz y Hw))].
  - destruct (M3 y Hy) as [Q1 Q2]. pose proof (E2 y ltac:(lia) Hn ltac:(lia)) as Ey.
    split; [exact (wr_eq memc mem2 y Ey Q1) | exact (eq_trans (mb_keep memc mem2 y Ey) Q2)]. }
intros y Hy. destruct (Z_lt_dec y (sp - 48)) as [L1|G1].
- destruct (Z_le_gt_dec (sp - 48 - stk) y) as [L2|G2]; [apply Ws; lia|].
  exact (wr_eq memc mem2 y (E2 y ltac:(lia) ltac:(intros Q; apply Wf in Q; lia) ltac:(lia)) (M4 y Hy)).
- exact (wr_eq memc mem2 y (E2 y ltac:(lia) ltac:(intros Q; apply Wf in Q; lia) ltac:(lia)) (M4 y Hy)).
Qed.

Lemma step_B : (forall y, f + 184 <= y < f + 192 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R1) memk (seg_rom src0segs)) md) (JS 248 184 FU_LOOP).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fb0) (@mkst fxk regsk (Z_to_bv 64 FU_R1) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fb0) FU_R1 200 BU_ENTRY (fst (fb_r)) (snd (fb_r)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fb_ok) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_LOOP) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 184) by (apply (a_val regsk regsc _ xs (184) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
assert (G9 : getr regsc 9 = Z_to_bv 64 (f + 248)) by (rewrite (RG 9%bv _ ltac:(cbn; tauto)); exact (soff8 regsk _ xs 248 f J8 FR)).
assert (G18 : getr regsc 18 = Z_to_bv 64 (f + (184))) by (rewrite (RG 18%bv _ ltac:(cbn; tauto)); exact (soff8 regsk _ xs (184) f J8 FR)).
eapply SR_mono.
{ apply (@bunref_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. apply bytes_w0. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + 184) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun _ => False) (fun _ => True) c HJc ltac:(lia) ltac:(intros y; right; tauto) ltac:(intros y []) ltac:(intros m'' _ y []) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. rewrite G9, G18 in HJ2. exists fx2, regs2, mem2. split; [reflexivity | exact HJ2].
Qed.

Lemma step_L : forall i, In i [1; 2; 3; 4; 5; 6; 7] -> (forall y, f + (184 + 8 * i) <= y < f + (184 + 8 * i) + 8 -> zr y) -> forall (fxk : FPState) regsk memk, J (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + (176 + 8 * i))) fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom src0segs)) md) (JS 248 (184 + 8 * i) FU_LOOP).
Proof.
intros i Hi HZ. assert (Hi7 : 1 <= i <= 7) by (cbn [In] in Hi; lia). intros fxk regsk memk HJ. set (w9 := Z_to_bv 64 (f + 248)) in *. set (w18 := Z_to_bv 64 (f + (176 + 8 * i))) in *. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fc0 i) (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | exact (lregs_ok regsk _ xs _ f J8 FR J9 J18) | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fc0 i) FU_LOOP 200 BU_ENTRY (fst (fc_r i)) (snd (fc_r i)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fc_ok i Hi) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_LOOP) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + (184 + 8 * i)) by (apply (a_val regsk regsc _ xs ((184 + 8 * i)) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
assert (G9 : getr regsc 9 = Z_to_bv 64 (f + 248)) by (rewrite (RG 9%bv _ ltac:(cbn; tauto)); exact (soff8 regsk _ xs 248 f J8 FR)).
assert (G18 : getr regsc 18 = Z_to_bv 64 (f + (184 + 8 * i))) by (rewrite (RG 18%bv _ ltac:(cbn; tauto)); exact (soff8 regsk _ xs (184 + 8 * i) f J8 FR)).
eapply SR_mono.
{ apply (@bunref_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. apply bytes_w0. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + (184 + 8 * i)) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun _ => False) (fun _ => True) c HJc ltac:(lia) ltac:(intros y; right; tauto) ltac:(intros y []) ltac:(intros m'' _ y []) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. rewrite G9, G18 in HJ2. exists fx2, regs2, mem2. split; [reflexivity | exact HJ2].
Qed.

Lemma step_D : (forall y, f + 248 <= y < f + 260 -> zr y) -> forall (fxk : FPState) regsk memk, J (Z_to_bv 64 (f + 248)) (Z_to_bv 64 (f + 240)) fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom src0segs)) md) (JD FU_R3).
Proof.
intros HZ. intros fxk regsk memk HJ. set (w9 := Z_to_bv 64 (f + 248)) in *. set (w18 := Z_to_bv 64 (f + 240)) in *. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fd0) (@mkst fxk regsk (Z_to_bv 64 FU_LOOP) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | exact (lregs_ok regsk _ xs _ f J8 FR J9 J18) | |]; fold E.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [ro_cell4 r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B8v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
    constructor; [|constructor]. apply (chunkv4_ok E _ _ 256 (SLit 0) 0); [lia | reflexivity |].
    intros k Hk. rewrite le_byte0. destruct (M3 (f + 256 + Z.of_nat k) ltac:(lia)) as [_ Eq]. exact (eq_trans Eq (Zfr (f + 256 + Z.of_nat k) (HZ (f + 256 + Z.of_nat k) ltac:(lia)))).
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, pf8. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW8. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regsk memk md xs (fd0) FU_LOOP 200 FP_ENTRY (fst (fd_r)) (snd (fd_r)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fd_ok) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & Hy). cbn [ss_mem fd0 In] in Hr. destruct Hr as [<- | []]. cbn [ro_cell4 r_base r_wlo r_whi] in Hy. lia. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R3) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 248) by (apply (a_val regsk regsc _ xs (248) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@freep_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 0 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. exact (J_cell0 _ _ fxc regsc memc (f + 248) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)). }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 0 (fun y => f + 248 <= y < f + 248 + 8) (fun m' => cell0 m' (f + 248) 8) c HJc ltac:(lia) ltac:(intros y; lia) ltac:(intros y Hy; cbv beta in Hy; apply HZ; lia) ltac:(intros m'' HR y Hy; cbv beta in Hy, HR; replace y with (f + 248 + (y - (f + 248))) by lia; apply HR; lia) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

Lemma step_E : (forall y, f + 312 <= y < f + 320 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R3) memk (seg_rom src0segs)) md) (JD FU_R4).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fe0 FU_R3) (@mkst fxk regsk (Z_to_bv 64 FU_R3) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R3) FU_R3 200 DICT_FREE (fst (fe_r FU_R3 DICT_FREE)) (snd (fe_r FU_R3 DICT_FREE)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fe_ok3) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R4) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 312) by (apply (a_val regsk regsc _ xs (312) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@dict_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. exact (J_cell0 _ _ fxc regsc memc (f + 312) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun y => f + 312 <= y < f + 312 + 8) (fun m' => cell0 m' (f + 312) 8) c HJc ltac:(lia) ltac:(intros y; lia) ltac:(intros y Hy; cbv beta in Hy; apply HZ; lia) ltac:(intros m'' HR y Hy; cbv beta in Hy, HR; replace y with (f + 312 + (y - (f + 312))) by lia; apply HR; lia) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

Lemma step_F : (forall y, f + 328 <= y < f + 336 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R4) memk (seg_rom src0segs)) md) (JD FU_R5).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fe0 FU_R4) (@mkst fxk regsk (Z_to_bv 64 FU_R4) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R4) FU_R4 200 BU_ENTRY (fst (fe_r FU_R4 BU_ENTRY)) (snd (fe_r FU_R4 BU_ENTRY)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fe_ok4) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R5) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 328) by (apply (a_val regsk regsc _ xs (328) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@bunref_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. apply bytes_w0. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + 328) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun _ => False) (fun _ => True) c HJc ltac:(lia) ltac:(intros y; right; tauto) ltac:(intros y []) ltac:(intros m'' _ y []) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

Lemma step_G : (forall y, f + 336 <= y < f + 344 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R5) memk (seg_rom src0segs)) md) (JD FU_R6).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fe0 FU_R5) (@mkst fxk regsk (Z_to_bv 64 FU_R5) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R5) FU_R5 200 BU_ENTRY (fst (fe_r FU_R5 BU_ENTRY)) (snd (fe_r FU_R5 BU_ENTRY)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fe_ok5) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R6) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 336) by (apply (a_val regsk regsc _ xs (336) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@bunref_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. apply bytes_w0. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + 336) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun _ => False) (fun _ => True) c HJc ltac:(lia) ltac:(intros y; right; tauto) ltac:(intros y []) ltac:(intros m'' _ y []) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

Lemma step_H : (forall y, f + 376 <= y < f + 384 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R6) memk (seg_rom src0segs)) md) (JD FU_R7).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fe0 FU_R6) (@mkst fxk regsk (Z_to_bv 64 FU_R6) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R6) FU_R6 200 RU_ENTRY (fst (fe_r FU_R6 RU_ENTRY)) (snd (fe_r FU_R6 RU_ENTRY)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fe_ok6) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & _). exact Hr. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R7) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 376) by (apply (a_val regsk regsc _ xs (376) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@runref_null_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 32 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. apply bytes_w0. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + 376) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 32 (fun _ => False) (fun _ => True) c HJc ltac:(lia) ltac:(intros y; right; tauto) ltac:(intros y []) ltac:(intros m'' _ y []) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

Lemma step_I : (forall y, f + 384 <= y < f + 408 -> zr y) -> forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R7) memk (seg_rom src0segs)) md) (JD FU_R8).
Proof.
intros HZ. intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & _ & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (EW8 : bv_unsigned (ew E 8) = f).
{ unfold E. rewrite (h_ew_r regsk _ xs 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite J8. apply U64g. exact FR. }
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (HS0 : st_okF src0segs E (fi0) (@mkst fxk regsk (Z_to_bv 64 FU_R7) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [ro_cell8 r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B8v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
    constructor; [|constructor]. apply (chunkv8_ok E _ _ 96 (SOff 8 0) f); [lia | rewrite denot_off0; rewrite <- EW8; symmetry; apply Z_to_bv_bv_unsigned |].
    intros k Hk. destruct (M3 (f + 96 + Z.of_nat k) ltac:(lia)) as [_ Eq]. exact (eq_trans Eq (Hself k Hk)).
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, pf8. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW8. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regsk memk md xs (fi0) FU_R7 200 CHL_UNINIT (fst (fi_r)) (snd (fi_r)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) (fi_ok) (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x).
{ intros x. apply F1. intros (r & Hr & Hy). cbn [ss_mem fi0 In] in Hr. destruct Hr as [<- | []]. cbn [ro_cell8 r_base r_wlo r_whi] in Hy. lia. }
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R8) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Ac : bv_unsigned (getr regsc 10) = f + 384) by (apply (a_val regsk regsc _ xs (384) f J8 FR (RG 10%bv _ ltac:(cbn; tauto))); lia).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as HJc.
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@chl0_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 16 HJc Hrc ltac:(lia)).
  - rewrite Ac. lia.
  - rewrite Ac. intros k Hk. exact (proj1 ((J_cell0 _ _ fxc regsc memc (f + 384) 24 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k Hk)).
  - rewrite Ac. intros k Hk. exact (proj2 ((J_cell0 _ _ fxc regsc memc (f + 384) 24 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)) k ltac:(lia))).
  - rewrite Ac, SPc. lia. }
intros c Hc. try rewrite Ac in Hc.
destruct (J_step _ _ fxc regsc memc 16 (fun y => f + 384 <= y < f + 384 + 24) (fun m' => cell0 m' (f + 384) 24) c HJc ltac:(lia) ltac:(intros y; lia) ltac:(intros y Hy; cbv beta in Hy; apply HZ; lia) ltac:(intros m'' HR y Hy; cbv beta in Hy, HR; replace y with (f + 384 + (y - (f + 384))) by lia; apply HR; lia) Hc) as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

(* ---------- the prologue and av_frame_side_data_free ---------- *)
Lemma step_A : (forall y, f + 264 <= y < f + 276 -> zr y) -> SR src0segs (mkCfg (@mkst fx0 regs (Z_to_bv 64 FU_ENTRY) mem (seg_rom src0segs)) md) (JD FU_R1).
Proof.
intros HZ. pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regs (@fp_regs fx0) xs).
assert (R5 : forall n : nat, (n < 32)%nat -> ew E n = getr regs (Z_to_bv 5 (Z.of_nat n))) by (intros n Hn; exact (h_ew_r regs _ xs n Hn)).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (rewrite (R5 2%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = f) by (rewrite (R5 10%nat ltac:(lia)); reflexivity).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (HS0 : st_okF src0segs E fa0 (@mkst fx0 regs (Z_to_bv 64 FU_ENTRY) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm0 | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [stkr r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B2v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs fa0 FU_ENTRY 200 SD_FREE (fst fa_r) (snd fa_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) fa_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (L5 : forall n : nat, (n < 32)%nat -> forall q : reg, q = Z_to_bv 5 (Z.of_nat n) -> sv_denot E (SOff n 0) = getr regs q)
  by (intros n Hn q ->; rewrite denot_off0; exact (R5 n Hn)).
assert (U5 : forall q : reg, 0 <= bv_unsigned (getr regs q) < 2 ^ 64) by (intros q; pose proof (bv_unsigned_in_range 64 (getr regs q)) as Q; unfold bv_modulus in Q; exact Q).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_R1) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Gc2 : getr regsc 2 = Z_to_bv 64 (sp - 48)) by (rewrite (RG 2%bv _ ltac:(cbn; tauto)); cbn [sv_denot]; rewrite EW2; reflexivity).
assert (Gc8 : getr regsc 8 = Z_to_bv 64 f).
{ rewrite (RG 8%bv _ ltac:(cbn; tauto)), (L5 10%nat ltac:(lia) 10%bv ltac:(apply bv_eq; reflexivity)). symmetry. apply Z_to_bv_bv_unsigned. }
assert (A10 : bv_unsigned (getr regsc 10) = f + 264) by (rewrite (RG 10%bv _ ltac:(cbn; tauto)); cbn [sv_denot]; rewrite EW10; apply U64g; lia).
assert (A11 : bv_unsigned (getr regsc 11) = f + 272) by (rewrite (RG 11%bv _ ltac:(cbn; tauto)); cbn [sv_denot]; rewrite EW10; apply U64g; lia).
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & Hc1). cbn [stkr r_base r_wlo r_whi r_chunks] in Hw1, Hc1. rewrite B2v in Hw1, Hc1.
unfold fu_cs in Hc1. cbn [map fst snd] in Hc1. rewrite Forall_forall in Hc1.
assert (FS1 : forall x : word, ~ (sp - 48 <= bv_unsigned x < sp) -> memc x = mem x).
{ intros x Hx. apply F1. intros (r & Hr & Hy). cbn [ss_mem fa0 In] in Hr. destruct Hr as [<- | []].
  cbn [stkr r_base r_wlo r_whi] in Hy. rewrite B2v in Hy. clear - Hx Hy. lia. }
assert (SVc : forall (o : Z) (n : nat) (q : reg), (n < 32)%nat -> q = Z_to_bv 5 (Z.of_nat n) -> In (mkChunk o (CVal 8 (SOff n 0))) [mkChunk (-40) (CVal 8 (SOff 19 0)); mkChunk (-32) (CVal 8 (SOff 18 0)); mkChunk (-24) (CVal 8 (SOff 9 0)); mkChunk (-16) (CVal 8 (SOff 8 0)); mkChunk (-8) (CVal 8 (SOff 1 0))] ->
   word_mem src0segs memc (sp + o) (bv_unsigned (getr regs q))).
{ intros o n q Hn Hq Hin. apply (chunk_fld8 E memc sp o (SOff n 0) _ (U5 q)); [rewrite (L5 n Hn q Hq); symmetry; apply Z_to_bv_bv_unsigned | exact (Hc1 _ Hin)]. }
assert (HJc : J (getr regsc 9) (getr regsc 18) fxc regsc memc).
{ split; [exact Hfrmc|]. split; [exact Hfc|]. split; [exact Gc2|]. split; [exact Gc8|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact RC|].
  split; [intros x H1 H2; apply FS1; lia|].
  split.
  { unfold SV.
    split; [replace (sp - 40) with (sp + -40) by lia; apply (SVc (-40) 19%nat 19%bv); [lia | apply bv_eq; reflexivity | cbn [In]; tauto]|].
    split; [replace (sp - 32) with (sp + -32) by lia; apply (SVc (-32) 18%nat 18%bv); [lia | apply bv_eq; reflexivity | cbn [In]; tauto]|].
    split; [replace (sp - 24) with (sp + -24) by lia; apply (SVc (-24) 9%nat 9%bv); [lia | apply bv_eq; reflexivity | cbn [In]; tauto]|].
    split; [replace (sp - 16) with (sp + -16) by lia; apply (SVc (-16) 8%nat 8%bv); [lia | apply bv_eq; reflexivity | cbn [In]; tauto]|].
    replace (sp - 8) with (sp + -8) by lia; apply (SVc (-8) 1%nat 1%bv); [lia | apply bv_eq; reflexivity | cbn [In]; tauto]. }
  split.
  { intros y Hy. assert (Ey : memc (Z_to_bv 64 y) = mem (Z_to_bv 64 y)) by (apply FS1; rewrite U64g by lia; lia).
    split; [exact (wr_eq mem memc y Ey (Wfr y Hy)) | exact (mb_keep mem memc y Ey)]. }
  intros y Hy. destruct (Z_lt_dec y (sp - 48)) as [L1|G1].
  - exact (wr_eq mem memc y (FS1 (Z_to_bv 64 y) ltac:(rewrite U64g by lia; lia)) (Wstk y Hy)).
  - replace y with (sp + (y - sp)) by lia. apply Hw1. lia. }
assert (Hrc : Hoare.ret_ok (getr regsc 1)) by (rewrite Gc1; unfold Hoare.ret_ok; apply bv_eq; vm_compute; reflexivity).
pose proof (J_sp _ _ _ _ _ HJc) as SPc.
eapply SR_mono.
{ apply (@sdfree0_m native_image_ctx fxc regsc memc md).
  - exact (mpre_c _ _ fxc regsc memc 64 HJc Hrc ltac:(lia)).
  - rewrite A10. lia.
  - rewrite A11. lia.
  - rewrite A10. exact (J_cell0 _ _ fxc regsc memc (f + 264) 8 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)).
  - rewrite A11. exact (J_cell0 _ _ fxc regsc memc (f + 272) 4 HJc ltac:(intros k' Hk'; apply HZ; lia) ltac:(lia) ltac:(lia)).
  - rewrite A10, SPc. lia.
  - rewrite A11, SPc. lia.
  - rewrite A10, A11. lia. }
intros c Hc. rewrite A10, A11 in Hc.
destruct (J_step _ _ fxc regsc memc 64 (fun y => (f + 264 <= y < f + 264 + 8) \/ (f + 272 <= y < f + 272 + 4)) (fun m' => cell0 m' (f + 264) 8 /\ cell0 m' (f + 272) 4) c HJc ltac:(lia) ltac:(intros y; lia)
   ltac:(intros y Hy; cbv beta in Hy; apply HZ; lia)
   ltac:(intros m'' HR y Hy; cbv beta in Hy, HR; destruct HR as [R1 R2]; destruct Hy as [Hy|Hy]; [replace y with (f + 264 + (y - (f + 264))) by lia; apply R1; lia | replace y with (f + 272 + (y - (f + 272))) by lia; apply R2; lia]) Hc)
  as (fx2 & regs2 & mem2 & -> & HJ2).
rewrite Gc1. exists fx2, regs2, mem2, (getr regsc 9), (getr regsc 18). split; [reflexivity | exact HJ2].
Qed.

(* ---------- memset(frame, 0, 424) ---------- *)
Definition JZ (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 FU_R9) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx0) r) /\
  getr regs' 2 = Z_to_bv 64 (sp - 48) /\ getr regs' 8 = Z_to_bv 64 f /\
  (forall i, In i rest2 -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\
  (forall x : word, ~ (f <= bv_unsigned x < f + 424) -> ~ (sp - 112 <= bv_unsigned x < sp) -> mem' x = mem x) /\
  SV mem' /\
  (forall y, f <= y < f + 424 -> writable_at src0segs mem' y /\ mbyte src0segs mem' y = Some (Z_to_bv 8 0)) /\
  (forall y, sp - 112 <= y < sp -> writable_at src0segs mem' y).
Ltac ne := let Q := fresh in intros Q; apply (f_equal bv_unsigned) in Q; vm_compute in Q; discriminate.
Lemma step_M : forall w9 w18 (fxk : FPState) regsk memk, J w9 w18 fxk regsk memk ->
  SR src0segs (mkCfg (@mkst fxk regsk (Z_to_bv 64 FU_R8) memk (seg_rom src0segs)) md) JZ.
Proof.
intros w9 w18 fxk regsk memk HJ. pose proof HJ as (Jf & Jfr & J2 & J8 & J9 & J18 & JR & (M1 & MS & M3 & M4)).
pose proof f_rng as FR.
set (xs := fun _ : nat => Z_to_bv 64 0). set (E := h_env regsk (@fp_regs fxk) xs).
assert (HS0 : st_okF src0segs E (fe0 FU_R8) (@mkst fxk regsk (Z_to_bv 64 FU_R8) memk (seg_rom src0segs))).
{ apply okF_start; [exact Jf | apply h_regs_ok | split; [vm_compute; reflexivity|]; split; [constructor | cbn; tauto] | split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? [])] | cbn; tauto]]. }
apply (frag_SR regsk memk md xs (fe0 FU_R8) FU_R8 200 FU_JAL (fst (fe_r FU_R8 FU_JAL)) (snd (fe_r FU_R8 FU_JAL)) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) fj_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (Mc : forall x, memc x = memk x) by (intros x; apply F1; intros (r & Hr & _); exact Hr).
assert (Gc2 : getr regsc 2 = getr regsk 2) by (apply (reg_keep regsk regsc _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc8 : getr regsc 8 = getr regsk 8) by (apply (reg_keep regsk regsc _ xs _ 8%nat 8%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (Gc1 : getr regsc 1 = Z_to_bv 64 FU_AUIPC) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Gc10 : getr regsc 10 = Z_to_bv 64 f) by (rewrite (RG 10%bv _ ltac:(cbn; tauto)); exact (eq_trans (soff8 regsk _ xs 0 f J8 FR) (f_equal (Z_to_bv 64) (Z.add_0_r f)))).
assert (Gc11 : getr regsc 11 = Z_to_bv 64 0) by (rewrite (RG 11%bv _ ltac:(cbn; tauto)); reflexivity).
assert (Gc12 : getr regsc 12 = Z_to_bv 64 424) by (rewrite (RG 12%bv _ ltac:(cbn; tauto)); reflexivity).
pose proof (J_frag w9 w18 fxk regsk memk fxc regsc memc HJ Hfrmc Hfc Gc2 Gc8 RC Mc) as (Kf & Kfr & K2 & K8 & _ & _ & KR & (N1 & NS & N3 & N4)).
eapply SR_step; [exact Hh | exact Hl | reflexivity | |].
{ rewrite (@step_jalr_link fxc src0segs regsc _ memc _ FU_W_JAL 1%bv 1%bv FU_I12 (getr regsc 1) fetch_fu_jal fu_e fu_d_jal eq_refl eq_refl).
  rewrite Gc1, (proj1 fu_v_jal), (proj2 fu_v_jal). reflexivity. }
set (regsm := regupd regsc 1 (Z_to_bv 64 FU_R9)).
assert (Gm : forall r : reg, r <> 1%bv -> getr regsm r = getr regsc r) by (intros r Hr; apply getr_other; exact Hr).
assert (Gm1 : getr regsm 1 = Z_to_bv 64 FU_R9) by (apply getr_same; intros Q; apply (f_equal bv_unsigned) in Q; vm_compute in Q; discriminate).
assert (Hst : store_ok src0segs memc (Z_to_bv 64 f) 424 = true).
{ apply writable_store_ok; [lia | lia |]. intros x Hx. exact (proj1 (N3 x ltac:(lia))). }
destruct (@src0_memset_pointwise native_image_ctx fxc (Z_to_bv 64 f) (Z_to_bv 64 0) (Z_to_bv 64 424) 424%nat memc (seg_rom src0segs) regsm
   ltac:(rewrite Gm by (intros Q; apply (f_equal bv_unsigned) in Q; vm_compute in Q; discriminate); exact Gc10)
   ltac:(rewrite Gm by (intros Q; apply (f_equal bv_unsigned) in Q; vm_compute in Q; discriminate); exact Gc11)
   ltac:(rewrite Gm by (intros Q; apply (f_equal bv_unsigned) in Q; vm_compute in Q; discriminate); exact Gc12)
   ltac:(vm_compute; reflexivity) Hst ltac:(rewrite U64g by lia; lia)) as (regs' & mem' & Hms & Hin & Hout & _ & Qr).
rewrite (U64g f FR) in Hin, Hout. change (Z.of_nat 424) with 424 in Hin, Hout.
eapply SR_msteps; [exact Hh | exact Hl | exact Hms|]. apply SR_ret.
rewrite Gm1. replace (v_jalr (Z_to_bv 64 FU_R9) 0) with (Z_to_bv 64 FU_R9) by (apply bv_eq; vm_compute; reflexivity).
assert (Q2 : getr regs' 2 = getr regsc 2) by (rewrite Qr by ne; apply Gm; ne).
assert (Q8 : getr regs' 8 = getr regsc 8) by (rewrite Qr by ne; apply Gm; ne).
assert (QR : forall i, In i rest2 -> getr regs' (nat_to_reg i) = getr regsc (nat_to_reg i)).
{ intros i Hi. unfold rest2 in Hi. cbn [In] in Hi. repeat (destruct Hi as [<- | Hi]; [rewrite Qr by ne; apply Gm; ne|]). destruct Hi. }
exists fxc, regs', mem'. split; [reflexivity|]. split; [exact Kf|]. split; [exact Kfr|].
split; [exact (eq_trans Q2 K2)|]. split; [exact (eq_trans Q8 K8)|]. split; [intros i Hi; exact (eq_trans (QR i Hi) (KR i Hi))|].
assert (Eo : forall y, 0 <= y < 2 ^ 64 -> ~ (f <= y < f + 424) -> mem' (Z_to_bv 64 y) = memc (Z_to_bv 64 y)) by (intros y Hy Hn; apply Hout; rewrite U64g by exact Hy; exact Hn).
split; [intros x H1 H2; rewrite (Hout x H1); exact (N1 x H1 H2)|].
split.
{ destruct NS as (S1 & S2 & S3 & S4 & S5). repeat split; (eapply wm_keep; [intros y Hy; apply Eo; lia | assumption]). }
split.
{ intros y Hy. assert (Ey : mem' (Z_to_bv 64 y) = Some (Z_to_bv 8 0)) by (apply Hin; rewrite U64g by lia; exact Hy).
  split; [unfold writable_at, wview; rewrite Ey; discriminate | unfold mbyte; rewrite Ey; reflexivity]. }
intros y Hy. exact (wr_eq memc mem' y (Eo y ltac:(lia) ltac:(lia)) (N4 y Hy)).
Qed.

(* ---------- the defaults and the epilogue ---------- *)
Lemma step_K : forall c, JZ c -> SR src0segs c (@mret native_image_ctx fx0 regs mem md 112 (fun y => f <= y < f + 424) (fun m' => frame_dflt m' f)).
Proof.
intros c (fxk & regsk & memk & -> & Kf & Kfr & K2 & K8 & KR & N1 & (S1 & S2 & S3 & S4 & S5) & N3 & N4).
pose proof f_rng as FR.
set (xs := fun i : nat => match i with 0%nat => getr regs 19 | 1%nat => getr regs 18 | 2%nat => getr regs 9 | 3%nat => getr regs 8 | _ => getr regs 1 end).
set (E := h_env regsk (@fp_regs fxk) xs).
assert (R5 : forall n : nat, (n < 32)%nat -> ew E n = getr regsk (Z_to_bv 5 (Z.of_nat n))) by (intros n Hn; exact (h_ew_r regsk _ xs n Hn)).
assert (EW2 : bv_unsigned (ew E 2) = sp - 48).
{ rewrite (R5 2%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 2)) with (2%bv : reg) by (apply bv_eq; reflexivity). rewrite K2. apply U64g. lia. }
assert (EW8 : bv_unsigned (ew E 8) = f).
{ rewrite (R5 8%nat ltac:(lia)). replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite K8. apply U64g. exact FR. }
assert (B2v : base_val E (Some 2%nat) = sp - 48) by exact EW2.
assert (B8v : base_val E (Some 8%nat) = f) by exact EW8.
assert (X0 : ew E aS3 = getr regs 19) by exact (h_ew_x regsk _ xs 0).
assert (X1 : ew E aS2 = getr regs 18) by exact (h_ew_x regsk _ xs 1).
assert (X2 : ew E aS1 = getr regs 9) by exact (h_ew_x regsk _ xs 2).
assert (X3 : ew E aS0 = getr regs 8) by exact (h_ew_x regsk _ xs 3).
assert (X4 : ew E aRA = getr regs 1) by exact (h_ew_x regsk _ xs 4).
assert (U5 : forall q : reg, 0 <= bv_unsigned (getr regs q) < 2 ^ 64) by (intros q; pose proof (bv_unsigned_in_range 64 (getr regs q)) as Q; unfold bv_modulus in Q; exact Q).
assert (DX : forall (n : nat) (q : reg), ew E n = getr regs q -> sv_denot E (SOff n 0) = Z_to_bv 64 (bv_unsigned (getr regs q)))
  by (intros n q Hq; rewrite denot_off0, Hq; symmetry; apply Z_to_bv_bv_unsigned).
assert (HS0 : st_okF src0segs E fk0 (@mkst fxk regsk (Z_to_bv 64 FU_R9) memk (seg_rom src0segs))).
{ apply okF_start; [exact Kf | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]]]]]];
        unfold region_ok; cbn [fk_stk fw r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B8v;
        (split; [lia|]; split; [lia|]; split; [intros o Ho; first [exact (proj1 (N3 (f + o) ltac:(lia))) | lia]|]); try constructor.
      * apply (chunkv8_ok E _ _ 8 (SOff aS3 0) _ (U5 19%bv) (DX _ _ X0)). replace (sp - 48 + 8) with (sp - 40) by lia. exact S1.
      * constructor; [|constructor; [|constructor; [|constructor; [|constructor]]]].
        -- apply (chunkv8_ok E _ _ 16 (SOff aS2 0) _ (U5 18%bv) (DX _ _ X1)). replace (sp - 48 + 16) with (sp - 32) by lia. exact S2.
        -- apply (chunkv8_ok E _ _ 24 (SOff aS1 0) _ (U5 9%bv) (DX _ _ X2)). replace (sp - 48 + 24) with (sp - 24) by lia. exact S3.
        -- apply (chunkv8_ok E _ _ 32 (SOff aS0 0) _ (U5 8%bv) (DX _ _ X3)). replace (sp - 48 + 32) with (sp - 16) by lia. exact S4.
        -- apply (chunkv8_ok E _ _ 40 (SOff aRA 0) _ (U5 1%bv) (DX _ _ X4)). replace (sp - 48 + 40) with (sp - 8) by lia. exact S5.
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [fk_stk fw r_base r_lo r_hi]. rewrite ?B2v, ?B8v. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf8. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW8. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r.
    assert ((sp - 48) mod 16 = 0) by (replace (sp - 48) with (sp + (-3) * 16) by lia; rewrite Z_mod_plus_full; exact Hal). repeat split; lia. }
apply (frag_SR regsk memk md xs fk0 FU_R9 200 FU_RET (fst fk_r) (snd fk_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) fk_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fxc regsc memc Hfrmc Hfc RG RC HM F1. fold E in RG, HM, F1.
assert (G1 : getr regsc 1 = getr regs 1) by (rewrite (RG 1%bv _ ltac:(cbn; tauto)), denot_off0; exact X4).
assert (G2 : getr regsc 2 = getr regs 2).
{ rewrite (RG 2%bv _ ltac:(cbn; tauto)). cbn [sv_denot]. rewrite EW2. replace (sp - 48 + 48) with sp by lia. unfold sp, spZ. apply Z_to_bv_bv_unsigned. }
assert (G8 : getr regsc 8 = getr regs 8) by (rewrite (RG 8%bv _ ltac:(cbn; tauto)), denot_off0; exact X3).
assert (G9 : getr regsc 9 = getr regs 9) by (rewrite (RG 9%bv _ ltac:(cbn; tauto)), denot_off0; exact X2).
assert (G18 : getr regsc 18 = getr regs 18) by (rewrite (RG 18%bv _ ltac:(cbn; tauto)), denot_off0; exact X1).
assert (G19 : getr regsc 19 = getr regs 19) by (rewrite (RG 19%bv _ ltac:(cbn; tauto)), denot_off0; exact X0).
assert (PR : regs_preserved regs regsc) by (apply (pres5 regs regsc G2 G8 G9 G18 G19); intros i Hi; exact (eq_trans (RC i Hi) (KR i Hi))).
apply (ret_SR regsc memc md FU_RET _ fetch_fu_ret Hh Hl ltac:(rewrite G1; exact Hret)).
exists fxc, regsc, memc. rewrite G1. split; [reflexivity|]. split; [exact Hfrmc|]. split; [intros r; exact (eq_trans (Hfc r) (Kfr r))|]. split; [exact PR|].
set (wr := fun o : Z => (96 <= o < 104) \/ (116 <= o < 120) \/ (124 <= o < 132) \/ (136 <= o < 160) \/ (276 <= o < 300) \/ (304 <= o < 312) \/ (408 <= o < 420)).
assert (FO : forall x : word, ~ (f <= bv_unsigned x < f + 424 /\ wr (bv_unsigned x - f)) -> memc x = memk x).
{ intros x Hx. apply F1. intros (r & Hr & Hy). apply Hx. cbn [ss_mem fk0 In] in Hr. unfold wr.
  destruct Hr as [<- | [<- | [<- | [<- | [<- | [<- | [<- | [<- | []]]]]]]]]; cbn [fk_stk fw r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B8v in Hy; clear - Hy; lia. }
destruct HM as (_ & Hok & _).
destruct (Forall_inv (Forall_inv_tail Hok)) as (_ & _ & Hw1 & Hc1). cbn [fw r_base r_wlo r_whi r_chunks] in Hw1, Hc1. rewrite B8v in Hw1, Hc1.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail Hok))) as (_ & _ & Hw2 & Hc2). cbn [fw r_base r_wlo r_whi r_chunks] in Hw2, Hc2. rewrite B8v in Hw2, Hc2.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hok)))) as (_ & _ & Hw3 & Hc3). cbn [fw r_base r_wlo r_whi r_chunks] in Hw3, Hc3. rewrite B8v in Hw3, Hc3.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hok))))) as (_ & _ & Hw4 & Hc4). cbn [fw r_base r_wlo r_whi r_chunks] in Hw4, Hc4. rewrite B8v in Hw4, Hc4.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hok)))))) as (_ & _ & Hw5 & Hc5). cbn [fw r_base r_wlo r_whi r_chunks] in Hw5, Hc5. rewrite B8v in Hw5, Hc5.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hok))))))) as (_ & _ & Hw6 & Hc6). cbn [fw r_base r_wlo r_whi r_chunks] in Hw6, Hc6. rewrite B8v in Hw6, Hc6.
destruct (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hok)))))))) as (_ & _ & Hw7 & Hc7). cbn [fw r_base r_wlo r_whi r_chunks] in Hw7, Hc7. rewrite B8v in Hw7, Hc7.
pose proof (chunk_fld8 E memc f 96 (SOff 8 0) f FR ltac:(rewrite denot_off0, <- EW8; symmetry; apply Z_to_bv_bv_unsigned) (Forall_inv Hc1)) as V96.
pose proof (chunk4_as8 E memc f 116 18446744073709551615 ltac:(lia) (Forall_inv Hc2)) as V116.
pose proof (chunk_fld4 E memc f 128 (SLit 1) 1 ltac:(lia) eq_refl (Forall_inv Hc3)) as V128.
pose proof (chunk_fld4 E memc f 124 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail Hc3))) as V124.
pose proof (chunk_fld8 E memc f 152 (SLit 4294967296) 4294967296 ltac:(lia) eq_refl (Forall_inv Hc4)) as V152.
pose proof (chunk_fld8 E memc f 144 (SLit NOPTSv) NOPTSv ltac:(unfold NOPTSv; lia) eq_refl (Forall_inv (Forall_inv_tail Hc4))) as V144.
pose proof (chunk_fld8 E memc f 136 (SLit NOPTSv) NOPTSv ltac:(unfold NOPTSv; lia) eq_refl (Forall_inv (Forall_inv_tail (Forall_inv_tail Hc4)))) as V136.
pose proof (chunk_fld4 E memc f 296 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv Hc5)) as V296.
pose proof (chunk_fld8 E memc f 288 (SLit 8589934594) 8589934594 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail Hc5))) as V288.
pose proof (chunk_fld8 E memc f 280 (SLit 8589934592) 8589934592 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail (Forall_inv_tail Hc5)))) as V280.
pose proof (chunk_fld4 E memc f 276 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail (Forall_inv_tail (Forall_inv_tail Hc5))))) as V276.
pose proof (chunk_fld8 E memc f 304 (SLit NOPTSv) NOPTSv ltac:(unfold NOPTSv; lia) eq_refl (Forall_inv Hc6)) as V304.
pose proof (chunk_fld4 E memc f 416 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv Hc7)) as V416.
pose proof (chunk_fld8 E memc f 408 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail Hc7))) as V408.
assert (UW : forall y, f <= y < f + 424 -> ~ wr (y - f) -> writable_at src0segs memc y /\ mbyte src0segs memc y = Some (Z_to_bv 8 0)).
{ intros y Hy Hn. assert (Ey : memc (Z_to_bv 64 y) = memk (Z_to_bv 64 y)) by (apply FO; rewrite U64g by lia; tauto).
  destruct (N3 y Hy) as [Q1 Q2]. split; [exact (wr_eq memk memc y Ey Q1) | exact (eq_trans (mb_keep memk memc y Ey) Q2)]. }
split.
{ intros x H1 H2. rewrite (FO x ltac:(tauto)). exact (N1 x H1 H2). }
split.
{ intros y Hy. exact (wr_eq memk memc y (FO (Z_to_bv 64 y) ltac:(rewrite U64g by lia; intros [Q _]; lia)) (N4 y Hy)). }
unfold frame_dflt.
split.
{ intros y Hy. replace y with (f + (y - f)) by lia. set (o := y - f). assert (Ho : 0 <= o < 424) by (unfold o; lia).
  destruct (Z_lt_dec o 96); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 104); [apply Hw1; lia|].
  destruct (Z_lt_dec o 116); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 120); [apply Hw2; lia|].
  destruct (Z_lt_dec o 124); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 132); [apply Hw3; lia|].
  destruct (Z_lt_dec o 136); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 160); [apply Hw4; lia|].
  destruct (Z_lt_dec o 276); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 300); [apply Hw5; lia|].
  destruct (Z_lt_dec o 304); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 312); [apply Hw6; lia|].
  destruct (Z_lt_dec o 408); [exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec o 420); [apply Hw7; lia|].
  exact (proj1 (UW (f + o) ltac:(lia) ltac:(unfold wr; lia))). }
split; [exact V96|]. split; [exact V116|]. split; [exact V128|]. split; [exact V136|]. split; [exact V144|]. split; [exact V152|].
split; [exact V280|]. split; [exact V288|]. split; [exact V304|].
intros y Hy Q1 Q2 Q3 Q4 Q5 Q6.
destruct (Z_lt_dec y (f + 124)); [exact (proj2 (UW y Hy ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec y (f + 128)); [exact (f4z memc (f + 124) V124 y ltac:(lia))|].
destruct (Z_lt_dec y (f + 276)); [exact (proj2 (UW y Hy ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec y (f + 280)); [exact (f4z memc (f + 276) V276 y ltac:(lia))|].
destruct (Z_lt_dec y (f + 296)); [lia|]. destruct (Z_lt_dec y (f + 300)); [exact (f4z memc (f + 296) V296 y ltac:(lia))|].
destruct (Z_lt_dec y (f + 408)); [exact (proj2 (UW y Hy ltac:(unfold wr; lia)))|]. destruct (Z_lt_dec y (f + 416)); [exact (w8z memc (f + 408) V408 y ltac:(lia))|].
destruct (Z_lt_dec y (f + 420)); [exact (f4z memc (f + 416) V416 y ltac:(lia))|]. exact (proj2 (UW y Hy ltac:(unfold wr; lia))).
Qed.

Theorem fu_empty_m : (forall y, zr0 y -> zr y) -> SR src0segs (mkCfg (@mkst fx0 regs (Z_to_bv 64 FU_ENTRY) mem (seg_rom src0segs)) md)
  (@mret native_image_ctx fx0 regs mem md 112 (fun y => f <= y < f + 424) (fun m' => frame_dflt m' f)).
Proof.
intros HZ0. assert (HZ : forall lo hi, 184 <= lo -> hi <= 408 -> (hi <= 260 \/ 264 <= lo /\ hi <= 276 \/ 312 <= lo /\ hi <= 320 \/ 328 <= lo /\ hi <= 344 \/ 376 <= lo) -> forall y, f + lo <= y < f + hi -> zr y) by (intros lo hi H1 H2 H3 y Hy; apply HZ0; unfold zr0; lia).
eapply SR_bind; [exact (step_A (HZ 264 276 ltac:(lia) ltac:(lia) ltac:(lia)))|]. intros c0 (fa & ra & ma & wa & wb & -> & Ha).
eapply SR_bind; [exact (step_B (HZ 184 192 ltac:(lia) ltac:(lia) ltac:(lia)) wa wb fa ra ma Ha)|]. intros c1 (f0 & r0 & m0 & -> & H0).
eapply SR_bind; [exact (step_L 1 ltac:(cbn [In]; tauto) (fun y Hy => HZ 192 200 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f0 r0 m0 H0)|]. intros d1 (f1 & r1 & m1 & -> & H1).
eapply SR_bind; [exact (step_L 2 ltac:(cbn [In]; tauto) (fun y Hy => HZ 200 208 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f1 r1 m1 H1)|]. intros d2 (f2 & r2 & m2 & -> & H2).
eapply SR_bind; [exact (step_L 3 ltac:(cbn [In]; tauto) (fun y Hy => HZ 208 216 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f2 r2 m2 H2)|]. intros d3 (f3 & r3 & m3 & -> & H3).
eapply SR_bind; [exact (step_L 4 ltac:(cbn [In]; tauto) (fun y Hy => HZ 216 224 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f3 r3 m3 H3)|]. intros d4 (f4 & r4 & m4 & -> & H4).
eapply SR_bind; [exact (step_L 5 ltac:(cbn [In]; tauto) (fun y Hy => HZ 224 232 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f4 r4 m4 H4)|]. intros d5 (f5 & r5 & m5 & -> & H5).
eapply SR_bind; [exact (step_L 6 ltac:(cbn [In]; tauto) (fun y Hy => HZ 232 240 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f5 r5 m5 H5)|]. intros d6 (f6 & r6 & m6 & -> & H6).
eapply SR_bind; [exact (step_L 7 ltac:(cbn [In]; tauto) (fun y Hy => HZ 240 248 ltac:(lia) ltac:(lia) ltac:(lia) y ltac:(lia)) f6 r6 m6 H6)|]. intros d7 (f7 & r7 & m7 & -> & H7).
eapply SR_bind; [exact (step_D (HZ 248 260 ltac:(lia) ltac:(lia) ltac:(lia)) f7 r7 m7 H7)|]. intros e0 (g0 & s0 & n0 & u0 & v0 & -> & K0).
eapply SR_bind; [exact (step_E (HZ 312 320 ltac:(lia) ltac:(lia) ltac:(lia)) u0 v0 g0 s0 n0 K0)|]. intros e1 (g1 & s1 & n1 & u1 & v1 & -> & K1).
eapply SR_bind; [exact (step_F (HZ 328 336 ltac:(lia) ltac:(lia) ltac:(lia)) u1 v1 g1 s1 n1 K1)|]. intros e2 (g2 & s2 & n2 & u2 & v2 & -> & K2).
eapply SR_bind; [exact (step_G (HZ 336 344 ltac:(lia) ltac:(lia) ltac:(lia)) u2 v2 g2 s2 n2 K2)|]. intros e3 (g3 & s3 & n3 & u3 & v3 & -> & K3).
eapply SR_bind; [exact (step_H (HZ 376 384 ltac:(lia) ltac:(lia) ltac:(lia)) u3 v3 g3 s3 n3 K3)|]. intros e4 (g4 & s4 & n4 & u4 & v4 & -> & K4).
eapply SR_bind; [exact (step_I (HZ 384 408 ltac:(lia) ltac:(lia) ltac:(lia)) u4 v4 g4 s4 n4 K4)|]. intros e5 (g5 & s5 & n5 & u5 & v5 & -> & K5).
eapply SR_bind; [exact (step_M u5 v5 g5 s5 n5 K5)|]. intros cz Hz. exact (step_K cz Hz).
Qed.
End fu.
End NativeWorldImage.
Print Assumptions fu_empty_m.
