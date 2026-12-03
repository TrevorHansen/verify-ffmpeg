(* Experiment 15: av_refstruct_unref's NULL path as an FnForm2 contract. *)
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
From NativeWorld.ZERO12V.Codec.Lang Require Import CallKit.
From NativeWorld.Exp Require Import BaRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Ba.
From NativeWorld.Exp Require Import RsRun.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.





From NativeWorld.ZERO12V.Codec.Alloc Require Import Rs.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* av_refstruct_unref(objp) when *objp is NULL: returns with the heap view unchanged (the first outcome of the harness rule
   ZERO12VRules.R_rsu2).  The pointer cell is read only; it must lie outside the callee's stack allowance (8192 bytes, of which
   32 are used). *)
Definition S_refstruct_unref_null : scontract Z :=
  SC 8192 (fun a => [a]) (fun _ a x => a <= x < a + 8)
     (fun h a => 4096 <= a <= 2 ^ 47 /\ word_mem zsegs (h_mem h) a 0)
     (fun h a h' r => hsame (fun _ => False) h h')
     s_noexit.

Theorem av_refstruct_unref_null_holds : s_holds API S_refstruct_unref_null RU_ENTRY.
Proof.
intros [fx L A regs mem md] a ((Hfrm & Harg & Hcp) & Hfp & (Ha & Hz)).
cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk sc_a sc_fp sc_pre S_refstruct_unref_null] in *.
assert (H10 : getr regs 10 = Z_to_bv 64 a) by (apply (argn regs _ 0%nat a _ Harg eq_refl ltac:(lia)); apply bv_eq; reflexivity).
pose proof Hcp as (HMR0 & HWF0 & Hbd0 & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
destruct (mr_model B MR LAWS _ _ _ _ HMR0) as (Hh & Hlz & Hmat).
pose proof YM05.alloc_ceiling_val as ACV. pose proof (@errno_low native_image_ctx) as EL.
set (sp := spZ regs) in *.
assert (PV0 : pv regs = a) by (unfold pv; rewrite H10; apply U64g; lia).
assert (Hdis : a + 8 <= sp - 8192 \/ sp <= a).
{ destruct (Z_le_gt_dec sp a) as [|G]; [right; assumption|]. left.
  destruct (Z_le_gt_dec (a + 8) (sp - 8192)) as [|G2]; [assumption|]. exfalso.
  apply (Hfp (Z.max a (sp - 8192)) ltac:(lia)). left. fold sp. lia. }
assert (Hv0 : 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64 /\ 0 <= 0 < 2 ^ 64) by lia.
unfold f_entry, f_at. cbn [s_fx s_regs s_mem s_md].
eapply SR_mono.
{ apply (@u_SR native_image_ctx fx regs mem md 0 0 0 0 0 0 Hv0 Hh Hlz).
  - split; [exact Hal | fold sp; lia].
  - rewrite PV0. lia.
  - rewrite PV0. fold sp. lia.
  - intros x Hx. apply Hstk. fold sp in Hx |- *. lia.
  - rewrite PV0, Z.add_0_r. exact Hz.
  - exact Hret. }
intros c' (regs' & mem' & -> & Fm & Wf & G2 & G8 & G9 & G10 & GC). fold sp in Fm, Wf.
assert (E01 : forall x, 0 <= x < 2 ^ 64 -> ~ (sp - 32 <= x < sp) -> eqv mem mem' x).
{ intros x Hx Hn. apply eqv_w. apply Fm. rewrite U64g by lia. exact Hn. }
exists (FS fx L A regs' mem' md). left. split; [reflexivity|].
split; [split; [split; [exact Hfrm | intros r; reflexivity] | split; [exact (pres_intro regs regs' G2 G8 G9 GC)|]]|].
{ apply (MR_after API AX L A mem mem' md (fun x => sp - 32 <= x < sp) HMR0); [intros x; lia | exact Fm | |].
  - intros x Hx. apply (high_not_owned API L A mem md x HMR0). lia.
  - intros x Hx Hl. lia. }
split.
{ intros x Hsx. assert (Hsx' : scratch_k B 8192 regs x) by exact Hsx. clear Hsx. destruct Hsx' as [Hs|Hs]; cbn [s_mem]; fold sp in Hs.
  - destruct (Z_lt_dec x (sp - 32)) as [Hl|Hg]; [|apply Wf; lia].
    apply (proj2 (E01 x ltac:(lia) ltac:(lia))). apply Hstk. fold sp. lia.
  - apply (proj2 (E01 x ltac:(lia) ltac:(lia))). apply Herr. exact Hs. }
exists (HS L A (view 8192 regs mem mem') md). split; [apply view_off|].
cbn [sc_ret S_refstruct_unref_null]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
intros x Hx _. cbn [h_mem hs s_mem].
destruct (scb 8192 regs x) eqn:Hb.
- exact (view_in 8192 regs mem mem' x Hx (proj1 (scb_true _ _ _) Hb)).
- pose proof (proj1 (scb_false _ _ _) Hb) as Hns.
  refine (eqv_trans _ _ _ _ (E01 x Hx _) (view_out 8192 regs mem mem' x Hx Hns)).
  intros Hf. apply Hns. left. fold sp. lia.
Qed.
End d.
End NativeWorldImage.
Print Assumptions av_refstruct_unref_null_holds.
