(* Experiment 16: one free call, flattened to machine-level facts. *)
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
From NativeWorld.ZERO12V.Codec.Alloc Require Import Ba FreeChain.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.






Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* One call of a function satisfying S_free2 (free, av_free), with the heap view eliminated: what the code after the
   call (or the caller of a tail call) may assume about the machine state; the continuation runs from the return address. *)
Theorem free_call : forall (pcf : Z), s_holds API (@S_free2 native_image_ctx rc) pcf ->
  forall (fx : FPState) L A regs mem md f n b (Q : config -> Prop),
  frm_zero (@fp_csr fx) -> getr regs 10 = Z_to_bv 64 f -> call_pre_k B MR ALLOC_STACK L A regs mem md ->
  (exists p, In (p, n) (user_blocks A) /\ ptr_addr L p = f) -> res_ok A b ->
  (forall (fx2 : FPState) L2 A2 regs2 mem2 md2 p l1 l2,
     fp_kept fx fx2 -> regs_preserved regs regs2 -> MR L2 A2 mem2 md2 -> WF A2 -> bounded A2 ->
     user_blocks A = l1 ++ (p, n) :: l2 -> user_blocks A2 = l1 ++ l2 -> ptr_addr L p = f ->
     res_ok A2 (rb_free b n) -> fstep A p n A2 ->
     (forall q k, In (q, k) (user_blocks A) -> In (q, k) (user_blocks A2) -> ptr_addr L2 q = ptr_addr L q) ->
     (exists vm', md2 = with_vmmaps vm' md) ->
     (forall y, (alloc_ceiling <= y < 2 ^ 64 \/ in_img B y) -> ~ owned B L A y -> ~ owned B L2 A2 y ->
        ~ scratch_k B ALLOC_STACK regs y -> ~ (f <= y < f + n) -> eqv mem mem2 y) ->
     (forall q k i, In (q, k) (user_blocks A) -> In (q, k) (user_blocks A2) -> 0 <= i < k ->
        mbyte zsegs mem2 (ptr_addr L q + i) = mbyte zsegs mem (ptr_addr L q + i)) ->
     (forall y, scratch_k B ALLOC_STACK regs y -> writable_at zsegs mem2 y) ->
     SR zsegs (f_at (getr regs 1) (FS fx2 L2 A2 regs2 mem2 md2)) Q) ->
  SR zsegs (f_entry pcf (FS fx L A regs mem md)) Q.
Proof.
intros pcf AFH fx L A regs mem md f n b Q Hfrm H10 Hcp (p & Hin & Hpa) HR K.
pose proof Hcp as (HMR0 & HWF0 & Hbd0 & Hret & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
set (s1 := FS fx L A regs mem md).
assert (Hpre1 : fc_pre (to_fc API (@S_free2 native_image_ctx rc)) s1 (f, n, b)).
{ split; [split; [exact Hfrm | split; [apply arg1; exact H10 | exact Hcp]]|split]; cbn [s1 s_fx s_L s_A s_regs s_mem s_md hs sc_stk sc_a sc_fp sc_pre S_free2].
  - intros x [].
  - exists p. split; [exact Hin|]. split; [exact Hpa | exact HR]. }
eapply SR_bind; [exact (AFH s1 (f, n, b) Hpre1)|].
intros c'' (s2 & [(-> & (Hstd & Hscr & (h' & Hoff & Hr))) | (xpc & _ & _ & (h' & _ & Hex))]); [|destruct Hex].
destruct s2 as [fx2 L2 A2 regs2 mem2 md2]. destruct Hstd as (Hfk & PRS2 & HMR2).
destruct Hoff as (OL & OA & Omd & Om). subst s1. cbn [s_fx s_L s_A s_regs s_mem s_md hs h_L h_A h_mem h_md sc_stk S_free2] in *.
cbv beta iota delta [sc_ret S_free2] in Hr.
destruct Hr as (p' & l1 & l2 & E1 & E2 & Hpa' & HR' & Hfs & HF).
destruct h' as [hL hA hm hmd]. cbn [h_L h_A h_mem h_md] in *. subst hL hA hmd.
destruct HF as (HWF2 & Hbd2 & Hlay & Hadr & Hvm & Hmem & Hblk). cbn [hs h_L h_A h_mem h_md s_L s_A s_mem s_md] in *.
pose proof YM05.alloc_ceiling_val as ACV.
apply (K fx2 L2 A2 regs2 mem2 md2 p' l1 l2 Hfk PRS2 HMR2 HWF2 Hbd2 E1 E2 Hpa' HR' Hfs Hadr Hvm).
- intros y Hy N1 N2 Ns Nf.
  assert (Hy0 : 0 <= y < 2 ^ 64) by (destruct Hy as [Hy|Hy]; [lia | pose proof (img_rng y Hy); lia]).
  destruct (Hmem y Hy N1 N2 (fun q => q) Nf) as [M1 M2]. destruct (Om y Hy0 Ns) as [O1 O2].
  split; [rewrite <- O1; exact M1 | tauto].
- intros q k i Hq Hq' Hi.
  pose proof (mr_blocks_range B MR LAWS L A mem md q k HMR0 Hq) as [Rq1 Rq2].
  assert (Hq2 : In (q, k) (l1 ++ l2)) by (rewrite <- E2; exact Hq').
  pose proof (new_disj API L A mem md l1 l2 p' n q k HMR0 E1 Hq2) as Dj. rewrite Hpa' in Dj.
  assert (Ns : ~ scratch_k B ALLOC_STACK regs (ptr_addr L q + i)).
  { intros [Hs|Hs]; [clear - Hs Hceil Rq2 Hi; lia|]. exact (errno_blk API AX L A mem md q k i HMR0 Hq Hi Hs). }
  rewrite <- (proj1 (Om (ptr_addr L q + i) ltac:(lia) Ns)).
  apply (Hblk q k i Hq Hq' Hi). lia.
- exact Hscr.
Qed.

(* two distinct live blocks are disjoint *)
Lemma blk_disj : forall L A m md p n q k, MR L A m md -> In (p, n) (user_blocks A) -> In (q, k) (user_blocks A) -> (q, k) <> (p, n) ->
  ptr_addr L p + n <= ptr_addr L q \/ ptr_addr L q + k <= ptr_addr L p.
Proof.
intros L A m md p n q k HMR Hp Hq Hne. destruct (in_split _ _ Hp) as (l1 & l2 & E).
apply (new_disj API L A m md l1 l2 p n q k HMR E). rewrite E in Hq.
apply in_app_or in Hq as [Hq|[Hq|Hq]]; [apply in_or_app; left; exact Hq | exfalso; apply Hne; symmetry; exact Hq | apply in_or_app; right; exact Hq].
Qed.
(* a block that survives a free, by its address *)
Lemma split_keep : forall L A A2 (l1 l2 : list (sptr * Z)) p n f q k,
  user_blocks A = l1 ++ (p, n) :: l2 -> user_blocks A2 = l1 ++ l2 -> ptr_addr L p = f ->
  In (q, k) (user_blocks A) -> ptr_addr L q <> f -> In (q, k) (user_blocks A2).
Proof.
intros L A A2 l1 l2 p n f q k E1 E2 Hpa Hq Hne.
destruct (proj1 (split_in _ _ _ _ _ E1 E2 (q, k)) Hq) as [Eq|H]; [|exact H].
exfalso. apply Hne. injection Eq as -> _. exact Hpa.
Qed.
Lemma split_sub : forall A A2 (l1 l2 : list (sptr * Z)) p n q k,
  user_blocks A = l1 ++ (p, n) :: l2 -> user_blocks A2 = l1 ++ l2 -> In (q, k) (user_blocks A2) -> In (q, k) (user_blocks A).
Proof. intros A A2 l1 l2 p n q k E1 E2 Hq. apply (proj2 (split_in _ _ _ _ _ E1 E2 (q, k))). right. exact Hq. Qed.
(* not owned at an intermediate state, off the allocator context *)
Lemma mid_not_owned : forall L A L' A' m' md' y, MR L' A' m' md' -> (alloc_ceiling <= y < 2 ^ 64 \/ in_img B y) ->
  ~ owned B L A y -> (in_img B y -> ~ ctxX y) -> ~ owned B L' A' y.
Proof.
intros L A L' A' m' md' y HMR [Hy|Hy] N1 Nx; [apply (high_not_owned API L' A' m' md' y HMR); lia|].
intros [Ho|Ho]; [exact (Nx Hy (ax_img AX L' A' m' md' y HMR Hy Ho)) | apply N1; right; exact Ho].
Qed.
Lemma pres_rest : forall r1 r2, regs_preserved r1 r2 -> forall i, In i callee_rest ->
  getr r2 (NativeWorld.Lib.Reusable.YN07.nat_to_reg i) = getr r1 (NativeWorld.Lib.Reusable.YN07.nat_to_reg i).
Proof.
intros r1 r2 H i Hi. unfold callee_rest in Hi. cbn [In] in Hi.
repeat (destruct Hi as [<- | Hi]; [match goal with |- getr _ (_ ?k) = _ => apply (prs_lit r1 r2 (Z.of_nat k) _ H); [unfold callee_saved; cbn; lia | apply bv_eq; reflexivity] end|]).
destruct Hi.
Qed.
End d.
End NativeWorldImage.
Print Assumptions free_call.
