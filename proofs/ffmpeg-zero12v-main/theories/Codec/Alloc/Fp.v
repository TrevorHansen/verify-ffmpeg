(* Experiment 16: av_freep and av_buffer_default_free: machine-level runs (F-state engine). *)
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
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation nat_to_reg := NativeWorld.Lib.Reusable.YN07.nat_to_reg (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation src0tbl := NativeWorld.YH00.src0tbl (only parsing).
Local Notation src0tbl_ok := (@NativeWorld.YH00.src0tbl_ok native_image_ctx) (only parsing).

(* ---------- reading an F-state fragment's ends ---------- *)
Section kit.
Lemma okF_start : forall (fx : FPState) regs mem xs pc rs M G,
  frm_zero (@fp_csr fx) -> regs_ok (h_env regs (@fp_regs fx) xs) rs regs ->
  mem_ok src0segs (h_env regs (@fp_regs fx) xs) mem M -> facts_ok (h_env regs (@fp_regs fx) xs) G ->
  st_okF src0segs (h_env regs (@fp_regs fx) xs) (mkSST pc rs h_fregs M None G) (@mkst fx regs (Z_to_bv 64 pc) mem (seg_rom src0segs)).
Proof.
intros fx regs mem xs pc rs M G Hfrm Hr Hm Hg.
split; [apply h_fregs_ok|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfrm|]. split; [reflexivity|].
split; [exact Hr|]. split; [exact Hm | exact Hg].
Qed.
Lemma okF_end : forall {fx0 : FPState} regs0 fregs0 xs ss ms,
  st_okF src0segs (h_env regs0 fregs0 xs) ss ms -> ss_resv ss = None -> ss_fregs ss = h_fregs ->
  ms = @mkst (fp_of ms) (ms_regs ms) (Z_to_bv 64 (ss_pc ss)) (ms_mem ms) (seg_rom src0segs) /\
  frm_zero (@fp_csr (fp_of ms)) /\ (forall r, reg_get (@fp_regs (fp_of ms)) r = reg_get fregs0 r) /\
  regs_ok (h_env regs0 fregs0 xs) (ss_regs ss) (ms_regs ms) /\ mem_ok src0segs (h_env regs0 fregs0 xs) (ms_mem ms) (ss_mem ss).
Proof.
intros fx0 regs0 fregs0 xs ss ms HS Hrv Hfr.
pose proof (st_okF_mkst src0segs _ ss ms HS Hrv) as Hms.
destruct HS as (Q1 & _ & _ & _ & Q5 & _ & Q7 & Q8 & _).
split; [exact Hms|]. split; [exact Q5|]. split; [|split; [exact Q7 | exact Q8]].
intros r. rewrite Hfr in Q1. exact (eq_trans (Q1 r) (eq_sym (h_fregs_ok regs0 fregs0 xs r))).
Qed.
Lemma rd_reg : forall E rs (regs' : bvmap 5 word) l (r : reg) e, regs_ok E rs regs' ->
  forallb (fun p : reg * sv => sv_eqb (sr_get rs (fst p)) (snd p)) l = true -> In (r, e) l -> getr regs' r = sv_denot E e.
Proof.
intros E rs regs' l r e HR HC Hin. rewrite forallb_forall in HC. pose proof (HC _ Hin) as Q. cbn [fst snd] in Q. apply sv_eqb_eq in Q.
rewrite (HR r), Q. reflexivity.
Qed.
Lemma h5 : forall regs fregs xs (n : nat) (r : reg), (n < 32)%nat -> r = Z_to_bv 5 (Z.of_nat n) ->
  sv_denot (h_env regs fregs xs) (SOff n 0) = getr regs r.
Proof. intros regs fregs xs n r Hn ->. rewrite denot_off0. exact (h_ew_r regs fregs xs n Hn). Qed.
Lemma rd_rest : forall regs fregs xs rs (regs' : bvmap 5 word), regs_ok (h_env regs fregs xs) rs regs' ->
  forallb (fun i => sv_eqb (sr_get rs (nat_to_reg i)) (SOff i 0)) callee_rest = true ->
  forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i).
Proof.
intros regs fregs xs rs regs' HR HC i Hi. rewrite forallb_forall in HC. pose proof (HC i Hi) as Qe. apply sv_eqb_eq in Qe. rewrite (HR _), Qe.
apply (h5 regs fregs xs i); [unfold callee_rest in Hi; cbn in Hi; lia|]. unfold callee_rest in Hi. cbn [In] in Hi. apply bv_eq.
repeat (destruct Hi as [<- | Hi]; [reflexivity|]). destruct Hi.
Qed.
Lemma zero_cell : forall E (m : word -> option byte) a, Forall (chunk_ok src0segs E m a) (r_chunks ru_cell') ->
  forall k, 0 <= k < 8 -> mbyte src0segs m (a + k) = Some (Z_to_bv 8 0).
Proof.
intros E m a Hc k Hk. cbn [ru_cell' r_chunks] in Hc. rewrite Forall_forall in Hc.
assert (C : k = 0 \/ k = 1 \/ k = 2 \/ k = 3 \/ k = 4 \/ k = 5 \/ k = 6 \/ k = 7) by lia.
destruct C as [->|[->|[->|[->|[->|[->|[->| ->]]]]]]];
  match goal with |- mbyte _ _ (_ + ?K) = _ =>
    destruct (Hc (mkChunk K (CVal 1 (SLit 0))) ltac:(cbn [In]; repeat (first [left; reflexivity | right])) 0 ltac:(cbn; lia)) as (b0 & Hb1 & Hb2) end;
  cbn [c_off c_val cbyte] in Hb1, Hb2; injection Hb1 as <-; rewrite Z.add_0_r in Hb2; exact Hb2.
Qed.
End kit.

(* ---------- av_freep(a): the cell zeroed, the tail jump into free ---------- *)
Section fp. Context {fx : FPState}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model) (v : Z).
Let a := bv_unsigned (getr regs 10).
Definition Qfp (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 (ms_free B)) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx) r) /\
  getr regs' 1 = getr regs 1 /\ getr regs' 2 = getr regs 2 /\ getr regs' 8 = getr regs 8 /\ getr regs' 9 = getr regs 9 /\
  getr regs' 10 = Z_to_bv 64 v /\
  (forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\
  (forall x : word, ~ (a <= bv_unsigned x < a + 8) -> mem' x = mem x) /\
  (forall y, a <= y < a + 8 -> writable_at src0segs mem' y) /\
  (forall k, 0 <= k < 8 -> mbyte src0segs mem' (a + k) = Some (Z_to_bv 8 0)).
Theorem fp_SR : frm_zero (@fp_csr fx) -> m_halted md = None -> m_vm_lazy md = [] ->
  4096 <= a <= 2 ^ 47 -> 4096 <= v <= 2 ^ 47 -> v mod 16 = 0 ->
  (forall y, a <= y < a + 8 -> writable_at src0segs mem y) -> word_mem src0segs mem a v ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 FP_ENTRY) mem (seg_rom src0segs)) md) Qfp.
Proof.
intros Hfrm Hh Hl Ha Hv Hv16 Wcell Cc.
set (xs := fun _ : nat => Z_to_bv 64 v).
set (E := h_env regs (@fp_regs fx) xs).
assert (EW10 : bv_unsigned (ew E 10) = a) by (unfold E; rewrite (h_ew_r regs _ xs 10%nat ltac:(lia)); reflexivity).
assert (EWv : ew E aV = Z_to_bv 64 v) by exact (h_ew_x regs _ xs 0).
assert (EWvu : bv_unsigned (ew E aV) = v) by (rewrite EWv; apply U64g; lia).
assert (B10v : base_val E (Some 10%nat) = a) by exact EW10.
assert (HS0 : st_okF src0segs E fp0 (@mkst fx regs (Z_to_bv 64 FP_ENTRY) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |].
  - fold E. split; [vm_compute; reflexivity|]. split; [|cbn; tauto].
    constructor; [|constructor]. unfold region_ok. cbn [fp_cell r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite B10v.
    split; [lia|]. split; [lia|]. split; [intros o Ho; apply Wcell; lia|].
    constructor; [|constructor]. apply (chunkv8_ok E _ _ 0 (SOff aV 0) v); [lia | rewrite denot_off0; exact EWv | rewrite Z.add_0_r; exact Cc].
  - fold E. split; [| cbn; tauto]. cbn [atoms_ok fpG f_atoms]. unfold afact_ok, pf10. cbn [af_lo af_hi af_al2 fst snd].
    rewrite EW10, EWvu. change (2 ^ 4) with 16. change (2 ^ 0) with 1. rewrite Z.mod_1_r. repeat split; lia. }
destruct (fp_chain_ok (ms_free B)) as (S1 & P1 & V1 & R1 & FR & CL & CR & CM).
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok 200 FP_JR E fp0 (fst fp_r1) (snd fp_r1) _ HS0 (surjective_pairing _)) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1. pose proof (okF_fold E _ ms1 10%bv eq_refl K1) as K1'. change (fold_r 10 (fst fp_r1)) with fp1f in K1'.
destruct (okF_jp E fp1f ms1 FP_W_JR 6%bv FP_I12 FP_T1 (ms_free B) K1' V1 ltac:(intros fx'; rewrite P1; exact fetch_fp_jr) fp_e fp_d_jr R1 fp_v_jr)
  as (ms1' & St1 & K2 & Me1).
change (jp fp1f (ms_free B)) with (fp1 (ms_free B)) in K2.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|].
eapply SR_step; [exact Hh | exact Hl | exact (proj1 (proj2 (proj2 K1))) | exact St1|].
apply SR_ret.
destruct (okF_end regs _ xs _ ms1' K2 eq_refl FR) as (Hms & Q5 & Qf & Q7 & Q8). fold E in Q7, Q8.
change (ss_pc (fp1 (ms_free B))) with (ms_free B) in Hms.
rewrite CM in Q8. destruct Q8 as (_ & Hok & _). inversion Hok as [|? ? Hr1 _]; subst. destruct Hr1 as (_ & _ & Hw1 & Hc1).
cbn [ru_cell' r_base r_wlo r_whi] in Hw1. cbn [ru_cell' r_base] in Hc1. rewrite B10v in Hw1. rewrite B10v in Hc1.
exists (fp_of ms1'), (ms_regs ms1'), (ms_mem ms1'). split; [f_equal; exact Hms|].
split; [exact Q5|]. split; [exact Qf|].
split; [rewrite (rd_reg E _ _ _ 1%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 1%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 2%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 2%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 8%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 8%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 9%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 9%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 10%bv _ Q7 CL ltac:(cbn; tauto)), denot_off0; exact EWv|].
split; [exact (rd_rest regs _ xs _ _ Q7 CR)|].
split.
{ intros x Hx. rewrite Me1. apply F1. intros (r & Hr & Hy). cbn [ss_mem fp0 In] in Hr. destruct Hr as [<- | []].
  cbn [fp_cell r_base r_wlo r_whi] in Hy. rewrite B10v in Hy. clear - Hx Hy. lia. }
split; [intros y Hy; replace y with (a + (y - a)) by (clear; lia); apply Hw1; clear - Hy; lia|].
exact (zero_cell E _ a Hc1).
Qed.
End fp.

(* ---------- av_buffer_default_free(opaque, data): mv a0, a1; j av_free ---------- *)
Section df. Context {fx : FPState}.
Variables (regs : bvmap 5 word) (mem : word -> option byte) (md : Model).
Definition Qdf (c : config) : Prop :=
  exists (fx' : FPState) regs' mem', c = mkCfg (@mkst fx' regs' (Z_to_bv 64 AVF) mem' (seg_rom src0segs)) md /\
  frm_zero (@fp_csr fx') /\ (forall r, reg_get (@fp_regs fx') r = reg_get (@fp_regs fx) r) /\
  getr regs' 1 = getr regs 1 /\ getr regs' 2 = getr regs 2 /\ getr regs' 8 = getr regs 8 /\ getr regs' 9 = getr regs 9 /\
  getr regs' 10 = getr regs 11 /\
  (forall i, In i callee_rest -> getr regs' (nat_to_reg i) = getr regs (nat_to_reg i)) /\
  (forall x : word, mem' x = mem x).
Theorem df_SR : frm_zero (@fp_csr fx) -> m_halted md = None -> m_vm_lazy md = [] ->
  SR src0segs (mkCfg (@mkst fx regs (Z_to_bv 64 DFE) mem (seg_rom src0segs)) md) Qdf.
Proof.
intros Hfrm Hh Hl.
set (xs := fun _ : nat => Z_to_bv 64 0).
set (E := h_env regs (@fp_regs fx) xs).
assert (HS0 : st_okF src0segs E df0 (@mkst fx regs (Z_to_bv 64 DFE) mem (seg_rom src0segs))).
{ apply okF_start; [exact Hfrm | apply h_regs_ok | |].
  - split; [vm_compute; reflexivity|]. split; [constructor | cbn; tauto].
  - split; [cbn [atoms_ok f_atoms]; first [exact I | constructor | (intros ? ? []) ] | cbn; tauto]. }
destruct df_chain_ok as (S1 & P1 & V1 & FR & CL & CR & CM).
destruct (sym_run_toY_sound src0segs src0tbl src0tbl_ok 20 AVF E df0 (fst df_r) (snd df_r) _ HS0 (surjective_pairing _)) as (ms1 & M1 & K1 & _ & F1).
rewrite S1 in K1.
eapply SR_msteps; [exact Hh | exact Hl | exact M1|]. apply SR_ret.
destruct (okF_end regs _ xs _ ms1 K1 V1 FR) as (Hms & Q5 & Qf & Q7 & Q8). fold E in Q7, Q8. rewrite P1 in Hms.
exists (fp_of ms1), (ms_regs ms1), (ms_mem ms1). split; [f_equal; exact Hms|].
split; [exact Q5|]. split; [exact Qf|].
split; [rewrite (rd_reg E _ _ _ 1%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 1%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 2%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 2%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 8%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 8%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 9%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 9%nat); [lia | apply bv_eq; reflexivity]|].
split; [rewrite (rd_reg E _ _ _ 10%bv _ Q7 CL ltac:(cbn; tauto)); apply (h5 regs _ xs 11%nat); [lia | apply bv_eq; reflexivity]|].
split; [exact (rd_rest regs _ xs _ _ Q7 CR)|].
intros x. apply F1. intros (r & Hr & _). cbn [ss_mem df0 In] in Hr. exact Hr.
Qed.
End df.
End NativeWorldImage.
Print Assumptions fp_SR.
Print Assumptions df_SR.
