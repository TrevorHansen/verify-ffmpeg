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
Require NativeWorld.Exp.VnWire.
Require NativeWorld.FnPc.CLang.
Require NativeWorld.FnPc.FgDefs.
Require NativeWorld.FnPc.FgLib.
Require NativeWorld.FnPc.FgSound.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnLogLevel.
Require NativeWorld.FnPc.FnOwn.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.FnPc.NamedProps.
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
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation FgEntry := (@NativeWorld.FnPc.FgSound.FgEntry native_image_ctx) (only parsing).
Local Notation S_log_set_level := (@NativeWorld.FnPc.FnLogLevel.S_log_set_level native_image_ctx) (only parsing).
Local Notation all_leaves := (@NativeWorld.FnPc.FgSound.all_leaves native_image_ctx) (only parsing).
Local Notation av_log_set_level_ok := (@NativeWorld.FnPc.NamedProps.av_log_set_level_ok native_image_ctx) (only parsing).
Local Notation fg_all := (@NativeWorld.FnPc.FgDefs.fg_all native_image_ctx) (only parsing).
Local Notation fg_leaves := (@NativeWorld.FnPc.FgDefs.fg_leaves native_image_ctx) (only parsing).
Local Notation fg_sound := (@NativeWorld.FnPc.FgSound.fg_sound native_image_ctx) (only parsing).
Local Notation head_ok := (@NativeWorld.FnPc.FgSound.head_ok native_image_ctx) (only parsing).
Local Notation hmem0_mbyte := (@NativeWorld.FnPc.FgLib.hmem0_mbyte native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation region_okG := (@NativeWorld.FnPc.FgLib.region_okG native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation valN_at_sound := (@NativeWorld.FnPc.FgLib.valN_at_sound native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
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
From NativeWorld.Lib.Reusable Require YN0i.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
From NativeWorld.FnPc Require Import FgDefs FgSound FgLib CLang FnOwn.
From NativeWorld.FnPc Require Import FnLogLevel NamedProps.
From FnPc Require CLBin.
From NativeWorld.Lib Require Import ZAllocator.
From NativeWorld.Exp Require Import VnWire.
(* FV_lsl (fn-gen validation): the hand-proved contract of av_log_set_level (FnLogLevel.S_log_set_level, the named
   proposition NamedProps.av_log_set_level_ok) re-proved through the generic theorem FgSound.fg_sound: the code
   enters only through the checked certificate (one head: the 4 bytes at av_log_level, writable; FAuto). *)
Definition PC := CLBin.PC_av_log_set_level.
Definition LVL := CLBin.PC_av_log_level.
Definition HD : list fhead := [FH [] [YP09.mkRegion None LVL (LVL + 4) LVL (LVL + 4) []] (FAuto 12 [])].
Definition LV := Eval vm_compute in fg_leaves PC HD.
Lemma all_ok : fg_all PC HD = Some LV. Proof. vm_compute. reflexivity. Qed.
Definition xsf (i : nat) (s : fstate) (a : Z) (k : nat) : word := Z_to_bv 64 0.
Section p. Context {rc : RunCeil}.
Lemma entry : FgEntry ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) _ (S_log_set_level LVL) HD xsf.
Proof.
intros [fx L A regs mem md] lv Hpre. destruct Hpre as ((Hfrm & Harg & Hcp) & _ & Hp).
cbn [NativeWorld.FnPc.FnLogLevel.S_log_set_level sc_a sc_pre s_regs s_fx hs h_mem s_mem s_L s_A s_md] in Harg, Hp.
exists 0%nat. eexists. split; [unfold HD; reflexivity|]. unfold NativeWorld.FnPc.FgSound.head_ok. cbn [fh_M fh_conds].
set (E := fg_E (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) lv)) in *.
split; [split; [reflexivity | split]|].
- forall_split. apply (region_okG E (HS L A mem md) None LVL (LVL + 4) LVL (LVL + 4) _ LVL); [cbn [base_val]; lia | | lia | lia | forall_split].
  replace (LVL + 4 - LVL) with 4 by lia. exact Hp.
- disj_tac.
- split; [forall_split|]. notowned_tac.
Qed.
Lemma leaves : all_leaves ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) _ (S_log_set_level LVL) xsf 0 HD LV.
Proof.
cbn [NativeWorld.FnPc.FgSound.all_leaves HD LV]. repeat split. forall_split.
intros [fx L A regs mem md] lv Hpre Hok ms1 HS1 Hfr Hra Hpres; cbn [fst snd] in *.
destruct Hpre as ((Hfrm & Harg & Hcp) & _ & Hp). cbn [NativeWorld.FnPc.FnLogLevel.S_log_set_level sc_a sc_pre s_regs s_fx hs h_mem s_mem s_L s_A s_md] in Harg, Hp.
set (E := fg_E (FS fx L A regs mem md) (xsf 0 (FS fx L A regs mem md) lv)) in *.
pose proof HS1 as (_ & _ & _ & _ & _ & _ & _ & HM1 & _).
cbn [NativeWorld.FnPc.FnLogLevel.S_log_set_level sc_ret sc_stk].
split; [hsame_tac Hfr|]. split.
- intros i Hi. cbn [h_mem]. rewrite hmem0_mbyte.
  pose proof (valN_at_sound E _ _ None LVL 4 (SOff 10 0) HM1 eq_refl i Hi) as V. cbn [base_val] in V.
  replace (LVL + i) with (0 + LVL + i) by lia. rewrite V. do 2 f_equal. cbn [sv_denot].
  rewrite Z.add_0_r, Z_to_bv_bv_unsigned. unfold E, fg_E. rewrite h_ew_r by lia.
  pose proof (Harg 0%nat lv eq_refl ltac:(lia)) as H0. exact H0.
- intros i Hi. cbn [h_mem]. destruct (mem_eq_at (ms_mem ms1) (hmem 0 regs mem (ms_mem ms1)) (LVL + i)) as [_ W].
  { apply hmem_eq. lia. }
  apply W. apply (in_wrange_writable E (ms_mem ms1) _ _ HM1). exists (YP09.mkRegion None LVL (LVL + 4) LVL (LVL + 4) [mkChunk LVL (CVal 4 (SOff 10 0))]).
  split; [cbn; left; reflexivity | cbn [r_base r_wlo r_whi base_val]; lia].
Qed.
End p.
Theorem av_log_set_level_ok_fg : NativeWorld.FnPc.NamedProps.av_log_set_level_ok.
Proof. intros rc. exact (fg_sound ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) rc) _ (S_log_set_level LVL) PC HD xsf LV all_ok entry leaves). Qed.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
