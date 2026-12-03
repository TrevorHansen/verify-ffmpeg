From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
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
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation l_bytes4 := (@NativeWorld.Exp.LeafEnt.l_bytes4 native_image_ctx) (only parsing).
Local Notation l_chunk_cval := (@NativeWorld.Exp.LeafEnt.l_chunk_cval native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation vnullV_pos_postK := (@NativeWorld.Exp.VnKTop.vnullV_pos_postK native_image_ctx) (only parsing).
Local Notation vnullV_zero_postK := (@NativeWorld.Exp.VnKTop.vnullV_zero_postK native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation vnull_PMRA := (@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) (only parsing).
Local Notation vnull_RN := (@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) (only parsing).
Local Notation vnull_TABS := (@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) (only parsing).
Local Notation vnull_contract_r_on := (@NativeWorld.Exp.NetVHalf.vnull_contract_r_on native_image_ctx) (only parsing).
Local Notation vnull_first0_ok := (@NativeWorld.Exp.VnC_first0.vnull_first0_ok native_image_ctx) (only parsing).
Local Notation vnull_first_ok := (@NativeWorld.Exp.VnC_first.vnull_first_ok native_image_ctx) (only parsing).
Local Notation vnull_hw4_in_hw := (@NativeWorld.Exp.VnFinal.vnull_hw4_in_hw native_image_ctx) (only parsing).
Local Notation vnull_later0_ok := (@NativeWorld.Exp.VnC_later0.vnull_later0_ok native_image_ctx) (only parsing).
Local Notation vnull_later_ok := (@NativeWorld.Exp.VnC_later.vnull_later_ok native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer, after kit-net-anull's
   NetHalf.anull_contract_r_small.  VNULL's net harness contract for payloads of at most 1024 bytes
   (NetVHalf.vnull_contract_r_on (fun n => n <= 1024)), and plain_halts from the large half.  The checked certificates
   start from VnEnt's entries v_*, whose relro region holds only the contract's read globals HX_hr (VnEnt.V_RELRO),
   so the image bytes they need are exactly lib_pre_x's rodata_ok on HX_hr (VnEntOk.p_hrV).
   From lib_pre_xr:
   - lib_pre_x over anull_shape at BdA (pre_anull_of_netV: RIa gives the resource clauses);
   - p_hrV: the image bytes of HX_hr (rodata_ok);
   - cpu flags v40 / v41 (writable, so defined), and vnull_HI's two forms: c = NULL (first call, av_log_level = v43)
     or c = &ff_vnull_decoder with av_log_level = 0 (later call);
   - n = 0 or 0 < n.
   Each of the four cases is VnKTop.vnullV_{pos,zero}_postK at net_shape BdA with the kernel-checked verdict of
   VnC_first / VnC_later / VnC_first0 / VnC_later0, its certLR_ok and certB_live lemmas (VnLive), VNULL's numbers
   (DrvKNum), the allocator premises of VnWire, and RIa at entry and return (RK 8000 (2 ^ 28 + 8192) 2 _ 0).  At the return,
   vnull_K_okK's globals give vnull_HI's second form and its RK gives RIa, so lib_post_xr holds. *)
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

Lemma room_BdA_a : room (rb_iter 4 BdA) RES_N.
Proof.
unfold BdA, rb_iter, rb_step, room, Bal7a.bnd, brkb, MAXD, shcap, page_round, hmN, LmN, RES_N, MG_LIVE, MG_SLOTS, MG_REQ, MMAX, PGSZ, IB, UNIT,
  METAS_PER_AREA; cbn; lia.
Qed.
Lemma pre_anull_of_netV : forall (rc : RunCeil) (fx : FPState) L A regs mem md p n pl b,
  lib_pre_x (LS:=net_shape BdA) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) LIB_STACK EMPTY L A regs mem md RA_LIB p n pl b ->
  RIa rc A ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) LIB_STACK EMPTY L A regs mem md RA_LIB p n pl BdA.
Proof.
intros rc fx L A regs mem md p n pl b [HP0 [Hlen [HD [_ [_ R]]]]] HRI.
split; [exact HP0|]. split; [exact Hlen|]. split; [exact HD|]. split; [exact (RIa_res rc A HRI)|].
split; [exact room_BdA_a | exact R].
Qed.

Theorem vnull_contract_r_small : vnull_contract_r_on (fun n => n <= 1024).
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
  split; [split; [exact Hpost | right; split; [exact G1 | exact G2]] | exact HRK']. }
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
  + exact (vnullV_zero_postK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnC_first0.XS0 8 NativeWorld.Exp.VnC_first0.CZ_first 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 K HP HPa HRIA RESF Hfrm HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_first0.vnull_first0_ok fx) NativeWorld.Exp.VnC_first0.vnull_first0_lr NativeWorld.Exp.VnLive.live_first0 HK').
  + exact (vnullV_pos_postK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP NativeWorld.Exp.VnC_first.FULLP_first 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p n pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 K HP HPa HRIA RESF Hfrm ltac:(lia) HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_first.vnull_first_ok fx) NativeWorld.Exp.VnC_first.vnull_first_lr NativeWorld.Exp.VnLive.live_first HK').
- (* a later call: c = &ff_vnull_decoder, av_log_level = 0 *)
  assert (B43 : forall k, (k < 4)%nat -> mbyte zsegs mem (0x1f1dc0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))).
  { intros k Hk. pose proof (Hl0 (Z.of_nat k) ltac:(lia)) as X. rewrite X.
    destruct k as [|[|[|[|k]]]]; try lia; reflexivity. }
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk 0x202590 (CVal 8 (SLit L_C))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR L_C HcC)).
  assert (Hl : chunk_ok zsegs (l_envP regs fp_regs v40 v41 0 pl) mem 0 (mkChunk 0x1f1dc0 (CVal 4 (SLit 0))))
    by exact (l_chunk_cval (l_envP regs fp_regs v40 v41 0 pl) mem 0x1f1dc0 4 (SLit 0) 0 eq_refl ltac:(lia) B43).
  destruct (Z.eq_dec n 0) as [-> | Hnz].
  + exact (vnullV_zero_postK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnC_later0.XS0 8 NativeWorld.Exp.VnC_later0.CZ_later 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p pl b BdA (SLit L_C) (SLit 0) v40 v41 0 K HP HPa HRIA RESF Hfrm HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_later0.vnull_later0_ok fx) NativeWorld.Exp.VnC_later0.vnull_later0_lr NativeWorld.Exp.VnLive.live_later0 HK').
  + exact (vnullV_pos_postK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
      true 64 128 RES_N NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP NativeWorld.Exp.VnC_later.FULLP_later 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6
      L A regs mem md p n pl b BdA (SLit L_C) (SLit 0) v40 v41 0 K HP HPa HRIA RESF Hfrm ltac:(lia) HR R40 R41 B40 B41 Hc Hl
      vnull_hw4_in_hw (NativeWorld.Exp.VnC_later.vnull_later_ok fx) NativeWorld.Exp.VnC_later.vnull_later_lr NativeWorld.Exp.VnLive.live_later HK').
Qed.



Print Assumptions vnull_contract_r_small.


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

(* Global official composition: specialize the proved family at the actual run. *)
From NativeWorld Require Import NativeRunImage OfficialEntryFacts.
#[local] Existing Instance PropExec.fx0.
Theorem vnull_plain_halts_net_of_large :
 (forall image : NativeRunImage, @vnull_contract_r_on image (fun n => 1024 < n)) -> Statements.plain_halts.
Proof.
 intros HL. apply vnull_plain_halts_net_of_halves.
 - intros image. exact (@vnull_contract_r_small image).
 - exact HL.
Qed.
