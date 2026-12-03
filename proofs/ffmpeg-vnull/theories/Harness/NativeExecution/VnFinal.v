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
Require NativeWorld.Exp.VnKTop.
Require NativeWorld.Exp.VnLive.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation vnullV_pos_contractK_v := (@NativeWorld.Exp.VnKTop.vnullV_pos_contractK_v native_image_ctx) (only parsing).
Local Notation vnullV_zero_contractK_v := (@NativeWorld.Exp.VnKTop.vnullV_zero_contractK_v native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation vnull_first0_ok := (@NativeWorld.Exp.VnC_first0.vnull_first0_ok native_image_ctx) (only parsing).
Local Notation vnull_first_ok := (@NativeWorld.Exp.VnC_first.vnull_first_ok native_image_ctx) (only parsing).
Local Notation vnull_later0_ok := (@NativeWorld.Exp.VnC_later0.vnull_later0_ok native_image_ctx) (only parsing).
Local Notation vnull_later_ok := (@NativeWorld.Exp.VnC_later.vnull_later_ok native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.  VnKTop's contract theorems at
   VNULL's numbers (vnullV_pos_contractK_v / vnullV_zero_contractK_v, from the entries VnEnt.v_*: relro restricted to
   the contract's HX_hr, image bytes premise VnEntOk.p_hrV) instantiated with the kernel-checked verdicts of
   VnC_first / VnC_later (0 < n <= 1024) and VnC_first0 / VnC_later0 (n = 0), their certLR_ok lemmas, VnLive's
   certB_live bounds, and hw4's inclusion in the contract's written globals (vnull_hw4_in_hw, from VNULL's HX_hw).
   First call: c = NULL and av_log_level = atom 43; later call: c = &ff_vnull_decoder and av_log_level = 0. *)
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
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require VnBody VnC_first VnC_later VnC_first0 VnC_later0 VnLive.

Lemma vnull_ms_hw_v : ms_hw src0_msyms =
  [(0x1f1da0, 0x1f1da8); (0x1f1dc0, 0x1f1dc4); (0x202590, 0x2025a8); (0x2031f0, 0x2031f8)].
Proof. reflexivity. Qed.
Lemma vnull_hw4_in_hw : forall a, hw4 a -> exists q, In q (ms_hw src0_msyms) /\ fst q <= a < snd q.
Proof.
intros a Ha. rewrite vnull_ms_hw_v. unfold hw4 in Ha.
destruct Ha as [Ha|[Ha|[Ha|Ha]]];
  [exists (0x1f1da0, 0x1f1da8) | exists (0x1f1dc0, 0x1f1dc4) | exists (0x202590, 0x2025a8) | exists (0x2031f0, 0x2031f8)];
  (split; [cbn; tauto | cbn [fst snd]; exact Ha]).
Qed.

Section u. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.

Corollary vnull_first_contractK : forall L0 A0 regs0 mem0 md0 p n pl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr -> 0 < n <= 1024 ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 (SLit 0)))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 (SOff 43 0))) ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p n (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros L0 A0 regs0 mem0 md0 p n pl v40 v41 v43 K HP HRK0 Hf Hn HR R40 R41 B40 B41 Hc Hl HK.
exact (vnullV_pos_contractK_v API AX PMRA TABS RN true 64 128 NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP NativeWorld.Exp.VnC_first.FULLP_first L0 A0 regs0 mem0 md0 p n pl (SLit 0) (SOff 43 0) v40 v41 v43 K
  HP HRK0 Hf Hn HR R40 R41 B40 B41 Hc Hl vnull_hw4_in_hw (NativeWorld.Exp.VnC_first.vnull_first_ok fx) NativeWorld.Exp.VnC_first.vnull_first_lr NativeWorld.Exp.VnLive.live_first HK).
Qed.

Corollary vnull_later_contractK : forall L0 A0 regs0 mem0 md0 p n pl v40 v41 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr -> 0 < n <= 1024 ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 (SLit L_C)))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 0 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 (SLit 0))) ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p n (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros L0 A0 regs0 mem0 md0 p n pl v40 v41 K HP HRK0 Hf Hn HR R40 R41 B40 B41 Hc Hl HK.
exact (vnullV_pos_contractK_v API AX PMRA TABS RN true 64 128 NativeWorld.Exp.VnBody.XSP NativeWorld.Exp.VnBody.DVP NativeWorld.Exp.VnC_later.FULLP_later L0 A0 regs0 mem0 md0 p n pl (SLit L_C) (SLit 0) v40 v41 0 K
  HP HRK0 Hf Hn HR R40 R41 B40 B41 Hc Hl vnull_hw4_in_hw (NativeWorld.Exp.VnC_later.vnull_later_ok fx) NativeWorld.Exp.VnC_later.vnull_later_lr NativeWorld.Exp.VnLive.live_later HK).
Qed.

Corollary vnull_first0_contractK : forall L0 A0 regs0 mem0 md0 p pl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 (SLit 0)))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 (SOff 43 0))) ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p 0 (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros L0 A0 regs0 mem0 md0 p pl v40 v41 v43 K HP HRK0 Hf HR R40 R41 B40 B41 Hc Hl HK.
exact (vnullV_zero_contractK_v API AX PMRA TABS RN true 64 128 NativeWorld.Exp.VnC_first0.XS0 8 NativeWorld.Exp.VnC_first0.CZ_first L0 A0 regs0 mem0 md0 p pl (SLit 0) (SOff 43 0) v40 v41 v43 K
  HP HRK0 Hf HR R40 R41 B40 B41 Hc Hl vnull_hw4_in_hw (NativeWorld.Exp.VnC_first0.vnull_first0_ok fx) NativeWorld.Exp.VnC_first0.vnull_first0_lr NativeWorld.Exp.VnLive.live_first0 HK).
Qed.

Corollary vnull_later0_contractK : forall L0 A0 regs0 mem0 md0 p pl v40 v41 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 (SLit L_C)))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 0 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 (SLit 0))) ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p 0 (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros L0 A0 regs0 mem0 md0 p pl v40 v41 K HP HRK0 Hf HR R40 R41 B40 B41 Hc Hl HK.
exact (vnullV_zero_contractK_v API AX PMRA TABS RN true 64 128 NativeWorld.Exp.VnC_later0.XS0 8 NativeWorld.Exp.VnC_later0.CZ_later L0 A0 regs0 mem0 md0 p pl (SLit L_C) (SLit 0) v40 v41 0 K
  HP HRK0 Hf HR R40 R41 B40 B41 Hc Hl vnull_hw4_in_hw (NativeWorld.Exp.VnC_later0.vnull_later0_ok fx) NativeWorld.Exp.VnC_later0.vnull_later0_lr NativeWorld.Exp.VnLive.live_later0 HK).
Qed.
End u.
Print Assumptions vnull_first_contractK.
Print Assumptions vnull_later_contractK.
Print Assumptions vnull_first0_contractK.
Print Assumptions vnull_later0_contractK.

End NativeWorldImage.
