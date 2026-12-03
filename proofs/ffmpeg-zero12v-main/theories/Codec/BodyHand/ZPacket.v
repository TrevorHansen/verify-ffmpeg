From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZScalar.
(* SCRATCH, runtime receipt pending; PLAYBOOK rule 9. Two residual packet facts, local/quantified adapters, and a separately named candidate contract S_packet. This does not modify S_zero12v. *)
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
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZBr ZEng ZFrame ZInv ZTbl ZImpl1 ZSpec ZGbPost.
From NativeWorld.Exp.Ffgb3 Require Import FfgbStrP FfgbJoinP.
Import ListNotations.
Open Scope Z_scope.
Set Default Timeout 120.

From NativeWorld.Exp.Canon Require Import DecCanon.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZAux ZSiteTools.
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZCallerRO ZAuxReduce.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Section r. Context {rc : RunCeil} {fx : FPState}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Definition Ppacket_z (h : hstate) (a : Z*Z*Z*Z*Z*Z*Z*Z) : Prop :=
 let '(c,f,g,p,sz,w,ht,d) := a in
 (forall a, p+24 <= a < p+32 -> in_blk h a) /\ disj d sz (p+24) 12.
Definition PACKET : Prop := forall h a,
 aa_MR API (h_L h) (h_A h) (h_mem h) (h_md h) -> sc_pre (@S_zero12v native_image_ctx rc) h a -> Ppacket_z h a.
Theorem MISSING_of_packet : PACKET -> @MISSING native_image_ctx rc.
Proof.
intros PK h [[[[[[[c f] g] p] sz] w] ht] d] HM HP.
pose proof (PK _ _ HM HP) as PP. unfold Pmissing_z. split; [exact (proj1 PP)|]. split; [exact (proj2 PP)|].
exact (ROFP_of_pre h c f g p sz w ht d HM HP).
Qed.
Lemma aux_of_packet_at : forall h a,
 aa_MR API (h_L h) (h_A h) (h_mem h) (h_md h) -> sc_pre (@S_zero12v native_image_ctx rc) h a ->
 Ppacket_z h a -> Paux_z h a.
Proof.
intros h [[[[[[[c f] g] p] sz] w] ht] d] HM HP [PK DD].
apply (aux_at h (c,f,g,p,sz,w,ht,d) HP). split; [exact PK|]. split; [exact DD|].
exact (ROFP_of_pre h c f g p sz w ht d HM HP).
Qed.
Theorem AUX_of_packet : PACKET -> @AUX native_image_ctx rc.
Proof. intro PK. apply AUX_of_missing. exact (MISSING_of_packet PK). Qed.
(* Separate CANDIDATE contract, NOT an approved change to S_zero12v. *)
Definition S_packet : scontract (Z*Z*Z*Z*Z*Z*Z*Z) :=
 SC (sc_stk (@S_zero12v native_image_ctx rc)) (sc_a (@S_zero12v native_image_ctx rc))
    (sc_fp (@S_zero12v native_image_ctx rc))
    (fun h a => sc_pre (@S_zero12v native_image_ctx rc) h a /\ Ppacket_z h a)
    (sc_ret (@S_zero12v native_image_ctx rc)) (sc_exit (@S_zero12v native_image_ctx rc)).
End r.
End NativeWorldImage.
