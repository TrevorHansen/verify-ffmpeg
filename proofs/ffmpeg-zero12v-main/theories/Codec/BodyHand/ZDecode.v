From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZScalar.
(* SCRATCH, runtime receipt pending; PLAYBOOK rule 9. Final scratch statements: requested S_zero12v under GB and the open PACKET entailment; separate S_packet candidate under GB only. No runtime receipt or installation is claimed. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From Stdlib Require Import ZArith NArith List Lia Bool.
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
Require NativeWorld.Exp.Canon.CanonWX NativeWorld.Exp.Canon.DecCanon.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import CodecSites.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbHarness GbFuzz2 GbFuzz3.
Require NativeWorld.Exp.Ffgb3.FfgbGenP NativeWorld.Exp.Canon.FfgbEP.
Require NativeWorld.ZERO12V.Codec.GetBuffer.FgbCsNeg NativeWorld.ZERO12V.Codec.GetBuffer.FgbUnrefN.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZBr ZEng ZTbl ZImpl1 ZSpec ZSiteTools ZEntry ZEntryLeaves ZRefusal ZEntryContract ZClassify ZTerms ZArithZ ZAux ZGbSite ZGBLocal ZLog.
Import ListNotations. Open Scope Z_scope. Set Default Timeout 120.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZEnd ZPacket.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Section r. Context {rc : RunCeil}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation SZ := (@S_zero12v native_image_ctx rc) (only parsing).
Local Notation GBP := (NativeWorld.Exp.Canon.FfgbEP.GBpre_jP (@NativeWorld.ZERO12V.Codec.GetBuffer.FgbCsNeg.csn_pre native_image_ctx) av_log_pre NativeWorld.ZERO12V.Codec.GetBuffer.FgbUnrefN.fu_pre_n GB_STK) (only parsing).
Local Notation SG := (@NativeWorld.Exp.Ffgb3.FfgbGenP.S_ff_get_bufferP native_image_ctx rc rowY_z rowC_z GB_STK GBP GBfp_e2 GBX_e GBfail_fuzz3 (@GBok_z native_image_ctx rc)) (only parsing).
Hypothesis GB : s_holds API SG FF_GET_BUFFER.
(* Requested statement, CONDITIONAL on an open entailment of packet facts. *)
Theorem zero12v_decode_conditional : @PACKET native_image_ctx rc -> s_holds API SZ CA_decode_frame.
Proof.
intro PK. exact (ZEnd.zero12v_decode GB (AUX_of_packet PK)).
Qed.
(* Separate candidate with those facts explicitly in its precondition.
   This is NOT S_zero12v, NOT an approved installation, and has no runtime receipt. *)
Theorem zero12v_packet_contract : s_holds API (@S_packet native_image_ctx rc) CA_decode_frame.
Proof.
intros s a HP.
pose proof HP as (AB & FP & SC & PP).
assert (H0 : fc_pre (to_fc API SZ) s a) by exact (conj AB (conj FP SC)).
change (SR zsegs (f_entry ENTRY s) (fc_out (to_fc API SZ) s a)).
apply (ZEnd.zero12v_at GB s a H0).
pose proof H0 as ((_ & _ & HC) & _).
exact (aux_of_packet_at (hs s) a (proj1 HC) SC PP).
Qed.
End r.
End NativeWorldImage.
