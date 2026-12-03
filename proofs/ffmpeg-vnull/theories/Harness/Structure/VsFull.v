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
Require NativeWorld.VSkel.VsBridge.
Require NativeWorld.VSkel.VsBridgeA.
Require NativeWorld.VSkel.VsLarge.
Require NativeWorld.VSkel.VsSmall.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation S1 := (@NativeWorld.Exp.ReaW0e.S1 native_image_ctx) (only parsing).
Local Notation XS := (@NativeWorld.Exp.ReaX01.XS native_image_ctx) (only parsing).
Local Notation driveP_ok := (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) (only parsing).
Local Notation l_bytes4 := (@NativeWorld.Exp.LeafEnt.l_bytes4 native_image_ctx) (only parsing).
Local Notation l_chunk_cval := (@NativeWorld.Exp.LeafEnt.l_chunk_cval native_image_ctx) (only parsing).
Local Notation lin := (@NativeWorld.Lib.Reusable.YN0n.lin native_image_ctx) (only parsing).
Local Notation pre_anull_of_netV := (@NativeWorld.Exp.VnHalf.pre_anull_of_netV native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation vnullJ_L1_ok := (@NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok native_image_ctx) (only parsing).
Local Notation vnullJ_L2n_ok := (@NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok native_image_ctx) (only parsing).
Local Notation vnullJ_L2z_ok := (@NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok native_image_ctx) (only parsing).
Local Notation vnullJ_preL_ok := (@NativeWorld.Exp.VnJ_preL.vnullJ_preL_ok native_image_ctx) (only parsing).
Local Notation vnullJ_pre_ok := (@NativeWorld.Exp.VnJ_pre.vnullJ_pre_ok native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation vnull_PMRA := (@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) (only parsing).
Local Notation vnull_RN := (@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) (only parsing).
Local Notation vnull_TABS := (@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) (only parsing).
Local Notation vnull_big_skel := (@NativeWorld.VSkel.VsLarge.vnull_big_skel native_image_ctx) (only parsing).
Local Notation vnull_contract_r_on := (@NativeWorld.Exp.NetVHalf.vnull_contract_r_on native_image_ctx) (only parsing).
Local Notation vnull_first0_ok := (@NativeWorld.Exp.VnC_first0.vnull_first0_ok native_image_ctx) (only parsing).
Local Notation vnull_first_ok := (@NativeWorld.Exp.VnC_first.vnull_first_ok native_image_ctx) (only parsing).
Local Notation vnull_hw4_in_hw := (@NativeWorld.Exp.VnFinal.vnull_hw4_in_hw native_image_ctx) (only parsing).
Local Notation vnull_later0_ok := (@NativeWorld.Exp.VnC_later0.vnull_later0_ok native_image_ctx) (only parsing).
Local Notation vnull_later_ok := (@NativeWorld.Exp.VnC_later.vnull_later_ok native_image_ctx) (only parsing).
Local Notation vnull_pos_skel := (@NativeWorld.VSkel.VsSmall.vnull_pos_skel native_image_ctx) (only parsing).
Local Notation vnull_zero_skel := (@NativeWorld.VSkel.VsSmall.vnull_zero_skel native_image_ctx) (only parsing).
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

(* ---------- the contract with the leak clause ---------- *)
Definition no_leak (A A' : astate) : Prop := (length (user_blocks A') <= length (user_blocks A))%nat.
Definition vnull_contract_nl_on (P : Z -> Prop) : Prop :=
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
        (RIa rc) LIB_STACK L A regs mem md p n b l L' A' regs' mem' md' /\ no_leak A A') ->
    realizes zsegs c' (K l)) ->
  realizes zsegs (mkCfg (mkst regs (Z_to_bv 64 LIBPC) mem (seg_rom zsegs)) md) (@LIBK (net_shape BdA) pl (m_fs md) K).

Lemma r_of_nl : forall P, vnull_contract_nl_on P -> vnull_contract_r_on P.
Proof.
intros P H rc fx L A regs mem md p n pl b K Hn Hpre Hf HK. apply (H rc fx L A regs mem md p n pl b K Hn Hpre Hf).
intros l c' (fx' & L' & A' & regs' & mem' & md' & Hc & Hf' & Hpost & _). apply HK. exists fx', L', A', regs', mem', md'. auto.
Qed.
Lemma nl_split : vnull_contract_nl_on (fun n => n <= 1024) -> vnull_contract_nl_on (fun n => 1024 < n) ->
  vnull_contract_nl_on (fun _ => True).
Proof.
intros HS HL rc fx L A regs mem md p n pl b K _ Hpre Hf HK. destruct (Z_le_gt_dec n 1024) as [Hn|Hn].
- exact (HS rc fx L A regs mem md p n pl b K Hn Hpre Hf HK).
- assert (Hn' : 1024 < n) by lia. exact (HL rc fx L A regs mem md p n pl b K Hn' Hpre Hf HK).
Qed.

(* ---------- splitting the existing whole-certificate verdicts at their joins ---------- *)
Lemma driveP_join_split : forall fx runf lc thr thrc N xs d ts J kJ gsJ sub rest ss k gs,
  (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) fx runf lc thr thrc N xs d ts (CUJoin J kJ gsJ sub rest) ss k gs = true ->
  fz_lt (tfzU ts) kJ = true /\ driveP_ok runf lc thr thrc N xs d ts rest J kJ gsJ = true /\
  driveP_ok runf lc thr thrc N xs d (TJU J kJ gsJ :: ts) sub ss k gs = true.
Proof.
intros fx runf lc thr thrc N xs d ts J kJ gsJ sub rest ss k gs H.
change ((fz_lt (tfzU ts) kJ && driveP_ok runf lc thr thrc N xs d ts rest J kJ gsJ) &&
  driveP_ok runf lc thr thrc N xs d (TJU J kJ gsJ :: ts) sub ss k gs = true) in H.
apply andb_prop in H as [H H3]. apply andb_prop in H as [H1 H2]. auto.
Qed.

Lemma split_P : forall fx J k g pre loop ss c0 (lin : bool) thr thrc N xs d,
  (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) fx (run_stopsU lin) leafP thr thrc N xs d [] (CUJoin J k g pre loop) ss c0 [] = true ->
  certLR_ok (CUJoin J k g pre loop) = true -> forall M, (certB_live 0 (CUJoin J k g pre loop) <= M)%nat ->
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d (map tj [(J, k, g)]) pre ss c0 [] = true /\
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d (map tj []) loop J k g = true /\
  sideB M pre [] /\ sideB M loop g /\ (KLR <= k)%nat.
Proof.
intros fx J k g pre loop ss c0 lin thr thrc N xs d V LR M LV.
destruct (driveP_join_split _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ V) as (_ & V2 & V3).
destruct (certLR_join _ _ _ _ _ LR) as (Hk & L1 & L2). destruct (live_join _ _ _ _ _ _ _ LV) as (M1 & M2).
repeat split; assumption.
Qed.

(* ---------- the <= 1024 half ---------- *)
Theorem vnull_contract_nl_small : vnull_contract_nl_on (fun n => n <= 1024).
Proof.
intros rc fx L A regs mem md p n pl b K Hn [[HP HI] HRIA] Hfrm HK.
pose proof (pre_anull_of_netV rc fx L A regs mem md p n pl b HP HRIA) as HPa.
assert (HR : forall a, p_hrV a -> mbyte zsegs mem a = seg_rom zsegs (Z_to_bv 64 a)).
{ destruct HP as [HP0 _]. destruct HP0 as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & Hro).
  intros a Ha. exact (Hro a (or_intror Ha)). }
assert (Hn0 : 0 <= n) by (destruct HP as [_ [Hlen _]]; lia).
change (@LIBK (net_shape BdA) pl (m_fs md) K) with (K (LL 0 (m_fs md) [])).
assert (RESF : forall A0, RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 -> res_ok A0 (@lib_delta (net_shape BdA) n b))
  by (intros A0 H; exact (RIa_res rc A0 H)).
assert (HK' : vnull_K_okK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) 8000 ((2 ^ 28 + 8192)) 2 L A regs mem md p n b K).
{ intros l c' (fx' & L' & A' & regs' & mem' & md' & Hc & Hf' & Hpost & G1 & G2 & Hcnt & HRK').
  apply HK. exists fx', L', A', regs', mem', md'.
  split; [exact Hc|]. split; [exact Hf'|].
  split; [split; [split; [exact Hpost | right; split; [exact G1 | exact G2]] | exact HRK'] | exact Hcnt]. }
destruct vnull_side_okK as (N1 & N2 & N3 & N4 & N5 & N6).
destruct (l_bytes4 mem 0x1f1da0 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1da0 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (0x1f1da0 + Z.of_nat k) ltac:(lia)))) as (v40 & R40 & B40).
destruct (l_bytes4 mem 0x1f1da4 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1da4 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (0x1f1da4 + Z.of_nat k) ltac:(lia)))) as (v41 & R41 & B41).
destruct HI as [Hc0 | (HcC & Hl0)].
- (* the first call: c = NULL *)
  destruct (l_bytes4 mem 0x1f1dc0 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1dc0 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
    mem (0x1f1dc0 + Z.of_nat k) ltac:(lia)))) as (v43 & R43 & B43).
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk 0x202590 (CVal 8 (SLit 0))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR 0 Hc0)).
  assert (Hl : chunk_ok zsegs (l_envP regs fp_regs v40 v41 v43 pl) mem 0 (mkChunk 0x1f1dc0 (CVal 4 (SOff 43 0))))
    by exact (l_chunk_cval (l_envP regs fp_regs v40 v41 v43 pl) mem 0x1f1dc0 4 (SOff 43 0) v43
                ltac:(rewrite l_denot_off0; reflexivity) ltac:(lia) B43).
  destruct (Z.eq_dec n 0) as [-> | Hnz].
  + exact (vnull_zero_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnC_first0.XS0 8 NativeWorld.Exp.VnC_first0.CZ_first 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 K HP HPa HRIA RESF Hfrm HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_first0.vnull_first0_ok fx) (conj NativeWorld.Exp.VnC_first0.vnull_first0_lr NativeWorld.Exp.VnLive.live_first0) HK').
  + destruct (split_P fx _ _ _ _ _ _ _ true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP (NativeWorld.Exp.VnC_first.vnull_first_ok fx)
      NativeWorld.Exp.VnC_first.vnull_first_lr 17 NativeWorld.Exp.VnLive.live_first) as (Vpre & Vloop & Spre & Sloop & Hk).
    exact (vnull_pos_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p n pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 K HP HPa HRIA RESF Hfrm ltac:(lia) HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw _ _ _ _ _ Vpre Vloop Spre Sloop Hk HK').
- (* a later call: c = &ff_vnull_decoder, av_log_level = 0 *)
  assert (B43 : forall k, (k < 4)%nat -> mbyte zsegs mem (0x1f1dc0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))).
  { intros k Hk. pose proof (Hl0 (Z.of_nat k) ltac:(lia)) as X. rewrite X.
    destruct k as [|[|[|[|k]]]]; try lia; reflexivity. }
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk 0x202590 (CVal 8 (SLit L_C))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR L_C HcC)).
  assert (Hl : chunk_ok zsegs (l_envP regs fp_regs v40 v41 0 pl) mem 0 (mkChunk 0x1f1dc0 (CVal 4 (SLit 0))))
    by exact (l_chunk_cval (l_envP regs fp_regs v40 v41 0 pl) mem 0x1f1dc0 4 (SLit 0) 0 eq_refl ltac:(lia) B43).
  destruct (Z.eq_dec n 0) as [-> | Hnz].
  + exact (vnull_zero_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnC_later0.XS0 8 NativeWorld.Exp.VnC_later0.CZ_later 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p pl b BdA (SLit L_C) (SLit 0) v40 v41 0 K HP HPa HRIA RESF Hfrm HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_later0.vnull_later0_ok fx) (conj NativeWorld.Exp.VnC_later0.vnull_later0_lr NativeWorld.Exp.VnLive.live_later0) HK').
  + destruct (split_P fx _ _ _ _ _ _ _ true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP (NativeWorld.Exp.VnC_later.vnull_later_ok fx)
      NativeWorld.Exp.VnC_later.vnull_later_lr 17 NativeWorld.Exp.VnLive.live_later) as (Vpre & Vloop & Spre & Sloop & Hk).
    exact (vnull_pos_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p n pl b BdA (SLit L_C) (SLit 0) v40 v41 0 K HP HPa HRIA RESF Hfrm ltac:(lia) HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw _ _ _ _ _ Vpre Vloop Spre Sloop Hk HK').
Qed.

(* ---------- the > 1024 half ---------- *)
Lemma split_J : forall M, certLR_ok NativeWorld.Exp.HdJBA6.FULL = true -> (certB_live 0 NativeWorld.Exp.HdJBA6.FULL <= M)%nat ->
  sideB M NativeWorld.Exp.HdJPA6.PRE [] /\ sideB M NativeWorld.Exp.HdJBA6.L1 NativeWorld.Exp.HdJPA6.GS1 /\ sideB M NativeWorld.Exp.HdJBA6.L2z NativeWorld.Exp.HdJPA6.GS2z /\ sideB M NativeWorld.Exp.HdJBA6.L2n NativeWorld.Exp.HdJPA6.GS2n /\
  (KLR <= NativeWorld.Exp.HdJPA6.K1)%nat /\ (KLR <= NativeWorld.Exp.HdJPA6.K2z)%nat /\ (KLR <= NativeWorld.Exp.HdJPA6.K2n)%nat.
Proof.
intros M LR LV. unfold NativeWorld.Exp.HdJBA6.FULL in LR, LV.
destruct (certLR_join _ _ _ _ _ LR) as (k1 & LRa & LR1). destruct (certLR_join _ _ _ _ _ LRa) as (k2z & LRb & LR2z).
destruct (certLR_join _ _ _ _ _ LRb) as (k2n & LRpre & LR2n).
destruct (live_join _ _ _ _ _ _ _ LV) as (LVa & LV1). destruct (live_join _ _ _ _ _ _ _ LVa) as (LVb & LV2z).
destruct (live_join _ _ _ _ _ _ _ LVb) as (LVpre & LV2n).
unfold sideB. repeat split; assumption.
Qed.
Lemma split_JL : forall M, certLR_ok NativeWorld.Exp.HdJBA6.FULLL = true -> (certB_live 0 NativeWorld.Exp.HdJBA6.FULLL <= M)%nat ->
  sideB M NativeWorld.Exp.HdJPA6.PREL [].
Proof.
intros M LR LV. unfold NativeWorld.Exp.HdJBA6.FULLL in LR, LV.
destruct (certLR_join _ _ _ _ _ LR) as (_ & LRa & _). destruct (certLR_join _ _ _ _ _ LRa) as (_ & LRb & _).
destruct (certLR_join _ _ _ _ _ LRb) as (_ & LRpre & _).
destruct (live_join _ _ _ _ _ _ _ LV) as (LVa & _). destruct (live_join _ _ _ _ _ _ _ LVa) as (LVb & _).
destruct (live_join _ _ _ _ _ _ _ LVb) as (LVpre & _).
split; assumption.
Qed.

Theorem vnull_contract_nl_large : vnull_contract_nl_on (fun n => 1024 < n).
Proof.
intros rc fx L A regs mem md p n pl b K Hn [[HP HI] HRIA] Hfrm HK.
pose proof (pre_anull_of_netV rc fx L A regs mem md p n pl b HP HRIA) as HPa.
assert (HR : forall a, p_hrV a -> mbyte zsegs mem a = seg_rom zsegs (Z_to_bv 64 a)).
{ destruct HP as [HP0 _]. destruct HP0 as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & Hro).
  intros a Ha. exact (Hro a (or_intror Ha)). }
assert (Hroom : n < 2 ^ 28) by (destruct HP as (_ & _ & _ & _ & Hr & _); exact Hr).
assert (Hn' : 1025 <= n <= CSMAX) by (unfold CSMAX; lia).
change (@LIBK (net_shape BdA) pl (m_fs md) K) with (K (LL 0 (m_fs md) [])).
assert (RESF : forall A0, RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 -> res_ok A0 (@lib_delta (net_shape BdA) n b))
  by (intros A0 H; exact (RIa_res rc A0 H)).
assert (HK' : vnull_K_okK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) 8000 ((2 ^ 28 + 8192)) 2 L A regs mem md p n b K).
{ intros l c' (fx' & L' & A' & regs' & mem' & md' & Hc & Hf' & Hpost & G1 & G2 & Hcnt & HRK').
  apply HK. exists fx', L', A', regs', mem', md'.
  split; [exact Hc|]. split; [exact Hf'|].
  split; [split; [split; [exact Hpost | right; split; [exact G1 | exact G2]] | exact HRK'] | exact Hcnt]. }
destruct vnull_side_okJ as (N1 & N2 & N3 & N4 & N5 & N6).
destruct (split_J 21 NativeWorld.Exp.VnJC.vnullJ_first_lr NativeWorld.Exp.VnJC.vnullJ_live_first) as (Spre & S1 & S2z & S2n & Hk1 & Hk2z & Hk2n).
pose proof (split_JL 21 NativeWorld.Exp.VnJC.vnullJ_later_lr NativeWorld.Exp.VnJC.vnullJ_live_later) as SpreL.
destruct (l_bytes4 mem 0x1f1da0 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1da0 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (0x1f1da0 + Z.of_nat k) ltac:(lia)))) as (v40 & R40 & B40).
destruct (l_bytes4 mem 0x1f1da4 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1da4 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (0x1f1da4 + Z.of_nat k) ltac:(lia)))) as (v41 & R41 & B41).
destruct HI as [Hc0 | (HcC & Hl0)].
- (* the first call: c = NULL *)
  destruct (l_bytes4 mem 0x1f1dc0 (fun k Hk => proj2 (rw_check_sound B 4 0x1f1dc0 ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
    mem (0x1f1dc0 + Z.of_nat k) ltac:(lia)))) as (v43 & R43 & B43).
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk 0x202590 (CVal 8 (SLit 0))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR 0 Hc0)).
  assert (Hl : chunk_ok zsegs (l_envJ regs fp_regs v40 v41 v43 pl p) mem 0 (mkChunk 0x1f1dc0 (CVal 4 (SOff 43 0))))
    by exact (l_chunk_cval (l_envJ regs fp_regs v40 v41 v43 pl p) mem 0x1f1dc0 4 (SOff 43 0) v43
                ltac:(rewrite l_denot_off0; reflexivity) ltac:(lia) B43).
  exact (vnull_big_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
    true 64 128 NativeWorld.Exp.CfgRun.NMAX NativeWorld.Exp.HdJPA6.XS 8 8000 ((2 ^ 28 + 8192)) 6 2 21 N1 N2 N3 N4 N5 N6
    L A regs mem md p n pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 K HP HPa HRIA RESF Hfrm Hn' HR R40 R41 B40 B41 Hc Hl
    vnull_hw4_in_hw NativeWorld.Exp.HdJPA6.P1 NativeWorld.Exp.HdJPA6.P2z NativeWorld.Exp.HdJPA6.P2n NativeWorld.Exp.HdJPA6.K1 NativeWorld.Exp.HdJPA6.K2z NativeWorld.Exp.HdJPA6.K2n NativeWorld.Exp.HdJPA6.GS1 NativeWorld.Exp.HdJPA6.GS2z NativeWorld.Exp.HdJPA6.GS2n
    NativeWorld.Exp.HdJPA6.PRE NativeWorld.Exp.HdJBA6.L1 NativeWorld.Exp.HdJBA6.L2z NativeWorld.Exp.HdJBA6.L2n
    (NativeWorld.Exp.VnJ_pre.vnullJ_pre_ok fx) (NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok fx) (NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok fx) (NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok fx)
    Spre S1 S2z S2n Hk1 Hk2z Hk2n HK').
- (* a later call: c = &ff_vnull_decoder, av_log_level = 0 *)
  assert (B43 : forall k, (k < 4)%nat -> mbyte zsegs mem (0x1f1dc0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))).
  { intros k Hk. pose proof (Hl0 (Z.of_nat k) ltac:(lia)) as X. rewrite X.
    destruct k as [|[|[|[|k]]]]; try lia; reflexivity. }
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk 0x202590 (CVal 8 (SLit L_C))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR L_C HcC)).
  assert (Hl : chunk_ok zsegs (l_envJ regs fp_regs v40 v41 0 pl p) mem 0 (mkChunk 0x1f1dc0 (CVal 4 (SLit 0))))
    by exact (l_chunk_cval (l_envJ regs fp_regs v40 v41 0 pl p) mem 0x1f1dc0 4 (SLit 0) 0 eq_refl ltac:(lia) B43).
  exact (vnull_big_skel (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
    true 64 128 NativeWorld.Exp.CfgRun.NMAX NativeWorld.Exp.HdJPA6.XS 8 8000 ((2 ^ 28 + 8192)) 6 2 21 N1 N2 N3 N4 N5 N6
    L A regs mem md p n pl b BdA (SLit L_C) (SLit 0) v40 v41 0 K HP HPa HRIA RESF Hfrm Hn' HR R40 R41 B40 B41 Hc Hl
    vnull_hw4_in_hw NativeWorld.Exp.HdJPA6.P1 NativeWorld.Exp.HdJPA6.P2z NativeWorld.Exp.HdJPA6.P2n NativeWorld.Exp.HdJPA6.K1 NativeWorld.Exp.HdJPA6.K2z NativeWorld.Exp.HdJPA6.K2n NativeWorld.Exp.HdJPA6.GS1 NativeWorld.Exp.HdJPA6.GS2z NativeWorld.Exp.HdJPA6.GS2n
    NativeWorld.Exp.HdJPA6.PREL NativeWorld.Exp.HdJBA6.L1 NativeWorld.Exp.HdJBA6.L2z NativeWorld.Exp.HdJBA6.L2n
    (NativeWorld.Exp.VnJ_preL.vnullJ_preL_ok fx) (NativeWorld.Exp.VnJ_L1.vnullJ_L1_ok fx) (NativeWorld.Exp.VnJ_L2z.vnullJ_L2z_ok fx) (NativeWorld.Exp.VnJ_L2n.vnullJ_L2n_ok fx)
    SpreL S1 S2z S2n Hk1 Hk2z Hk2n HK').
Qed.

(* ---------- the final theorems ---------- *)
Theorem vnull_no_leak : vnull_contract_nl_on (fun _ => True).
Proof. exact (nl_split vnull_contract_nl_small vnull_contract_nl_large). Qed.

Theorem vnull_contract_r_small_skel : vnull_contract_r_on (fun n => n <= 1024).
Proof. exact (r_of_nl _ vnull_contract_nl_small). Qed.
Theorem vnull_contract_r_large_skel : vnull_contract_r_on (fun n => 1024 < n).
Proof. exact (r_of_nl _ vnull_contract_nl_large). Qed.



Print Assumptions vnull_no_leak.
Print Assumptions vnull_contract_r_small_skel.
Print Assumptions vnull_contract_r_large_skel.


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

(* Global official composition: specialize the proved family at the actual run. *)
From NativeWorld Require Import NativeRunImage OfficialEntryFacts.
#[local] Existing Instance PropExec.fx0.
Theorem vnull_plain_halts_skel : Statements.plain_halts.
Proof.
 apply vnull_plain_halts_net_of_halves.
 - intros image. exact (@vnull_contract_r_small_skel image).
 - intros image. exact (@vnull_contract_r_large_skel image).
Qed.
