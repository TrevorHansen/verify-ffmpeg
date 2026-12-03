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
Require NativeWorld.Exp.DrvJ2Top2.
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
Require NativeWorld.VSkel.VsBridge.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation E0 := (@NativeWorld.Exp.PmPost.E0 native_image_ctx) (only parsing).
Local Notation GoodV := (@NativeWorld.VSkel.VsBridgeA.GoodV native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HP4 := (@NativeWorld.Lib.Reusable.YN0x.HP4 native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation ILB := (@NativeWorld.VSkel.VsBridge.ILB native_image_ctx) (only parsing).
Local Notation Inv2_factsU := (@NativeWorld.Exp.DrvWSound.Inv2_factsU native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation S1 := (@NativeWorld.Exp.ReaW0e.S1 native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation entry_invJ_gen := (@NativeWorld.Exp.DrvJ2EntOk.entry_invJ_gen native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation lin := (@NativeWorld.Lib.Reusable.YN0n.lin native_image_ctx) (only parsing).
Local Notation piece_of_driveJ := (@NativeWorld.VSkel.VsBridge.piece_of_driveJ native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Written by Trevor Hansen, 2026-11, for the boundaries-first form of ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.
   VsLarge: VNULL's >1024 half as a cut-point graph, with the cuts of the existing proof (DrvJ2Top2.vnull_big_postKJ):
     LE           the harness entry (the contract's entry state; adequacy: DrvJ2EntOk.entry_invJ_gen, rel_entryL)
     LH2n/LH2z/LH1  the three packet-loop heads (HdJ15's invariants P2n / P2z / P1, symbolic boundaries)
     (return)     merged into the drivers' leaf check (leafJ: leafP_K, or a refuted branch)
   Measure LE 3 > LH2n 2 > LH2z 1 > LH1 0 (each head piece is a CULoop, whose own rank induction is inside the
   driver's soundness).  Pieces: LE -> {LH2n, LH2z, LH1} (pre-open tree), LH2n -> {LH2z, LH1}, LH2z -> {LH1}, LH1 -> {},
   each discharged by VsBridge.piece_of_driveJ from its own verdict; composed by SkCut.cut_sound. *)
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
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Ent DrvJ2EntOk DrvJ2LDefs DrvJ2Top2.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge.

(* split facts for a join, by one unfolding (no computation of the parts) *)
Lemma certLR_join : forall J k g s r, certLR_ok (CUJoin J k g s r) = true ->
  (KLR <= k)%nat /\ certLR_ok s = true /\ certLR_ok r = true.
Proof.
intros J k g s r H. change (Nat.leb KLR k && certLR_ok s && certLR_ok r = true) in H.
apply andb_prop in H as [H H3]. apply andb_prop in H as [H1 H2]. apply Nat.leb_le in H1. auto.
Qed.
Lemma live_join : forall n J k g s r M, (certB_live n (CUJoin J k g s r) <= M)%nat ->
  (certB_live n s <= M)%nat /\ (certB_live (length g) r <= M)%nat.
Proof. intros n J k g s r M H. change (Nat.max (certB_live n s) (certB_live (length g) r) <= M)%nat in H. lia. Qed.
Lemma live_loop : forall n m mb b M, (certB_live n (CULoop m mb b) <= M)%nat -> (certB_live n b <= M)%nat.
Proof. intros n m mb b M H. exact H. Qed.

Inductive LB := LE | LH2n | LH2z | LH1.
Definition lmu (b : LB) (w : Wd) : nat := match b with LE => 3 | LH2n => 2 | LH2z => 1 | LH1 => 0 end.

Section t. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.

Theorem vnull_big_skel : forall lin thr thrc N xs d hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p n pl b' ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (lib_delta n b)) ->
  frm_zero fp_csr -> 1025 <= n <= CSMAX ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envJ regs0 fp_regs v40 v41 v43 pl p) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  forall (P1 P2z P2n : sstate) (K1 K2z K2n : nat) (G1 G2z G2n : list (nat * sv)) (cpre c1 c2z c2n : certU),
  (* the four verdicts, as the existing kernel-checked Lemmas state them *)
  driveJ_ok (run_stopsU lin) leafJ thr thrc N xs d (map tj [(P2n, K2n, G2n); (P2z, K2z, G2z); (P1, K1, G1)]) cpre
    (p_entryJ V_RELRO 1025 CSMAX c0 lvl) NativeWorld.Exp.DrvGen.K0 [] = true ->
  driveJ_ok (run_stopsU lin) leafJ thr thrc N xs d (map tj []) c1 P1 K1 G1 = true ->
  driveJ_ok (run_stopsU lin) leafJ thr thrc N xs d (map tj [(P1, K1, G1)]) c2z P2z K2z G2z = true ->
  driveJ_ok (run_stopsU lin) leafJ thr thrc N xs d (map tj [(P2z, K2z, G2z); (P1, K1, G1)]) c2n P2n K2n G2n = true ->
  (* their side conditions *)
  sideB Mg cpre [] -> sideB Mg c1 G1 -> sideB Mg c2z G2z -> sideB Mg c2n G2n ->
  (KLR <= K1)%nat -> (KLR <= K2z)%nat -> (KLR <= K2n)%nat ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p n b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p n pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf Hn HR R40 R41 B40 B41 Hc Hl HW4 P1 P2z P2n K1 K2z K2n G1 G2z G2n cpre c1 c2z c2n
  Vpre V1 V2z V2n Spre S1 S2z S2n Hk1 Hk2z Hk2n HK.
destruct (entry_invJ_gen API TABS L0 A0 regs0 mem0 md0 p n pl b' c0 lvl v40 v41 v43 1025 CSMAX HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & HPay & HCF & Hsp0 & Hsv).
set (E0 := l_envJ regs0 fp_regs v40 v41 v43 pl p).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p n pl b 1025 CSMAX c0 lvl E0 HP Hsp0) as HRel.
set (T := K (LL 0 (m_fs md0) [])).
set (IL := ILB API E0 mem0 md0 L0 A0 [] LIB_STACK).
set (RKs := RKsB hmax Lm Ub).
(* the leaf check: the contract's return (leafP_K) or a refuted branch, as in vnull_big_postKJ *)
assert (LEAFK : forall k gs ss E ms md L A, leafJ k gs ss = true -> IL E ss ms md L A (gbx E gs) k ->
  RKs A gs -> realizes zsegs (mkCfg ms md) T).
{ intros k gs ss E ms md L A H HI' HR'. destruct (orb_prop _ _ H) as [H1 | H2].
  - exact (leafP_K API hmax Lm Ub L0 A0 regs0 mem0 md0 p n pl b E0 K HP Hsp0 Hsv HW4 RESF HK k gs ss E ms md L A H1 HI' HR').
  - exfalso. exact (ne_refuted_sound E _ (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 (proj1 HI'))) H2). }
(* the boundaries *)
set (w0 := (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0, (L0, A0)) : Wd).
set (at_ := fun (bb : LB) (w : Wd) => match bb with
  | LE => w = w0
  | LH2n => sym_at IL RKs (ed E0) P2n K2n G2n w
  | LH2z => sym_at IL RKs (ed E0) P2z K2z G2z w
  | LH1 => sym_at IL RKs (ed E0) P1 K1 G1 w end).
set (ends := fun (bb bb' : LB) => match bb with
  | LE => bb' = LH2n \/ bb' = LH2z \/ bb' = LH1
  | LH2n => bb' = LH2z \/ bb' = LH1
  | LH2z => bb' = LH1
  | LH1 => False end).
set (PJ := piece_of_driveJ API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  E0 mem0 md0 L0 A0 [] LIB_STACK T leafJ HCF LEAFK LB at_ nat lt lmu).
assert (HP4 : forall bb, Piece Wd (GoodV T) LB at_ nat lt lmu bb (ends bb)).
{ intros [| | |].
  - (* the pre-open tree: entry to the three heads *)
    apply (PJ LE (ends LE) (ed E0) cpre _ _ _ _ Vpre Spre).
    + intros w Hw. cbn [at_] in Hw. subst w. exists E0, (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)), md0.
      split; [reflexivity|]. split; [reflexivity|]. split.
      * split; [split; [split; [exact HI | exact Hid] | exact HPay]|].
        split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|]. cbn [gbx map length]. change (snd (snd w0)) with A0. lia.
      * split; [change (snd (snd w0)) with A0; exact HRK0 | unfold KLR, NativeWorld.Exp.DrvGen.K0; lia].
    + intros w _. repeat constructor; try assumption; intros w' Hw'.
      * exists LH2n. split; [left; reflexivity|]. split; [exact Hw'|]. cbn. lia.
      * exists LH2z. split; [right; left; reflexivity|]. split; [exact Hw'|]. cbn. lia.
      * exists LH1. split; [right; right; reflexivity|]. split; [exact Hw'|]. cbn. lia.
  - (* head 2n's body *)
    apply (PJ LH2n (ends LH2n) (ed E0) c2n _ _ _ _ V2n S2n).
    + intros w Hw. exact Hw.
    + intros w _. repeat constructor; try assumption; intros w' Hw'.
      * exists LH2z. split; [left; reflexivity|]. split; [exact Hw'|]. cbn. lia.
      * exists LH1. split; [right; reflexivity|]. split; [exact Hw'|]. cbn. lia.
  - apply (PJ LH2z (ends LH2z) (ed E0) c2z _ _ _ _ V2z S2z).
    + intros w Hw. exact Hw.
    + intros w _. repeat constructor; try assumption; intros w' Hw'.
      exists LH1. split; [reflexivity|]. split; [exact Hw'|]. cbn. lia.
  - apply (PJ LH1 (ends LH1) (ed E0) c1 _ _ _ _ V1 S1).
    + intros w Hw. exact Hw.
    + intros w _. constructor. }
exact (cut_sound Wd (GoodV T) LB at_ nat lt lt_wf lmu ends HP4 LE w0 eq_refl).
Qed.
End t.
Print Assumptions vnull_big_skel.

End NativeWorldImage.
