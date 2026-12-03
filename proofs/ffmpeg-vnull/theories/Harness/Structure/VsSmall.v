From Exp Require Import SmallMapBudget.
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
Require NativeWorld.Exp.DrvFSite1.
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
Require NativeWorld.Exp.VnKTop.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Require NativeWorld.VSkel.VsBridge.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation E0 := (@NativeWorld.Exp.PmPost.E0 native_image_ctx) (only parsing).
Local Notation GoodV := (@NativeWorld.VSkel.VsBridgeA.GoodV native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HP1 := (@NativeWorld.Lib.Reusable.YN0x.HP1 native_image_ctx) (only parsing).
Local Notation HP2 := (@NativeWorld.Lib.Reusable.YN0x.HP2 native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation ILB := (@NativeWorld.VSkel.VsBridge.ILB native_image_ctx) (only parsing).
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation driveP_ok := (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) (only parsing).
Local Notation driveW_ok := (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) (only parsing).
Local Notation entry_invPV_gen := (@NativeWorld.Exp.VnEntOk.entry_invPV_gen native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation leafP_KW := (@NativeWorld.Exp.DrvKLeaf.leafP_KW native_image_ctx) (only parsing).
Local Notation lin := (@NativeWorld.Lib.Reusable.YN0n.lin native_image_ctx) (only parsing).
Local Notation piece_of_driveK := (@NativeWorld.VSkel.VsBridge.piece_of_driveK native_image_ctx) (only parsing).
Local Notation piece_of_driveKW := (@NativeWorld.VSkel.VsBridge.piece_of_driveKW native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Written by Trevor Hansen, 2026-11, for the boundaries-first form of ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.
   VsSmall: VNULL's <=1024 half as cut-point graphs, with the cuts of the existing proof (VnKTop):
   - 0 < n <= 1024: SE (the harness entry; adequacy VnEntOk.entry_invPV_gen, rel_entryL) and SH (the packet-loop head,
     invariant PINV2W); pieces SE -> {SH} (pre-loop tree, driveP) and SH -> {} (the loop body, a CULoop); measure
     SE 1 > SH 0;
   - n = 0: one boundary ZE (the entry) and one piece ZE -> {} (driveW; the loop is never entered).
   The return is merged into the leaf check leafP (leafP_K / leafP_KW). *)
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
From NativeWorld.Exp Require Import VnEnt VnEntOk VnKTop.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge.

Inductive SB := SE | SH.
Definition smu (b : SB) (w : Wd) : nat := match b with SE => 1 | SH => 0 end.

Section t. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.

Theorem vnull_pos_skel : forall lin thr thrc N xs d hmax Lm sb Ub Mg,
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
  forall (PJ : sstate) (PK : nat) (PG : list (nat * sv)) (cpre cloop : certU),
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d (map tj [(PJ, PK, PG)]) cpre (p_entryG V_RELRO 1 1024 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  driveP_ok (run_stopsU lin) leafP thr thrc N xs d (map tj []) cloop PJ PK PG = true ->
  sideB Mg cpre [] -> sideB Mg cloop PG -> (KLR <= PK)%nat ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p n b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf Hn HR R40 R41 B40 B41 Hc Hl HW4 PJ PK PG cpre cloop Vpre Vloop Spre Sloop HkP HK.
destruct (entry_invPV_gen API TABS L0 A0 regs0 mem0 md0 p n pl b' c0 lvl v40 v41 v43 1 1024 HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & HPay & Hsp0 & Hsv).
set (E0 := l_envP regs0 fp_regs v40 v41 v43 pl).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p n pl b 1 1024 c0 lvl E0 HP Hsp0) as HRel.
set (T := K (LL 0 (m_fs md0) [])).
set (IL := ILB API E0 mem0 md0 L0 A0 [] LIB_STACK).
set (RKs := RKsB hmax Lm Ub).
pose proof (leafP_K API hmax Lm Ub L0 A0 regs0 mem0 md0 p n pl b E0 K HP Hsp0 Hsv HW4 RESF HK) as LEAFK.
set (w0 := (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0, (L0, A0)) : Wd).
set (at_ := fun (bb : SB) (w : Wd) => match bb with SE => w = w0 | SH => sym_at IL RKs (ed E0) PJ PK PG w end).
set (ends := fun (bb bb' : SB) => match bb with SE => bb' = SH | SH => False end).
set (PK' := piece_of_driveK API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  E0 mem0 md0 L0 A0 [] LIB_STACK T leafP LEAFK SB at_ nat lt smu).
assert (HP2 : forall bb, Piece Wd (GoodV T) SB at_ nat lt smu bb (ends bb)).
{ intros [|].
  - apply (PK' SE (ends SE) (ed E0) cpre _ _ _ _ Vpre Spre).
    + intros w Hw. cbn [at_] in Hw. subst w. exists E0, (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)), md0.
      split; [reflexivity|]. split; [reflexivity|]. split.
      * split; [split; [split; [exact HI | exact Hid] | exact (HPay ltac:(lia))]|].
        split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|].
        cbn [gbx map length]. change (snd (snd w0)) with A0. lia.
      * split; [change (snd (snd w0)) with A0; exact HRK0 | unfold KLR, NativeWorld.Exp.DrvGen.K0; lia].
    + intros w _. repeat constructor; try assumption; intros w' Hw'.
      exists SH. split; [reflexivity|]. split; [exact Hw'|]. cbn. lia.
  - apply (PK' SH (ends SH) (ed E0) cloop _ _ _ _ Vloop Sloop).
    + intros w Hw. exact Hw.
    + intros w _. constructor. }
exact (cut_sound Wd (GoodV T) SB at_ nat lt lt_wf smu ends HP2 SE w0 eq_refl).
Qed.

Inductive ZB := ZE.
Theorem vnull_zero_skel : forall lin thr thrc N xs d c hmax Lm sb Ub Mg,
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
  driveW_ok lin leafP thr thrc N xs d (map tj []) c (p_entryG V_RELRO 0 0 c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  sideB Mg c [] ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d c hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf HR R40 R41 B40 B41 Hc Hl HW4 Vc Sc HK.
destruct (entry_invPV_gen API TABS L0 A0 regs0 mem0 md0 p 0 pl b' c0 lvl v40 v41 v43 0 0 HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & _ & Hsp0 & Hsv).
set (E0 := l_envP regs0 fp_regs v40 v41 v43 pl).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p 0 pl b 0 0 c0 lvl E0 HP Hsp0) as HRel.
set (T := K (LL 0 (m_fs md0) [])).
pose proof (leafP_KW API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 pl b E0 K HP Hsp0 Hsv HW4 RESF HK) as LEAFKW.
set (w0 := (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0, (L0, A0)) : Wd).
set (at_ := fun (bb : ZB) (w : Wd) => w = w0).
set (ends := fun (bb bb' : ZB) => False).
assert (HP1 : forall bb, Piece Wd (GoodV T) ZB at_ nat lt (fun _ _ => 0%nat) bb (ends bb)).
{ intros []. apply (piece_of_driveKW API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
    E0 mem0 md0 L0 A0 [] LIB_STACK T leafP LEAFKW ZB at_ nat lt (fun _ _ => 0%nat) ZE (ends ZE) (ed E0) c [] _ _ _ Vc Sc).
  - intros w Hw. change (w = w0) in Hw. subst w. exists E0, (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)), md0.
    split; [reflexivity|]. split; [reflexivity|]. split.
    + split; [split; [exact HI | exact Hid]|].
      split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|].
      cbn [gbx map length]. change (snd (snd w0)) with A0. lia.
    + split; [change (snd (snd w0)) with A0; exact HRK0 | unfold KLR, NativeWorld.Exp.DrvGen.K0; lia].
  - intros w _. constructor. }
exact (cut_sound Wd (GoodV T) ZB at_ nat lt lt_wf (fun _ _ => 0%nat) ends HP1 ZE w0 eq_refl).
Qed.
End t.
Print Assumptions vnull_pos_skel.
Print Assumptions vnull_zero_skel.

End NativeWorldImage.
