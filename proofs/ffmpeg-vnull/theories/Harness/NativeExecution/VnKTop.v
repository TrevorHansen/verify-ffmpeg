From Exp Require Import SmallMapBudget.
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
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation driveKW_sound := (@NativeWorld.Exp.DrvKSoundW.driveKW_sound native_image_ctx) (only parsing).
Local Notation driveK_sound := (@NativeWorld.Exp.DrvKSound.driveK_sound native_image_ctx) (only parsing).
Local Notation driveP_ok := (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) (only parsing).
Local Notation driveW_ok := (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) (only parsing).
Local Notation entry_invPV_gen := (@NativeWorld.Exp.VnEntOk.entry_invPV_gen native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation leafP_KW := (@NativeWorld.Exp.DrvKLeaf.leafP_KW native_image_ctx) (only parsing).
Local Notation lin := (@NativeWorld.Lib.Reusable.YN0n.lin native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvKTop.v (the ANULL run dir's tmp/t) for VNULL's kit, with the
   entry DrvPEnt.p_entryG V_RELRO (VnEnt: relro restricted to the contract's HX_hr), VnEntOk.entry_invPV_gen and its
   premise p_hrV (the contract's in_hr), and VnLRLeaf.rel_entryL, in place of P_IMG_RELRO, DrvPEntOk and DrvLRLeaf.
   Theorems renamed vnullV_*. *)
(* DrvKTop: VNULL's <= 1024 half with driveB's per-state allocator invariant RK (DrvBRes) in place of DrvLRTop's
   allocation budget DrvWSound.RIU N Fin 530 A0.  These are DrvLRTop.vnullV_pos_post / vnullV_zero_post /
   vnullV_pos_contract / vnullV_zero_contract with
   - RIU dropped, and in its place RK hmax Lm Ub A0 0 at entry: WF, EMP, KB hmax Lm and |user_blocks A0| <= Ub, which is
     exactly the net contract's allocator invariant at entry (lib_pre_xr's RI; ANULL's RIa = RK 8000 (2 ^ 28 + 8192) 2 _ 0);
   - the structural bound certB_live 0 c <= Mg (DrvBDefs; 17 on VNULL's FULLP, 13 on CZ: DrvKG), plus DrvBRes's
     numerics for (hmax, Lm, sb, Ub, Mg, N) (for VNULL's numbers: DrvKNum.vnull_side_okK);
   - RESF: RK hmax Lm Ub A 0 gives res_ok A (lib_delta n b) (net_shape BdA: NetStart2.RIa_res; anull_shape at
     b = bnd Ub hmax Lm sb: DrvKLeaf.resf_bnd, used in vnullV_pos_contractK_bnd / vnullV_zero_contractK_bnd);
   - the continuation condition vnull_K_okK (DrvKLeaf): vnull_K_ok plus RK hmax Lm Ub A' 0 at the return.
   The checker verdicts (driveP_ok / driveW_ok) and certLR_ok are unchanged.
   - vnullV_pos_postK (0 < n <= 1024): DrvKSound.driveK_sound on driveP_ok;
   - vnullV_zero_postK (n = 0): DrvKSoundW.driveKW_sound on driveW_ok;
   - vnullV_pos_contractK / vnullV_zero_contractK: the same for anull_shape alone, with LIBK in the conclusion;
   - vnullV_pos_contractK_v / vnullV_zero_contractK_v: at VNULL's numbers (hmax 8000, Lm (2 ^ 28 + 8192), sb 6, Ub 2, Mg 17,
     N = RES_N) and b = bnd 2 8000 (2 ^ 28 + 8192) 6 (= BdA), with the numerics and RESF discharged. *)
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

Section t. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.

Theorem vnullV_pos_postK : forall lin thr thrc N xs d c hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b' ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (lib_delta n b)) ->
  frm_zero fp_csr -> 0 < n <= 1024 ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d [] c (p_entryG V_RELRO 1 1024 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= Mg)%nat ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p n b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf Hn HR R40 R41 B40 B41 Hc Hl HW4 Hd Hcl Hlive HK.
destruct (entry_invPV_gen API TABS L0 A0 regs0 mem0 md0 p n pl b' c0 lvl v40 v41 v43 1 1024 HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & HPay & Hsp0 & Hsv).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p n pl b 1 1024 c0 lvl (l_envP regs0 fp_regs v40 v41 v43 pl) HP Hsp0) as HRel.
apply (driveK_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 md0 L0 A0 [] LIB_STACK (K (LL 0 (m_fs md0) [])) leafP
  (leafP_K API hmax Lm Ub L0 A0 regs0 mem0 md0 p n pl b (l_envP regs0 fp_regs v40 v41 v43 pl) K HP Hsp0 Hsv HW4 RESF HK)
  c [] (l_envP regs0 fp_regs v40 v41 v43 pl) (p_entryG V_RELRO 1 1024 c0 lvl) NativeWorld.Exp.DrvGen.K0 []
  (l_envP regs0 fp_regs v40 v41 v43 pl) (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0 L0 A0 Hd Hcl).
- split; [split; [split; [exact HI | exact Hid] | exact (HPay ltac:(lia))]|].
  split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|]. cbn [gbx map length]. lia.
- apply fagree_refl.
- reflexivity.
- exact Hlive.
- exact HRK0.
- exact I.
Qed.

Theorem vnullV_zero_postK : forall lin thr thrc N xs d c hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p pl b b' c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl b ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl b' ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (lib_delta 0 b)) ->
  frm_zero fp_csr -> 
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveW_ok lin leafP thr thrc N xs d [] c (p_entryG V_RELRO 0 0 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= Mg)%nat ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf HR R40 R41 B40 B41 Hc Hl HW4 Hd Hcl Hlive HK.
destruct (entry_invPV_gen API TABS L0 A0 regs0 mem0 md0 p 0 pl b' c0 lvl v40 v41 v43 0 0 HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & _ & Hsp0 & Hsv).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p 0 pl b 0 0 c0 lvl (l_envP regs0 fp_regs v40 v41 v43 pl) HP Hsp0) as HRel.
apply (driveKW_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 md0 L0 A0 [] LIB_STACK (K (LL 0 (m_fs md0) [])) leafP
  (leafP_KW API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 pl b (l_envP regs0 fp_regs v40 v41 v43 pl) K HP Hsp0 Hsv HW4 RESF HK)
  c [] (l_envP regs0 fp_regs v40 v41 v43 pl) (p_entryG V_RELRO 0 0 c0 lvl) NativeWorld.Exp.DrvGen.K0 []
  (l_envP regs0 fp_regs v40 v41 v43 pl) (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0 L0 A0 Hd Hcl).
- split; [split; [exact HI | exact Hid]|].
  split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|]. cbn [gbx map length]. lia.
- apply fagree_refl.
- reflexivity.
- exact Hlive.
- exact HRK0.
- exact I.
Qed.
End t.

(* the same for anull_shape alone (one lib_pre_x), with lib_contract_x's conclusion LIBK pl fs K *)
Section u. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.

Corollary vnullV_pos_contractK : forall lin thr thrc N xs d c hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p n pl b c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (@lib_delta anull_shape n b)) ->
  frm_zero fp_csr -> 0 < n <= 1024 ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d [] c (p_entryG V_RELRO 1 1024 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= Mg)%nat ->
  vnull_K_okK (LS:=anull_shape) API hmax Lm Ub L0 A0 regs0 mem0 md0 p n b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p n pl b c0 lvl v40 v41 v43 K HP. intros.
change (@LIBK anull_shape pl (m_fs md0) K) with (K (LL 0 (m_fs md0) [])).
eapply (vnullV_pos_postK (LS:=anull_shape) API AX PMRA TABS RN lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  L0 A0 regs0 mem0 md0 p n pl b b c0 lvl v40 v41 v43 K HP HP); eassumption.
Qed.

Corollary vnullV_zero_contractK : forall lin thr thrc N xs d c hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p pl b c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl b ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (@lib_delta anull_shape 0 b)) ->
  frm_zero fp_csr -> 
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveW_ok lin leafP thr thrc N xs d [] c (p_entryG V_RELRO 0 0 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= Mg)%nat ->
  vnull_K_okK (LS:=anull_shape) API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p pl b c0 lvl v40 v41 v43 K HP. intros.
change (@LIBK anull_shape pl (m_fs md0) K) with (K (LL 0 (m_fs md0) [])).
eapply (vnullV_zero_postK (LS:=anull_shape) API AX PMRA TABS RN lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  L0 A0 regs0 mem0 md0 p pl b b c0 lvl v40 v41 v43 K HP HP); eassumption.
Qed.

Corollary vnullV_pos_contractK_v : forall lin thr thrc xs d c,
  forall L0 A0 regs0 mem0 md0 p n pl c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr -> 0 < n <= 1024 ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveP_ok (run_stopsU lin) leafP thr thrc RES_N xs d [] c (p_entryG V_RELRO 1 1024 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= 17)%nat ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p n (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros lin thr thrc xs d c L0 A0 regs0 mem0 md0 p n pl c0 lvl v40 v41 v43 K HP HRK0. intros.
destruct vnull_side_okK as (N1 & N2 & N3 & N4 & N5 & N6).
eapply (vnullV_pos_contractK lin thr thrc RES_N xs d c 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6 L0 A0 regs0 mem0 md0 p n pl
  (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) c0 lvl v40 v41 v43 K HP HRK0 (resf_bnd 8000 ((2 ^ 28 + 8192)) 6 2 n ltac:(lia) ltac:(lia) ltac:(lia)));
  eassumption.
Qed.

Corollary vnullV_zero_contractK_v : forall lin thr thrc xs d c,
  forall L0 A0 regs0 mem0 md0 p pl c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl
    (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) ->
  RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 ->
  frm_zero fp_csr -> 
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  driveW_ok lin leafP thr thrc RES_N xs d [] c (p_entryG V_RELRO 0 0 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  certLR_ok c = true -> (certB_live 0 c <= 17)%nat ->
  vnull_K_okK (LS:=anull_shape) API 8000 ((2 ^ 28 + 8192)) 2 L0 A0 regs0 mem0 md0 p 0 (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (@LIBK anull_shape pl (m_fs md0) K).
Proof.
intros lin thr thrc xs d c L0 A0 regs0 mem0 md0 p pl c0 lvl v40 v41 v43 K HP HRK0. intros.
destruct vnull_side_okK as (N1 & N2 & N3 & N4 & N5 & N6).
eapply (vnullV_zero_contractK lin thr thrc RES_N xs d c 8000 ((2 ^ 28 + 8192)) 6 2 17 N1 N2 N3 N4 N5 N6 L0 A0 regs0 mem0 md0 p pl
  (Bal7a.bnd 2 8000 ((2 ^ 28 + 8192)) 6) c0 lvl v40 v41 v43 K HP HRK0 (resf_bnd 8000 ((2 ^ 28 + 8192)) 6 2 0 ltac:(lia) ltac:(lia) ltac:(lia)));
  eassumption.
Qed.
End u.

Print Assumptions vnullV_pos_postK.
Print Assumptions vnullV_zero_postK.
Print Assumptions vnullV_pos_contractK.
Print Assumptions vnullV_zero_contractK.
Print Assumptions vnullV_pos_contractK_v.
Print Assumptions vnullV_zero_contractK_v.

End NativeWorldImage.
