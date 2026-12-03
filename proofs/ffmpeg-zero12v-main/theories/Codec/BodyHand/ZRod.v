From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZScalar.
(* SCRATCH, runtime receipt pending; PLAYBOOK rule 9. Concrete image/allocator separation of the eight bytes at RO_Z; disjointness of plane intervals and those bytes. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From Stdlib Require Import ZArith NArith List Lia Bool.
From Stdlib Require Classical_Prop.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld Require Import YH00 YH02 ZImage.
From Exp Require Import ExtLin ExtMem ExtBDef ExtBSnd ExtBLoop ExtBFrame.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From Exp Require Import EngBase ZdenBase FnBaseH LibEntry.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase CallSite.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec.
From NativeWorld.Exp Require Import AvLogEnt.
From NativeWorld.ZERO12V.Codec.Log Require Import AvLog.
Require NativeWorld.ZERO12V.Codec.ZERO12VCodecFacts NativeWorld.Exp.VnWire NativeWorld.Lib.ZAllocator.
Require NativeWorld.Exp.Canon.PreP NativeWorld.Exp.Canon.OkHelpP NativeWorld.Exp.Canon.CanonWG NativeWorld.Exp.Canon.CanonV.
Require NativeWorld.Exp.Canon.CanonWX NativeWorld.Exp.Canon.OkAdP NativeWorld.Exp.Canon.GbFmt NativeWorld.Exp.Canon.Params.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From NativeWorld.ZERO12V.Codec.Lang Require CallKit.
Require NativeWorld.Lib.Reusable.YN3h NativeWorld.Lib.Reusable.YN0d.
From NativeWorld.ZERO12V.Codec.Y216 Require Import GbSpec3.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbHarness GbFuzz2 GbFuzz3.
Require NativeWorld.Exp.Ffgb3.FfgbGenP NativeWorld.Exp.Ffgb3.FfgbJoinP NativeWorld.Exp.Canon.FfgbEP NativeWorld.Exp.Canon.FfgbP.
Require NativeWorld.ZERO12V.Codec.Lang.MChain.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FgbCsNeg NativeWorld.ZERO12V.Codec.GetBuffer.FgbUnrefN.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZBr ZEng ZFrame ZInv ZTbl ZImpl1 ZSpec ZCld.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YH03.
Require NativeWorld.Lib.Reusable.YN08.
Import ListNotations.
Open Scope Z_scope.
Set Default Timeout 120.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZSiteTools.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Lemma rod_image : forall i, 0 <= i < 8 -> in_img B (ZCld.RO_Z+i).
Proof.
intros i Hi. apply NativeWorld.Lib.Reusable.YN0d.in_img1_img.
unfold NativeWorld.Lib.Reusable.YN0d.in_img1, ZCld.RO_Z.
cbn. clear - Hi; lia.
Qed.
Section r. Context {rc : RunCeil} {fx : FPState}.
Lemma rod_not_owned : forall L A m md i,
 aa_MR (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) L A m md ->
 0 <= i < 8 -> ~ owned B L A (ZCld.RO_Z+i).
Proof.
intros L A m md i HM Hi [HA|HS].
- pose proof (ax_img (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) L A m md _ HM (rod_image i Hi) HA) as HC.
  unfold ZCld.RO_Z, CTX_SIZE in HC. cbn in HC. unfold src0_D_malloc_context in HC. clear - HC Hi; lia.
- unfold static_owned, ZCld.RO_Z in HS. cbn in HS.
  unfold src0_D_malloc_lock, src0_D_libc, src0_D_got_stack_chk_guard, src0_D_stack_chk_guard, src0_D_debruijn32,
   src0_D_size_classes, src0_D_small_cnt_tab, src0_D_med_cnt_tab, src0_D_vmlock in HS. clear - HS Hi; lia.
Qed.
Lemma plane_rod_disj : forall x a e,
 a < e -> (forall y, a <= y < e -> Y216Spec.planes x y) -> NativeWorld.ZERO12V.Codec.GetBuffer.FfgbSpec6.planes_off_img x ->
 e <= ZCld.RO_Z \/ ZCld.RO_Z+8 <= a.
Proof.
intros x a e Hae HP PO.
assert (D : disj a (e-a) ZCld.RO_Z 8).
{ apply disj_pts; [clear - Hae; lia|scalar_lia|]. intros y Hy Hr.
  apply (PO y (HP y ltac:(clear - Hy; lia))).
  replace y with (ZCld.RO_Z+(y-ZCld.RO_Z)) by ring. apply rod_image. clear - Hr; lia. }
unfold disj in D. clear - D; lia.
Qed.
End r.
End NativeWorldImage.
