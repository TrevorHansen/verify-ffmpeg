(* Experiment 17: machine-level results for the NULL paths of the release functions. *)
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
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







Require NativeWorld.Lib.Reusable.YN09.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation src0tbl := NativeWorld.YH00.src0tbl (only parsing).
Local Notation src0tbl_ok := (@NativeWorld.YH00.src0tbl_ok native_image_ctx) (only parsing).

(* ---------- one engine fragment, generically ---------- *)
Lemma rest2_ok : forall i, In i rest2 -> (i < 32)%nat /\ nat_to_reg i = Z_to_bv 5 (Z.of_nat i) /\ callee_saved (Z.of_nat i).
Proof.
intros i Hi. unfold rest2 in Hi. cbn [In] in Hi.
repeat (destruct Hi as [<- | Hi]; [split; [lia | split; [apply bv_eq; reflexivity | unfold callee_saved; cbn; lia]]|]). destruct Hi.
Qed.
Lemma frag_SR : forall {fx : FPState} regs mem md xs ss0 p n q rs st l rest M (Q : config -> Prop),
  m_halted md = None -> m_vm_lazy md = [] -> ss_pc ss0 = p ->
  st_okF src0segs (h_env regs (@fp_regs fx) xs) ss0 (@mkst fx regs (Z_to_bv 64 p) mem (seg_rom src0segs)) ->
  sym_run_toY src0segs src0tbl n q ss0 = (rs, st) -> fok rs st q l rest M ->
  (forall i, In i rest -> (i < 32)%nat /\ nat_to_reg i = Z_to_bv 5 (Z.of_nat i)) ->
  (forall (fx' : FPState) regs' mem', frm_zero (@fp_csr fx') -> (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx) r) ->
     (forall (r : reg) e, In (r, e) l -> getr regs' r = sv_denot (h_env regs (@fp_regs fx) xs) e) ->
     (forall i, In i rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) ->
     mem_ok src0segs (h_env regs (@fp_regs fx) xs) mem' M ->
     (forall x : word, ~ in_wrange (h_env regs (@fp_regs fx) xs) (ss_mem ss0) (bv_unsigned x) -> mem' x = mem x) ->
     SR src0segs (mkCfg (@mkst fx' regs' (Z_to_bv 64 q) mem' (seg_rom src0segs)) md) Q) ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 p) mem (seg_rom src0segs)) md) Q.
Proof.
intros fx regs mem md xs ss0 p n q rs st l rest M Q Hh Hl Hp HS0 Hr (S1 & P1 & V1 & FR & CL & CR & CM) Hrest K. subst p.
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok n q _ ss0 rs st _ HS0 Hr) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|].
destruct (okF_end regs _ xs _ ms1 K1 V1 FR) as (Hms & Q5 & Qf & Q7 & Q8). rewrite P1 in Hms. rewrite CM in Q8.
rewrite Hms. apply K; [exact Q5 | exact Qf | | | exact Q8 | exact F1].
- intros r e Hin. exact (rd_reg _ _ _ _ r e Q7 CL Hin).
- intros i Hi. destruct (Hrest i Hi) as [Hlt Hreg]. rewrite forallb_forall in CR. pose proof (CR i Hi) as Qe. apply sv_eqb_eq in Qe.
  rewrite (Q7 _), Qe. exact (h5 regs _ xs i _ Hlt Hreg).
Qed.

(* a plain ret *)
Lemma ret_SR : forall {fx : FPState} regs mem md pc (Q : config -> Prop),
  fetch_word src0segs (Z_to_bv 64 pc) = Some RU_W_RET -> m_halted md = None -> m_vm_lazy md = [] ->
  Hoare.ret_ok (getr regs 1) ->
  Q (mkCfg (@mkst fx regs (getr regs 1) mem (seg_rom src0segs)) md) ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 pc) mem (seg_rom src0segs)) md) Q.
Proof.
intros fx regs mem md pc Q Hf Hh Hl Hret HQ.
eapply SR_step; [exact Hh | exact Hl | reflexivity | |].
- rewrite (@step_jalr_x0 fx src0segs regs _ mem _ RU_W_RET 1%bv 0%bv (getr regs 1) Hf (proj1 (proj2 ru_e)) ru_d_ret eq_refl). reflexivity.
- apply SR_ret. replace (v_jalr (getr regs 1) (bv_signed (0%bv : bv 12))) with (getr regs 1) by (symmetry; exact Hret). exact HQ.
Qed.

(* ---------- machine-level function results ---------- *)
(* the function returned to ra: F state and callee-saved registers kept, memory changed only on W and on its own
   stk bytes of stack, which stay writable; R says what W now holds *)
Definition mret {fx : FPState} (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (stk : Z) (W : Z -> Prop)
    (R : (word -> option byte) -> Prop) (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (getr regs 1) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx) r) /\
  regs_preserved regs regs' /\
  (forall x : word, ~ W (bv_unsigned x) -> ~ (spZ regs - stk <= bv_unsigned x < spZ regs) -> mem' x = mem x) /\
  (forall y, spZ regs - stk <= y < spZ regs -> writable_at src0segs mem' y) /\ R mem'.
Definition mpre {fx : FPState} (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (stk : Z) : Prop :=
  frm_zero (@fp_csr fx) /\ m_halted md = None /\ m_vm_lazy md = [] /\ Hoare.ret_ok (getr regs 1) /\
  spZ regs mod 16 = 0 /\ CEIL_MIN + 8192 <= spZ regs < 2 ^ 63 /\
  (forall y, spZ regs - stk <= y < spZ regs -> writable_at src0segs mem y).
Definition cell0 (m : word -> option byte) (a n : Z) : Prop :=
  forall k, 0 <= k < n -> writable_at src0segs m (a + k) /\ mbyte src0segs m (a + k) = Some (Z_to_bv 8 0).

Lemma pres5 : forall r1 r2 : bvmap 5 word, getr r2 2 = getr r1 2 -> getr r2 8 = getr r1 8 -> getr r2 9 = getr r1 9 ->
  getr r2 18 = getr r1 18 -> getr r2 19 = getr r1 19 ->
  (forall i, In i rest2 -> getr r2 (nat_to_reg i) = getr r1 (nat_to_reg i)) -> regs_preserved r1 r2.
Proof.
intros r1 r2 H2 H8 H9 H18 H19 HR. apply (pres_intro r1 r2 H2 H8 H9). intros i Hi. unfold callee_rest in Hi. cbn [In] in Hi.
destruct Hi as [<-|[<-|[<-|[<-|Hi]]]]; [apply HR; cbn; tauto | apply HR; cbn; tauto | exact H18 | exact H19 |].
apply HR. unfold rest2. cbn [In]. tauto.
Qed.
Lemma keep5_pres : forall (regs regs' : bvmap 5 word) fregs xs l,
  (forall (r : reg) e, In (r, e) (l ++ keep5) -> getr regs' r = sv_denot (h_env regs fregs xs) e) ->
  (forall i, In i rest2 -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) ->
  regs_preserved regs regs' /\ getr regs' 1 = getr regs 1.
Proof.
intros regs regs' fregs xs l RG RC.
assert (G : forall (n : nat) (r : reg), (n < 32)%nat -> r = Z_to_bv 5 (Z.of_nat n) -> In (r, SOff n 0) keep5 -> getr regs' r = getr regs r).
{ intros n r Hn Hr Hin. rewrite (RG r _ (in_or_app _ _ _ (or_intror Hin))). exact (h5 regs fregs xs n r Hn Hr). }
split.
- apply pres5; [apply (G 2%nat) | apply (G 8%nat) | apply (G 9%nat) | apply (G 18%nat) | apply (G 19%nat) | exact RC]; first [lia | apply bv_eq; reflexivity | cbn; tauto].
- apply (G 1%nat); first [lia | apply bv_eq; reflexivity | cbn; tauto].
Qed.

(* ---------- av_freep(a), *a = NULL: free(NULL), the cell rewritten with zero ---------- *)
Theorem freep_null_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in
  mpre regs mem md 0 -> 4096 <= a <= 2 ^ 47 -> cell0 mem a 8 ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 FP_ENTRY) mem (seg_rom src0segs)) md)
     (mret regs mem md 0 (fun y => a <= y < a + 8) (fun m' => cell0 m' a 8)).
Proof.
intros fx regs mem md a (Hfrm & Hh & Hl & Hret & _ & _ & _) Ha Cz.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (HS0 : st_okF src0segs E fz0 (@mkst fx regs (Z_to_bv 64 FP_ENTRY) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [fz_cell r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B10v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; exact (proj1 (Cz o Ho))|].
    constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SLit 0) 0); [lia | reflexivity |].
    intros k Hk. rewrite le_byte0, Z.add_0_r. exact (proj2 (Cz (Z.of_nat k) ltac:(lia))).
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW10. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs fz0 FP_ENTRY 200 FP_JR (fst fz_r) (snd fz_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) fz_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fx1 regs1 mem1 Hfrm1 Hf1 RG RC HM F1. fold E in RG, HM, F1.
destruct (keep5_pres regs regs1 _ xs [(6%bv, SLit FP_T1); (10%bv, SLit 0)] RG RC) as [PR G1].
assert (G6 : getr regs1 6 = Z_to_bv 64 FP_T1) by (rewrite (RG 6%bv _ ltac:(cbn; tauto)); reflexivity).
assert (G10 : getr regs1 10 = Z_to_bv 64 0) by (rewrite (RG 10%bv _ ltac:(cbn; tauto)); reflexivity).
eapply SR_step; [exact Hh | exact Hl | reflexivity | |].
{ rewrite (@step_jalr_x0 fx1 src0segs regs1 _ mem1 _ FP_W_JR 6%bv FP_I12 (getr regs1 6) fetch_fp_jr fp_e fp_d_jr eq_refl). rewrite G6, fp_v_jr. reflexivity. }
eapply SR_mono; [exact (@NativeWorld.Lib.Reusable.YN09.src0_free_null native_image_ctx fx1 regs1 mem1 md ltac:(rewrite G1; exact Hret) G10 Hh Hl)|].
intros c' ->. exists fx1, regs1, mem1. rewrite G1. split; [reflexivity|]. split; [exact Hfrm1|]. split; [exact Hf1|]. split; [exact PR|].
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & Hc1). cbn [fz_cell r_base r_wlo r_whi r_chunks] in Hw1, Hc1. rewrite B10v in Hw1, Hc1.
split.
{ intros x Hx _. apply F1. intros (r & Hr & Hy). cbn [ss_mem fz0 In] in Hr. destruct Hr as [<- | []].
  cbn [fz_cell r_base r_wlo r_whi] in Hy. rewrite B10v in Hy. clear - Hx Hy. lia. }
split; [intros y Hy; lia|].
intros k Hk. split; [apply Hw1; exact Hk | exact (zero_cell E _ a Hc1 k Hk)].
Qed.

Lemma w0_bytes : forall (m : word -> option byte) a, word_mem src0segs m a 0 -> forall k, 0 <= k < 8 -> mbyte src0segs m (a + k) = Some (Z_to_bv 8 0).
Proof. intros m a H k Hk. pose proof (H (Z.to_nat k) ltac:(lia)) as Q. rewrite le_byte0, Z2Nat.id in Q by lia. exact Q. Qed.
Lemma bytes_w0 : forall (m : word -> option byte) a, (forall k, 0 <= k < 8 -> mbyte src0segs m (a + k) = Some (Z_to_bv 8 0)) -> word_mem src0segs m a 0.
Proof. intros m a H k Hk. rewrite le_byte0. apply H. lia. Qed.
Lemma cell0_eq : forall (m m' : word -> option byte) a n, 0 <= a -> a + n <= 2 ^ 64 ->
  (forall y, a <= y < a + n -> m' (Z_to_bv 64 y) = m (Z_to_bv 64 y)) -> cell0 m a n -> cell0 m' a n.
Proof.
intros m m' a n Ha Hn He Hc k Hk. destruct (Hc k Hk) as [W Bz].
destruct (eqv_w m m' (a + k) (He (a + k) ltac:(lia))) as [E1 E2]. split; [apply (proj1 E2); exact W | exact (eq_trans E1 Bz)].
Qed.
Lemma wr_eq : forall (m m' : word -> option byte) y, m' (Z_to_bv 64 y) = m (Z_to_bv 64 y) -> writable_at src0segs m y -> writable_at src0segs m' y.
Proof. intros m m' y He W. exact (proj1 (proj2 (eqv_w m m' y He)) W). Qed.
Lemma reg_keep : forall (regs regs' : bvmap 5 word) fregs xs (l : list (reg * sv)) (n : nat) (r : reg),
  (forall (q : reg) e, In (q, e) l -> getr regs' q = sv_denot (h_env regs fregs xs) e) -> In (r, SOff n 0) l -> (n < 32)%nat -> r = Z_to_bv 5 (Z.of_nat n) ->
  getr regs' r = getr regs r.
Proof. intros regs regs' fregs xs l n r RG Hin Hn Hr. rewrite (RG r _ Hin). exact (h5 regs fregs xs n r Hn Hr). Qed.

(* ---------- av_buffer_unref(a), *a = NULL: nothing but its own frame ---------- *)
Theorem bunref_null_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in let sp := spZ regs in
  mpre regs mem md 32 -> 4096 <= a <= 2 ^ 47 -> word_mem src0segs mem a 0 -> a + 8 <= sp - 32 \/ sp <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 BU_ENTRY) mem (seg_rom src0segs)) md) (mret regs mem md 32 (fun _ => False) (fun _ => True)).
Proof.
intros fx regs mem md a sp (Hfrm & Hh & Hl & Hret & Hal & Hsp & Wstk) Ha Cz D1. fold sp in Hal, Hsp, Wstk.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (unfold E; rewrite (h_ew_r regs _ xs 2%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (HS0 : st_okF src0segs E bn0 (@mkst fx regs (Z_to_bv 64 BU_ENTRY) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor]]; unfold region_ok; cbn [stkr ro_cell8 r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B10v.
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
        constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SLit 0) 0); [lia | reflexivity | rewrite Z.add_0_r; exact Cz].
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [stkr ro_cell8 r_base r_lo r_hi]. rewrite B2v, B10v. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs bn0 BU_ENTRY 200 BUN_RET (fst bn_r) (snd bn_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) bn_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fx1 regs1 mem1 Hfrm1 Hf1 RG RC HM F1. fold E in RG, HM, F1.
destruct (keep5_pres regs regs1 _ xs [(10%bv, SOff 10 0)] RG RC) as [PR G1].
apply (ret_SR regs1 mem1 md BUN_RET _ fetch_bun_ret Hh Hl ltac:(rewrite G1; exact Hret)).
exists fx1, regs1, mem1. rewrite G1. split; [reflexivity|]. split; [exact Hfrm1|]. split; [exact Hf1|]. split; [exact PR|].
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & _). cbn [stkr r_base r_wlo r_whi] in Hw1. rewrite B2v in Hw1.
split.
{ intros x _ Hx. apply F1. intros (r & Hr & Hy). cbn [ss_mem bn0 In] in Hr. fold sp in Hx.
  destruct Hr as [<- | [<- | []]]; cbn [stkr ro_cell8 r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B10v in Hy; clear - Hx Hy; lia. }
split; [|exact I]. intros y Hy. fold sp in Hy. replace y with (sp + (y - sp)) by (clear; lia). apply Hw1. clear - Hy. lia.
Qed.

(* ---------- av_dict_free(a), *a = NULL: av_freep(a) ---------- *)
Theorem dict_null_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in let sp := spZ regs in
  mpre regs mem md 32 -> 4096 <= a <= 2 ^ 47 -> cell0 mem a 8 -> a + 8 <= sp - 32 \/ sp <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 DICT_FREE) mem (seg_rom src0segs)) md)
     (mret regs mem md 32 (fun y => a <= y < a + 8) (fun m' => cell0 m' a 8)).
Proof.
intros fx regs mem md a sp (Hfrm & Hh & Hl & Hret & Hal & Hsp & Wstk) Ha Cz D1. fold sp in Hal, Hsp, Wstk.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (unfold E; rewrite (h_ew_r regs _ xs 2%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (HS0 : st_okF src0segs E dn0 (@mkst fx regs (Z_to_bv 64 DICT_FREE) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor]]; unfold region_ok; cbn [stkr ro_cell8 r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B10v.
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; lia|].
        constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SLit 0) 0); [lia | reflexivity | rewrite Z.add_0_r; apply bytes_w0; intros k Hk; exact (proj2 (Cz k Hk))].
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [stkr ro_cell8 r_base r_lo r_hi]. rewrite B2v, B10v. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs dn0 DICT_FREE 200 FP_ENTRY (fst dn_r) (snd dn_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) dn_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fx1 regs1 mem1 Hfrm1 Hf1 RG RC HM F1. fold E in RG, HM, F1.
destruct (keep5_pres regs regs1 _ xs [(10%bv, SOff 10 0)] RG RC) as [PR G1].
assert (G10 : getr regs1 10 = getr regs 10) by (apply (reg_keep regs regs1 _ xs _ 10%nat 10%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (G2 : getr regs1 2 = getr regs 2) by (apply (reg_keep regs regs1 _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (FS1 : forall x : word, ~ (sp - 32 <= bv_unsigned x < sp) -> mem1 x = mem x).
{ intros x Hx. apply F1. intros (r & Hr & Hy). cbn [ss_mem dn0 In] in Hr.
  destruct Hr as [<- | [<- | []]]; cbn [stkr ro_cell8 r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B10v in Hy; clear - Hx Hy; lia. }
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & _). cbn [stkr r_base r_wlo r_whi] in Hw1. rewrite B2v in Hw1.
eapply SR_mono.
{ apply (@freep_null_m fx1 regs1 mem1 md).
  - split; [exact Hfrm1|]. split; [exact Hh|]. split; [exact Hl|]. split; [rewrite G1; exact Hret|].
    unfold spZ. rewrite G2. split; [exact Hal|]. split; [exact Hsp|]. intros y Hy. lia.
  - rewrite G10. exact Ha.
  - rewrite G10. apply (cell0_eq mem mem1 a 8 ltac:(lia) ltac:(lia)); [|exact Cz]. intros y Hy. apply FS1. rewrite U64g by lia. lia. }
intros c' (fx2 & regs2 & mem2 & -> & Hfrm2 & Hf2 & PR2 & Fm2 & _ & Cz2). rewrite G10 in Fm2, Cz2.
exists fx2, regs2, mem2. rewrite G1. split; [reflexivity|]. split; [exact Hfrm2|]. split; [intros r; exact (eq_trans (Hf2 r) (Hf1 r))|].
split; [intros k Hk; exact (eq_trans (PR2 k Hk) (PR k Hk))|].
split.
{ intros x Hx Hs. fold sp in Hs. rewrite (Fm2 x Hx ltac:(lia)). exact (FS1 x Hs). }
split; [|exact Cz2]. intros y Hy. fold sp in Hy.
apply (wr_eq mem1 mem2 y (Fm2 (Z_to_bv 64 y) ltac:(rewrite U64g by lia; lia) ltac:(lia))). replace y with (sp + (y - sp)) by (clear; lia). apply Hw1. clear - Hy. lia.
Qed.

(* ---------- av_frame_side_data_free(sd, nbp), *nbp = 0 and *sd = NULL ---------- *)
Theorem sdfree0_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in let nb := bv_unsigned (getr regs 11) in let sp := spZ regs in
  mpre regs mem md 64 -> 4096 <= a <= 2 ^ 47 -> 4096 <= nb <= 2 ^ 47 -> cell0 mem a 8 -> cell0 mem nb 4 ->
  a + 8 <= sp - 64 \/ sp <= a -> nb + 4 <= sp - 64 \/ sp <= nb -> a + 8 <= nb \/ nb + 4 <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 SD_FREE) mem (seg_rom src0segs)) md)
     (mret regs mem md 64 (fun y => (a <= y < a + 8) \/ (nb <= y < nb + 4)) (fun m' => cell0 m' a 8 /\ cell0 m' nb 4)).
Proof.
intros fx regs mem md a nb sp (Hfrm & Hh & Hl & Hret & Hal & Hsp & Wstk) Ha Hnb Cz Cn D1 D2 D3. fold sp in Hal, Hsp, Wstk.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (unfold E; rewrite (h_ew_r regs _ xs 2%nat ltac:(lia)); reflexivity).
assert (EW11 : bv_unsigned (ew E 11) = nb) by (unfold E; rewrite (h_ew_r regs _ xs 11%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (B11v : base_val E (Some 11%nat) = nb) by exact EW11.
assert (HS0 : st_okF src0segs E sd0 (@mkst fx regs (Z_to_bv 64 SD_FREE) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor]]; unfold region_ok; cbn [stkr nb_cell r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B11v.
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; exact (proj1 (Cn o Ho))|].
        constructor; [|constructor]. apply (chunkv4_ok E _ _ 0 (SLit 0) 0); [lia | reflexivity |].
        intros k Hk. rewrite le_byte0, Z.add_0_r. exact (proj2 (Cn (Z.of_nat k) ltac:(lia))).
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [stkr nb_cell r_base r_lo r_hi]. rewrite B2v, B11v. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf10, pf11. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10, EW11. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite !Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs sd0 SD_FREE 200 FP_ENTRY (fst sd_r) (snd sd_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) sd_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fx1 regs1 mem1 Hfrm1 Hf1 RG RC HM F1. fold E in RG, HM, F1.
destruct (keep5_pres regs regs1 _ xs [(10%bv, SOff 10 0)] RG RC) as [PR G1].
assert (G10 : getr regs1 10 = getr regs 10) by (apply (reg_keep regs regs1 _ xs _ 10%nat 10%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (G2 : getr regs1 2 = getr regs 2) by (apply (reg_keep regs regs1 _ xs _ 2%nat 2%bv RG); [cbn; tauto | lia | apply bv_eq; reflexivity]).
assert (FS1 : forall x : word, ~ (sp - 64 <= bv_unsigned x < sp) -> ~ (nb <= bv_unsigned x < nb + 4) -> mem1 x = mem x).
{ intros x Hx Hx2. apply F1. intros (r & Hr & Hy). cbn [ss_mem sd0 In] in Hr.
  destruct Hr as [<- | [<- | []]]; cbn [stkr nb_cell r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B11v in Hy; clear - Hx Hx2 Hy; lia. }
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & _). cbn [stkr r_base r_wlo r_whi] in Hw1. rewrite B2v in Hw1.
destruct (Forall_inv (Forall_inv_tail Hok)) as (_ & _ & Hw2 & Hc2). cbn [nb_cell r_base r_wlo r_whi r_chunks] in Hw2, Hc2. rewrite B11v in Hw2, Hc2.
pose proof (chunk_fld4 E mem1 nb 0 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv Hc2)) as Zn1.
assert (Cn1 : cell0 mem1 nb 4).
{ intros k Hk. split; [apply Hw2; exact Hk|]. pose proof (Zn1 (Z.to_nat k) ltac:(lia)) as Q. rewrite le_byte0, Z.add_0_r, Z2Nat.id in Q by lia. exact Q. }
eapply SR_mono.
{ apply (@freep_null_m fx1 regs1 mem1 md).
  - split; [exact Hfrm1|]. split; [exact Hh|]. split; [exact Hl|]. split; [rewrite G1; exact Hret|].
    unfold spZ. rewrite G2. split; [exact Hal|]. split; [exact Hsp|]. intros y Hy. lia.
  - rewrite G10. exact Ha.
  - rewrite G10. apply (cell0_eq mem mem1 a 8 ltac:(lia) ltac:(lia)); [|exact Cz]. intros y Hy. apply FS1; rewrite U64g by lia; lia. }
intros c' (fx2 & regs2 & mem2 & -> & Hfrm2 & Hf2 & PR2 & Fm2 & _ & Cz2). rewrite G10 in Fm2, Cz2.
exists fx2, regs2, mem2. rewrite G1. split; [reflexivity|]. split; [exact Hfrm2|]. split; [intros r; exact (eq_trans (Hf2 r) (Hf1 r))|].
split; [intros k Hk; exact (eq_trans (PR2 k Hk) (PR k Hk))|].
split.
{ intros x Hx Hs. fold sp in Hs. rewrite (Fm2 x ltac:(lia) ltac:(lia)). apply FS1; lia. }
split.
{ intros y Hy. fold sp in Hy.
  apply (wr_eq mem1 mem2 y (Fm2 (Z_to_bv 64 y) ltac:(rewrite U64g by lia; lia) ltac:(lia))). replace y with (sp + (y - sp)) by (clear; lia). apply Hw1. clear - Hy. lia. }
split; [exact Cz2|]. apply (cell0_eq mem1 mem2 nb 4 ltac:(lia) ltac:(lia)); [|exact Cn1]. intros y Hy. apply Fm2; rewrite U64g by lia; lia.
Qed.

(* ---------- av_channel_layout_uninit(a), order 0: the 24 bytes zeroed ---------- *)
Theorem chl0_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in let sp := spZ regs in
  mpre regs mem md 16 -> 4096 <= a <= 2 ^ 47 -> (forall k, 0 <= k < 24 -> writable_at src0segs mem (a + k)) ->
  (forall k, 0 <= k < 4 -> mbyte src0segs mem (a + k) = Some (Z_to_bv 8 0)) -> a + 24 <= sp - 16 \/ sp <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 CHL_UNINIT) mem (seg_rom src0segs)) md)
     (mret regs mem md 16 (fun y => a <= y < a + 24) (fun m' => cell0 m' a 24)).
Proof.
intros fx regs mem md a sp (Hfrm & Hh & Hl & Hret & Hal & Hsp & Wstk) Ha Wc Cz D1. fold sp in Hal, Hsp, Wstk.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW2 : bv_unsigned (ew E 2) = sp) by (unfold E; rewrite (h_ew_r regs _ xs 2%nat ltac:(lia)); reflexivity).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (B2v : base_val E (Some 2%nat) = sp) by exact EW2.
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (HS0 : st_okF src0segs E ch0 (@mkst fx regs (Z_to_bv 64 CHL_UNINIT) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |]; fold E.
  - split; [vm_compute; reflexivity|]. split.
    + constructor; [|constructor; [|constructor]]; unfold region_ok; cbn [stkr chl_blk r_base r_lo r_hi r_wlo r_whi r_chunks]; rewrite ?B2v, ?B10v.
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wstk; lia | constructor].
      * split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wc; exact Ho|].
        constructor; [|constructor]. apply (chunkv4_ok E _ _ 0 (SLit 0) 0); [lia | reflexivity |].
        intros k Hk. rewrite le_byte0, Z.add_0_r. exact (Cz (Z.of_nat k) ltac:(lia)).
    + cbn [pairwise_disjoint all_disjoint]. unfold extent_disjoint. cbn [stkr chl_blk r_base r_lo r_hi]. rewrite B2v, B10v. repeat split; lia.
  - split; [| cbn; tauto]. cbn [atoms_ok f_atoms]. unfold afact_ok, spf, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW2, EW10. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
apply (frag_SR regs mem md xs ch0 CHL_UNINIT 200 CHL_RET (fst ch_r) (snd ch_r) _ rest2 _ _ Hh Hl eq_refl HS0 (surjective_pairing _) ch_ok (fun i Hi => let '(conj p (conj q _)) := rest2_ok i Hi in conj p q)).
intros fx1 regs1 mem1 Hfrm1 Hf1 RG RC HM F1. fold E in RG, HM, F1.
destruct (keep5_pres regs regs1 _ xs [] RG RC) as [PR G1].
apply (ret_SR regs1 mem1 md CHL_RET _ fetch_chl_ret Hh Hl ltac:(rewrite G1; exact Hret)).
exists fx1, regs1, mem1. rewrite G1. split; [reflexivity|]. split; [exact Hfrm1|]. split; [exact Hf1|]. split; [exact PR|].
destruct HM as (_ & Hok & _). destruct (Forall_inv Hok) as (_ & _ & Hw1 & _). cbn [stkr r_base r_wlo r_whi] in Hw1. rewrite B2v in Hw1.
destruct (Forall_inv (Forall_inv_tail Hok)) as (_ & _ & Hw2 & Hc2). cbn [chl_blk r_base r_wlo r_whi r_chunks map] in Hw2, Hc2. rewrite B10v in Hw2, Hc2.
split.
{ intros x Hx Hs. apply F1. intros (r & Hr & Hy). cbn [ss_mem ch0 In] in Hr. fold sp in Hs.
  destruct Hr as [<- | [<- | []]]; cbn [stkr chl_blk r_base r_wlo r_whi] in Hy; rewrite ?B2v, ?B10v in Hy; clear - Hx Hs Hy; lia. }
split; [intros y Hy; fold sp in Hy; replace y with (sp + (y - sp)) by (clear; lia); apply Hw1; clear - Hy; lia|].
pose proof (chunk_fld8 E mem1 a 16 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv Hc2)) as Z16.
pose proof (chunk_fld8 E mem1 a 8 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail Hc2))) as Z8.
pose proof (chunk_fld8 E mem1 a 0 (SLit 0) 0 ltac:(lia) eq_refl (Forall_inv (Forall_inv_tail (Forall_inv_tail Hc2)))) as Z0.
intros k Hk. split; [apply Hw2; exact Hk|].
destruct (Z_lt_dec k 8) as [L8|G8]; [replace (a + k) with (a + 0 + k) by lia; exact (w0_bytes mem1 (a + 0) Z0 k ltac:(lia))|].
destruct (Z_lt_dec k 16) as [L16|G16]; [replace (a + k) with (a + 8 + (k - 8)) by lia; exact (w0_bytes mem1 (a + 8) Z8 (k - 8) ltac:(lia))|].
replace (a + k) with (a + 16 + (k - 16)) by lia. exact (w0_bytes mem1 (a + 16) Z16 (k - 16) ltac:(lia)).
Qed.

(* ---------- av_refstruct_unref(a), *a = NULL (RsRun.u_SR in the same form) ---------- *)
Theorem runref_null_m : forall {fx : FPState} regs mem md, let a := bv_unsigned (getr regs 10) in let sp := spZ regs in
  mpre regs mem md 32 -> 4096 <= a <= 2 ^ 47 -> word_mem src0segs mem a 0 -> a + 8 <= sp - 32 \/ sp <= a ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 RU_ENTRY) mem (seg_rom src0segs)) md) (mret regs mem md 32 (fun _ => False) (fun _ => True)).
Proof.
intros fx regs mem md a sp (Hfrm & Hh & Hl & Hret & Hal & Hsp & Wstk) Ha Cz D1.
assert (Hv0 : 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64) by lia.
eapply SR_mono.
{ apply (@u_SR native_image_ctx fx regs mem md 0 0 0 0 0 0 Hv0 Hh Hl).
  - split; [exact Hal | exact Hsp].
  - exact Ha.
  - exact D1.
  - exact Wstk.
  - unfold pv. rewrite Z.add_0_r. exact Cz.
  - exact Hret. }
intros c' (regs' & mem' & -> & Fm & Wf & G2 & G8 & G9 & G10 & GC).
exists fx, regs', mem'. split; [reflexivity|]. split; [exact Hfrm|]. split; [intros r; reflexivity|].
split; [exact (pres_intro regs regs' G2 G8 G9 GC)|]. split; [intros x _ Hx; exact (Fm x Hx)|]. split; [exact Wf | exact I].
Qed.
Lemma soff8 : forall (regsk : bvmap 5 word) fregs xs o f, getr regsk 8 = Z_to_bv 64 f -> 0 <= f < 2 ^ 64 ->
  sv_denot (h_env regsk fregs xs) (SOff 8 o) = Z_to_bv 64 (f + o).
Proof.
intros regsk fregs xs o f H8 Hf. cbn [sv_denot]. rewrite (h_ew_r regsk fregs xs 8%nat ltac:(lia)).
replace (Z_to_bv 5 (Z.of_nat 8)) with (8%bv : reg) by (apply bv_eq; reflexivity). rewrite H8, (U64g f Hf). reflexivity.
Qed.
Lemma lregs_ok : forall (regs : bvmap 5 word) fregs xs o f, getr regs 8 = Z_to_bv 64 f -> 0 <= f < 2 ^ 64 ->
  getr regs 9 = Z_to_bv 64 (f + 248) -> getr regs 18 = Z_to_bv 64 (f + o) -> regs_ok (h_env regs fregs xs) (lregs o) regs.
Proof.
intros regs fregs xs o f H8 Hf H9 H18 q. unfold lregs.
destruct (bv_eqb q 18) eqn:E18.
- apply bv_eqb_eq in E18. subst q. rewrite sr_get_set_same by reflexivity. rewrite (soff8 regs fregs xs o f H8 Hf). exact H18.
- rewrite sr_get_set_other by (intros ->; rewrite bv_eqb_refl in E18; discriminate).
  destruct (bv_eqb q 9) eqn:E9.
  + apply bv_eqb_eq in E9. subst q. rewrite sr_get_set_same by reflexivity. rewrite (soff8 regs fregs xs 248 f H8 Hf). exact H9.
  + rewrite sr_get_set_other by (intros ->; rewrite bv_eqb_refl in E9; discriminate). apply h_regs_ok.
Qed.
End NativeWorldImage.
Print Assumptions sdfree0_m.
