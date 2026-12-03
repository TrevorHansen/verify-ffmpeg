From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.NetStart2.
Require NativeWorld.Exp.VnullHI.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1c.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.Lib.ZComplete.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.ZNet.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation src0_msyms := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Local Notation tgt_API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) (only parsing).
Local Notation tgt_harness_contract_r := (@NativeWorld.Lib.ZNet.tgt_harness_contract_r native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: written for ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.  VNULL's net harness contract
   (ZNet.tgt_harness_contract_r (vnull_HI zsegs) RIa BdA) split by payload length, as kit-net-anull's NetHalf.v does
   for ANULL: vnull_contract_r_on P is the contract with the extra premise P n; the halves n <= 1024 and 1024 < n give
   the contract (vnull_contract_r_split) and, by NetStart2.vnull_plain_halts_net, the repository's plain_halts
   (vnull_plain_halts_net_of_halves). *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k YO03 YO04.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld Require Import ZImage.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import VnullHI.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import NetStart2.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.

Definition vnull_contract_r_on (P : Z -> Prop) : Prop :=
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
        (RIa rc) LIB_STACK L A regs mem md p n b l L' A' regs' mem' md') ->
    realizes zsegs c' (K l)) ->
  realizes zsegs (mkCfg (mkst regs (Z_to_bv 64 LIBPC) mem (seg_rom zsegs)) md) (@LIBK (net_shape BdA) pl (m_fs md) K).

Theorem vnull_contract_r_split :
  vnull_contract_r_on (fun n => n <= 1024) -> vnull_contract_r_on (fun n => 1024 < n) ->
  tgt_harness_contract_r (vnull_HI zsegs) RIa BdA.
Proof.
intros HS HL rc fx L A regs mem md p n pl b K Hpre Hf HK.
destruct (Z_le_gt_dec n 1024) as [Hn|Hn].
- exact (HS rc fx L A regs mem md p n pl b K Hn Hpre Hf HK).
- assert (Hn' : 1024 < n) by lia. exact (HL rc fx L A regs mem md p n pl b K Hn' Hpre Hf HK).
Qed.



Print Assumptions vnull_contract_r_split.


End NativeWorldImage.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k YO03 YO04.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer Require Statements.
From NativeWorld Require Import ZImage.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import VnullHI.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import NetStart2.
Import ListNotations.
Open Scope Z_scope.

(* Global official composition: specialize the proved family at the actual run. *)
From NativeWorld Require Import NativeRunImage OfficialEntryFacts.
#[local] Existing Instance PropExec.fx0.
Theorem vnull_plain_halts_net_of_halves :
 (forall image : NativeRunImage, @vnull_contract_r_on image (fun n => n <= 1024)) ->
 (forall image : NativeRunImage, @vnull_contract_r_on image (fun n => 1024 < n)) -> Statements.plain_halts.
Proof.
 intros HS HL. apply vnull_plain_halts_net. intros image.
 exact (@vnull_contract_r_split image (HS image) (HL image)).
Qed.
