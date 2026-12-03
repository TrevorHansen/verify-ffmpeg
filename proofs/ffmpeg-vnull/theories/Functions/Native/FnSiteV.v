From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgSnd.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv2PmSite.
Require NativeWorld.Exp.Drv2Sound.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv5Lem.
Require NativeWorld.Exp.Drv5Site.
Require NativeWorld.Exp.Drv5Sound.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S0.
Require NativeWorld.Exp.Drv6S1.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6S3.
Require NativeWorld.Exp.Drv6S4.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.DrvCoal.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvFRel.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvFSound.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2EntOk.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJ2Sound.
Require NativeWorld.Exp.DrvKLeaf.
Require NativeWorld.Exp.DrvKSound.
Require NativeWorld.Exp.DrvKSoundW.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvPPay.
Require NativeWorld.Exp.DrvPSite.
Require NativeWorld.Exp.DrvPSound.
Require NativeWorld.Exp.DrvPost.
Require NativeWorld.Exp.DrvPostS.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvRSound.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvSound.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvVDefs.
Require NativeWorld.Exp.DrvVLin.
Require NativeWorld.Exp.DrvVSite.
Require NativeWorld.Exp.DrvVSound.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWLin.
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.LeafEnt.
Require NativeWorld.Exp.LeafPost.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
Require NativeWorld.Exp.LeafSound.
Require NativeWorld.Exp.LeafWr.
Require NativeWorld.Exp.LinDrv.
Require NativeWorld.Exp.Mset0.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnForm3.
Require NativeWorld.FnPc.FnOwn.
Require NativeWorld.FnPc.FnRules.
Require NativeWorld.FnPc.FnRulesA.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteA.
Require NativeWorld.FnPc.FnSiteF.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1b.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation E0 := (@NativeWorld.Exp.PmPost.E0 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation as_ok := (@NativeWorld.FnPc.FnSiteA.as_ok native_image_ctx) (only parsing).
Local Notation base_of_s3 := (@NativeWorld.FnPc.FnForm3.base_of_s3 native_image_ctx) (only parsing).
Local Notation fs_ok := (@NativeWorld.FnPc.FnSiteF.fs_ok native_image_ctx) (only parsing).
Local Notation gsiteA := (@NativeWorld.FnPc.FnSiteA.gsiteA native_image_ctx) (only parsing).
Local Notation gsiteA_check := (@NativeWorld.FnPc.FnSiteA.gsiteA_check native_image_ctx) (only parsing).
Local Notation gsiteF := (@NativeWorld.FnPc.FnSiteF.gsiteF native_image_ctx) (only parsing).
Local Notation gsiteF_check := (@NativeWorld.FnPc.FnSiteF.gsiteF_check native_image_ctx) (only parsing).
Local Notation lift_ok := (@NativeWorld.FnPc.FnRulesA.lift_ok native_image_ctx) (only parsing).
Local Notation ns_ok := (@NativeWorld.FnPc.FnSiteG.ns_ok native_image_ctx) (only parsing).
Local Notation rule_A := (@NativeWorld.FnPc.FnRulesA.rule_A native_image_ctx) (only parsing).
Local Notation rule_F := (@NativeWorld.FnPc.FnRules.rule_F native_image_ctx) (only parsing).
Local Notation rule_N := (@NativeWorld.FnPc.FnRules.rule_N native_image_ctx) (only parsing).
Local Notation rule_N_ok := (@NativeWorld.FnPc.FnRules.rule_N_ok native_image_ctx) (only parsing).
Local Notation s3_holds := (@NativeWorld.FnPc.FnForm3.s3_holds native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation srule2_ok := (@NativeWorld.FnPc.FnRulesA.srule2_ok native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs DrvSound DrvPost DrvPostS DrvCoal DrvMR.
From Exp Require Import ResA ResB.
From NativeWorld.Exp Require Import Drv2PmSite Drv2Defs Drv2Sound.
From Exp Require Import ReaDefs.
From NativeWorld.Exp Require Import ReaSite.
From Exp Require Import ReaRes.
From NativeWorld.Exp Require ReaTop.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import JoinSound DrvLDefs DrvLSound.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require Import LinFM LinCov LinExit.
From NativeWorld.Exp Require Import LinDrv.
From NativeWorld.Exp Require Import Drv6Defs Drv6S0 Drv6S1 Drv6S2 Drv6S3 Drv6SDefs Drv6S4.
From Exp Require EngY LinStep.
From NativeWorld.Exp Require Import DrvUDefs DrvVDefs DrvVLin DrvVSite DrvVSound DrvBDefs.
From Exp Require Import DrvBRes.
From Exp Require Bal7a.
From NativeWorld.Exp Require Import LeafWr LeafRel LeafSite DrvFSite1 DrvPSite DrvPPay.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
From Stdlib Require Import ZArith NArith List Lia Bool Classical_Prop.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound VnEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW VnLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Sound DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From ProofKit.Reusable Require Import YO0c.
From NativeWorld.Exp Require DrvKSound DrvKSoundW DrvLRSoundW DrvJ2Sound.
From Skel Require Import SkCut.
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvPost DrvLRRel LeafSite.
From NativeWorld.Exp Require DrvFSound DrvFRel.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG FnSiteF FnRules FnSiteA.
From Exp Require Bal7a.
From NativeWorld.FnPc Require Import FnRulesA FnOwn FnForm3.
(* FnSiteV (2026-11-13, form-v3 job): "operating-system state unchanged" passed THROUGH the call rules.
   gsiteF (frees one block) and gsiteA (allocates one block) hand their continuation an arbitrary model md' with the
   invariant InvLW; a caller could not conclude vm_only md md'.  gsiteF_vm / gsiteA_vm add the hypothesis
   vm_only md md' to the continuation.  Proof: InvLW's relation to the harness entry (DrvLRRel.RelL) has
   "exists vm, md = with_vmmaps vm md0" for the model before AND after the call, so md and md' differ from the
   entry model md0, hence from each other, only in the VM map (vm_invlw).  The interface srule3 is srule2 with the
   same extra hypothesis; srule2_ok and srule3_ok are equivalent (srule3_to_2, srule2_to_3), so the table theorem
   FnTable5.vnull_zero_table5 consumes srule3 rules unchanged.  rule_F3_ok / rule_A3_ok build srule3 soundness for
   an EXTENDED contract (FnForm3.s3_holds) directly through gsiteF_vm / gsiteA_vm; the stack premise "0 <= N" of the
   old rules now comes out of the contract's own stack clause (FnForm3.stk_clause). *)

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.

Lemma invlw_vm : forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k -> exists vm, md = with_vmmaps vm md0.
Proof. intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k (_ & (_ & _ & _ & _ & _ & Hvm & _) & _). exact Hvm. Qed.
Lemma vm_invlw : forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k E' ss' ms' md' L' A' gb' k',
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k ->
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E' ss' ms' md' L' A' gb' k' -> vm_only md md'.
Proof.
intros until k'. intros H H'.
destruct (invlw_vm _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ H) as (vm & ->).
destruct (invlw_vm _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ H') as (vm' & ->).
apply vm_only_vmmaps2.
Qed.

Theorem gsiteF_vm : forall E0 mem0 md0 L0 A0 gb0 STK Args (S : scontract Args) PC (N : fsite),
  s_holds API S PC -> 0 <= sc_stk S -> fs_ok API E0 mem0 md0 L0 A0 gb0 STK Args S PC N ->
  forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsiteF_check Args S PC N ss gs ra sp k = true ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsiteF_state Args S N ss ra sp k) ms' md' L' A' (gbx E' (gsiteF_gs N ss gs)) (k + KSTEP) ->
     (forall hmax Lm Ub, RK hmax Lm Ub A (length gs) -> RK hmax Lm Ub A' (length (gsiteF_gs N ss gs))) ->
     vm_only md md' ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E0 mem0 md0 L0 A0 gb0 STK Args S PC N SH STK0 NOK E ss ms md L A gs k ra sp T HI Hck HK.
apply (gsiteF API AX E0 mem0 md0 L0 A0 gb0 STK Args S PC SH STK0 N NOK E ss ms md L A gs k ra sp T HI Hck).
intros E' ms' md' L' A' Ha HI' HR. exact (HK E' ms' md' L' A' Ha HI' HR (ltac:(eapply vm_invlw; [exact HI | exact HI']))).
Qed.

Theorem gsiteA_vm : forall E0 mem0 md0 L0 A0 gb0 STK,
  (forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN))) ->
  forall Args (S : scontract Args) PC (N : asite),
  s_holds API S PC -> 0 <= sc_stk S -> as_ok API E0 mem0 md0 L0 A0 gb0 STK Args S PC N ->
  forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsiteA_check Args S PC N ss gs ra sp k = true ->
  ok04 mgrant (malloc (as_n N ss) A) ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsiteA_state Args S N ss ra sp k) ms' md' L' A' (gbx E' (gsiteA_gs N ss k gs)) (k + KSTEP) ->
     (exists tr q, cpath (malloc (as_n N ss) A) tr (Some q, A') /\ WF A' /\
        exists b1 b2, user_blocks A' = b1 ++ (q, as_n N ss) :: b2 /\ user_blocks A = b1 ++ b2) ->
     vm_only md md' ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E0 mem0 md0 L0 A0 gb0 STK TABS Args S PC N SH STK0 NOK E ss ms md L A gs k ra sp T HI Hck Hok HK.
apply (gsiteA API AX E0 mem0 md0 L0 A0 gb0 STK TABS Args S PC SH STK0 N NOK E ss ms md L A gs k ra sp T HI Hck Hok).
intros E' ms' md' L' A' Ha HI' HR. exact (HK E' ms' md' L' A' Ha HI' HR (ltac:(eapply vm_invlw; [exact HI | exact HI']))).
Qed.

(* ---------- the interface with vm_only ---------- *)
Definition srule3_ok (R : srule2) : Prop :=
  (forall k, (k <= r2_k R k)%nat) /\
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  r2_check R ss gs ra k = true ->
  rctx hmax Lm sb Ub Mg N -> RK hmax Lm Ub A (length gs) -> (length gs <= Mg)%nat -> req_ok (r2_req R ss) N ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (r2_state R ss ra k) ms' md' L' A' (gbx E' (r2_gs R ss k gs)) (r2_k R k) ->
     RK hmax Lm Ub A' (length (r2_gs R ss k gs)) ->
     vm_only md md' ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Theorem srule3_to_2 : forall R, srule3_ok R -> srule2_ok API R.
Proof.
intros R (Hm & H). split; [exact Hm|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hck Hc HRK Hg Hq HK.
apply (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hck Hc HRK Hg Hq).
intros E' ms' md' L' A' Ha HI' HR _. exact (HK E' ms' md' L' A' Ha HI' HR).
Qed.
Theorem srule2_to_3 : forall R, srule2_ok API R -> srule3_ok R.
Proof.
intros R (Hm & H). split; [exact Hm|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hck Hc HRK Hg Hq HK.
apply (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hck Hc HRK Hg Hq).
intros E' ms' md' L' A' Ha HI' HR. exact (HK E' ms' md' L' A' Ha HI' HR (ltac:(eapply vm_invlw; [exact HI | exact HI']))).
Qed.

(* ---------- rules for extended contracts ---------- *)
Theorem rule_N3_ok : forall Args (C : scontract3 Args) PC (N : nsite),
  (forall h a, sc_pre (c3_base C) h a -> own_live (c3_own C h a) h) ->
  s3_holds API C PC ->
  (forall E0 mem0 md0 L0 A0 gb0 STK, ns_ok API E0 mem0 md0 L0 A0 gb0 STK Args (c3_base C) PC N) ->
  srule3_ok (lift (rule_N (sc_stk (c3_base C)) PC N)).
Proof.
intros Args C PC N Ho H3 NOK. destruct (base_of_s3 API C PC Ho H3) as (SH & STK0).
apply srule2_to_3. apply lift_ok. exact (rule_N_ok API AX Args (c3_base C) PC N SH STK0 NOK).
Qed.
Theorem rule_F3_ok : forall Args (C : scontract3 Args) PC (N : fsite),
  (forall h a, sc_pre (c3_base C) h a -> own_live (c3_own C h a) h) ->
  s3_holds API C PC ->
  (forall E0 mem0 md0 L0 A0 gb0 STK, fs_ok API E0 mem0 md0 L0 A0 gb0 STK Args (c3_base C) PC N) ->
  srule3_ok (lift (rule_F (sc_stk (c3_base C)) PC N)).
Proof.
intros Args C PC N Ho H3 NOK. destruct (base_of_s3 API C PC Ho H3) as (SH & STK0).
split; [intros k; cbn [lift NativeWorld.FnPc.FnRules.rule_F r2_k sr_k]; lia|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg Nr HI Hck _ HRK _ _ HK.
cbn [lift NativeWorld.FnPc.FnRules.rule_F r2_check r2_state r2_gs r2_k sr_check sr_state sr_gs sr_k] in Hck, HK.
apply (gsiteF_vm E0 mem0 md0 L0 A0 gb0 STK Args (c3_base C) PC N SH STK0 (NOK E0 mem0 md0 L0 A0 gb0 STK)
  E ss ms md L A gs k ra (sp_off ss) T HI Hck).
intros E' ms' md' L' A' Ha HI' HT Hvm. exact (HK E' ms' md' L' A' Ha HI' (HT hmax Lm Ub HRK) Hvm).
Qed.
Theorem rule_A3_ok : forall Args (C : scontract3 Args) PC (N : asite),
  (forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN))) ->
  (forall h a, sc_pre (c3_base C) h a -> own_live (c3_own C h a) h) ->
  s3_holds API C PC ->
  (forall E0 mem0 md0 L0 A0 gb0 STK, as_ok API E0 mem0 md0 L0 A0 gb0 STK Args (c3_base C) PC N) ->
  srule3_ok (rule_A (sc_stk (c3_base C)) PC N).
Proof.
intros Args C PC N TABS Ho H3 NOK. destruct (base_of_s3 API C PC Ho H3) as (SH & STK0).
split; [intros k; cbn [NativeWorld.FnPc.FnRulesA.rule_A r2_k]; lia|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg Nr HI Hck
  (HLm & HLN & Hsb & Hsbh & Hhm & ROOMK) HRK Hg Hreq HK.
cbn [NativeWorld.FnPc.FnRulesA.rule_A r2_check r2_state r2_gs r2_k r2_req req_ok] in Hck, HK, Hreq.
destruct (RK_malloc hmax Lm sb Nr Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK A (length gs) (as_n N ss) HRK Hg Hreq) as (Hok & HRKn).
apply (gsiteA_vm E0 mem0 md0 L0 A0 gb0 STK TABS Args (c3_base C) PC N SH STK0 (NOK E0 mem0 md0 L0 A0 gb0 STK)
  E ss ms md L A gs k ra (sp_off ss) T HI Hck Hok).
intros E' ms' md' L' A' HA HI' (tr & q & Hcp & HW' & Hsplit) Hvm.
apply (HK E' ms' md' L' A' HA HI'); [|exact Hvm]. unfold gsiteA_gs. cbn [length].
exact (HRKn tr q A' Hcp HW' Hsplit).
Qed.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
