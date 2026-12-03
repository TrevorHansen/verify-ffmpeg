From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgRun.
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
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2EntOk.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJ2Top2.
Require NativeWorld.Exp.DrvKLeaf.
Require NativeWorld.Exp.DrvKSound.
Require NativeWorld.Exp.DrvKSoundW.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRLeaf.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvPEntOk.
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
Require NativeWorld.Exp.HdJBA6.
Require NativeWorld.Exp.HdJPA6.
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
Require NativeWorld.Exp.NetStart2.
Require NativeWorld.Exp.NetVHalf.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnBody.
Require NativeWorld.Exp.VnC_first.
Require NativeWorld.Exp.VnC_first0.
Require NativeWorld.Exp.VnC_later.
Require NativeWorld.Exp.VnC_later0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnFinal.
Require NativeWorld.Exp.VnHalf.
Require NativeWorld.Exp.VnJC.
Require NativeWorld.Exp.VnJNum.
Require NativeWorld.Exp.VnJ_L1.
Require NativeWorld.Exp.VnJ_L2n.
Require NativeWorld.Exp.VnJ_L2z.
Require NativeWorld.Exp.VnJ_pre.
Require NativeWorld.Exp.VnJ_preL.
Require NativeWorld.Exp.VnKTop.
Require NativeWorld.Exp.VnLive.
Require NativeWorld.Exp.VnWire.
Require NativeWorld.Exp.VnullHI.
Require NativeWorld.FnPc.FV_final.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1c.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.Lib.ZComplete.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.ZNet.
Require NativeWorld.Finish.ExactPost.
Require NativeWorld.VSkel.VsBridge.
Require NativeWorld.VSkel.VsBridgeA.
Require NativeWorld.VSkel.VsFull.
Require NativeWorld.VSkel.VsLarge.
Require NativeWorld.VSkel.VsSmall.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation vnull_contract_nl_on := (@NativeWorld.VSkel.VsFull.vnull_contract_nl_on native_image_ctx) (only parsing).
Local Notation vnull_no_leak_fg := (@NativeWorld.FnPc.FV_final.vnull_no_leak_fg native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Written by Trevor Hansen, 2026-11, for the boundaries-first form of ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.
   VsFull: VNULL's plain_halts in the boundaries-first form, with nothing deferred.  Each half is the composition
   (SkCut.cut_sound) of pieces discharged by the certificate bridge from the EXISTING kernel-checked verdict Lemmas
   (VnC_first/later/first0/later0 for <= 1024; VnJ_pre/preL/L1/L2z/L2n for > 1024), split at their joins by one
   unfolding each (no verdict recomputed).  The argument plumbing is VnHalf's and VnFull's.
   The per-call leak statement: vnull_contract_nl_on adds to the contract's post the count clause of the drivers'
   return leaf (no more live blocks at return than at entry); with lib_post_x's "every entry block is still live at
   the same address" it says each call frees every block it allocated.  vnull_no_leak: for every payload. *)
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
From NativeWorld.Exp Require Import DrvPSound DrvPEnt DrvPEntOk LeafEnt LeafDefs.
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
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound DrvPEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW DrvLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
From NativeWorld.Exp Require Import VnEnt VnEntOk VnKTop.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import NetStart2 VnullHI NetVHalf VnWire VnFinal LeafEnt.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require VnBody VnC_first VnC_later VnC_first0 VnC_later0 VnLive.
From NativeWorld.Exp Require Import CfgDefs DrvJ2Defs DrvJ2Ent DrvJ2EntOk DrvJ2LDefs DrvJ2Top2 VnJNum VnHalf.
From NativeWorld.Exp Require CfgRun HdJPA6 HdJBA6 VnJC.
From Skel Require Import SkCut.
From NativeWorld.Exp Require VnJ_pre VnJ_preL VnJ_L1 VnJ_L2z VnJ_L2n.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge VsLarge VsSmall.

From Stdlib Require Import Permutation.
From VFinish Require Import ExactBlocks.
From NativeWorld.Finish Require Import ExactPost.
From NativeWorld.VSkel Require Import VsFull.
From NativeWorld.FnPc Require Import FV_final.

Definition vnull_contract_exact_on (P : Z -> Prop) : Prop :=
  forall (rc : RunCeil) (fx : FPState) L A regs mem md p n pl b (K : lleaf -> TSet),
  P n ->
  lib_pre_xr (LS:=net_shape BdA) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) (vnull_HI zsegs) (RIa rc)
    LIB_STACK EMPTY L A regs mem md RA_LIB p n pl b ->
  frm_zero fp_csr ->
  (forall (l : lleaf) (c' : config),
    (exists (fx' : FPState) L' A' regs' mem' md',
      c' = mkCfg (@mkst fx' regs' (Z_to_bv 64 RA_LIB) mem' (seg_rom zsegs)) md' /\
      frm_zero (@fp_csr fx') /\
      lib_post_xr (LS:=net_shape BdA) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) (vnull_HI zsegs)
        (RIa rc) LIB_STACK L A regs mem md p n b l L' A' regs' mem' md' /\ Permutation (live_block_pairs L A) (live_block_pairs L' A')) ->
    realizes zsegs c' (K l)) ->
  realizes zsegs (mkCfg (mkst regs (Z_to_bv 64 LIBPC) mem (seg_rom zsegs)) md) (@LIBK (net_shape BdA) pl (m_fs md) K).


Theorem vnull_exact_of_count : forall P,
  vnull_contract_nl_on P -> vnull_contract_exact_on P.
Proof.
intros P H rc fx L A regs mem md p n pl b K Hn Hpre Hfrm HK.
pose proof Hpre as [[[HP _] _] _].
destruct HP as (HM & HW & _).
assert (HL : layout_ok L A).
{ exact (mc_layout _ _ _ _ _ (proj1 HM)). }
apply (H rc fx L A regs mem md p n pl b K Hn Hpre Hfrm).
intros l c' (fx' & L' & A' & regs' & mem' & md' & Hc & Hfrm' & Hpost & HC).
apply HK. exists fx', L', A', regs', mem', md'.
split; [exact Hc|]. split; [exact Hfrm'|]. split; [exact Hpost|].
apply (exact_blocks_of_count_and_preservation L A L' A' HW HL HC).
destruct Hpost as [[HkeepPost _] _].
destruct HkeepPost as (_ & _ & _ & _ & _ & _ & _ & Hkeep & _).
exact Hkeep.
Qed.

Theorem vnull_no_leak_exact_fg : vnull_contract_exact_on (fun _ => True).
Proof. apply vnull_exact_of_count. exact vnull_no_leak_fg. Qed.
Print Assumptions vnull_no_leak_exact_fg.




End NativeWorldImage.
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
From NativeWorld.Exp Require Import DrvPSound DrvPEnt DrvPEntOk LeafEnt LeafDefs.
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
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound DrvPEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW DrvLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
From NativeWorld.Exp Require Import VnEnt VnEntOk VnKTop.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
Open Scope Z_scope.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import NetStart2 VnullHI NetVHalf VnWire VnFinal LeafEnt.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require VnBody VnC_first VnC_later VnC_first0 VnC_later0 VnLive.
From NativeWorld.Exp Require Import CfgDefs DrvJ2Defs DrvJ2Ent DrvJ2EntOk DrvJ2LDefs DrvJ2Top2 VnJNum VnHalf.
From NativeWorld.Exp Require CfgRun HdJPA6 HdJBA6 VnJC.
From Skel Require Import SkCut.
From NativeWorld.Exp Require VnJ_pre VnJ_preL VnJ_L1 VnJ_L2z VnJ_L2n.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge VsLarge VsSmall.
From Stdlib Require Import Permutation.
From VFinish Require Import ExactBlocks.
From NativeWorld.Finish Require Import ExactPost.
From NativeWorld.VSkel Require Import VsFull.
From NativeWorld.FnPc Require Import FV_final.

(* Global official composition: specialize the proved family at the actual run. *)
From NativeWorld Require Import NativeRunImage OfficialEntryFacts.
#[local] Existing Instance PropExec.fx0.
Theorem vnull_plain_halts_final : Statements.plain_halts.
Proof. exact vnull_plain_halts_fg. Qed.
