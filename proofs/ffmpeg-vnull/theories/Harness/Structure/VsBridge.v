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
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation GoodV := (@NativeWorld.VSkel.VsBridgeA.GoodV native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation driveJ_sound := (@NativeWorld.Exp.DrvJ2Sound.driveJ_sound native_image_ctx) (only parsing).
Local Notation driveKW_sound := (@NativeWorld.Exp.DrvKSoundW.driveKW_sound native_image_ctx) (only parsing).
Local Notation driveK_sound := (@NativeWorld.Exp.DrvKSound.driveK_sound native_image_ctx) (only parsing).
Local Notation driveP_ok := (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) (only parsing).
Local Notation driveW_ok := (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) (only parsing).
Local Notation piece_of_sound := (@NativeWorld.VSkel.VsBridgeA.piece_of_sound native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation tsemK := (@NativeWorld.Exp.DrvKSound.tsemK native_image_ctx) (only parsing).
Local Notation tsemKW := (@NativeWorld.Exp.DrvKSoundW.tsemKW native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Written by Trevor Hansen, 2026-11, for the boundaries-first form of ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.
   VsBridge: the three instances of VsBridgeA.piece_of_sound, one per existing driver soundness theorem, inside a
   section with exactly that theorem's section hypotheses.  Nothing about the drivers is re-proved. *)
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
From NativeWorld.VSkel Require Import VsBridgeA.

Section B. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.
Variable lin : bool.
Variables (thr thrc N : Z) (xs : list Z) (d : nat).
Variables (hmax Lm sb : Z) (Ub Mg : nat).
Hypothesis HLm : 2 ^ 20 <= Lm.
Hypothesis HLN : page_round (N + IB + UNIT) <= Lm.
Hypothesis Hsb : 0 <= sb.
Hypothesis Hsbh : hmax < 101 * (2 ^ (sb + 1) - 2 - sb).
Hypothesis Hhmax : Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax.
Hypothesis ROOMK : room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
Variable T : TSet.
Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Definition RKsB (A : astate) (gs : list (nat * sv)) : Prop := RK hmax Lm Ub A (length gs).
Definition ILB := InvL API E0 mem0 md0 L0 A0 gb0 STK.
Definition ILWB := NativeWorld.Exp.DrvLRSoundW.InvLW API E0 mem0 md0 L0 A0 gb0 STK.
Definition sideB (c : certU) (gs : list (nat * sv)) : Prop := certLR_ok c = true /\ (certB_live (length gs) c <= Mg)%nat.

(* ---------- payloads over 1024 bytes: driveJ ---------- *)
Section J.
Hypothesis CFG0 : cfg_ed (ed E0).
Hypothesis LEAFK : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> ILB E ss ms md L A (gbx E gs) k ->
  RKsB A gs -> realizes zsegs (mkCfg ms md) T.
Theorem piece_of_driveJ : forall (Bnd : Type) (at_ : Bnd -> Wd -> Prop) (M : Type) (R : M -> M -> Prop)
  (mu : Bnd -> Wd -> M) (b : Bnd) (es : Bnd -> Prop) (D : nat -> list byte) c l J kJ gsJ,
  driveJ_ok (run_stopsU lin) leaf_chk thr thrc N xs d (map tj l) c J kJ gsJ = true -> sideB c gsJ ->
  (forall w, at_ b w -> sym_at ILB RKsB D J kJ gsJ w) ->
  (forall w, at_ b w -> Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
      forall w', sym_at ILB RKsB D J' k' g' w' -> exists b', es b' /\ at_ b' w' /\ R (mu b' w') (mu b w)) l) ->
  Piece Wd (GoodV T) Bnd at_ M R mu b es.
Proof.
apply (piece_of_sound ILB RKsB T (driveJ_ok (run_stopsU lin) leaf_chk thr thrc N xs d) sideB
  (NativeWorld.Exp.DrvJ2Sound.tsemK API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T)).
- intros Ef. exact I.
- intros J kJ gsJ ts Ef H1 H2. exact (conj H1 H2).
- intros c ts Ef ss0 k gs E ms md L A Hok [Hlr Hlv] HI Hfa Hfz HR Ht.
  exact (NativeWorld.Exp.DrvJ2Sound.driveJ_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhmax ROOMK
    E0 mem0 md0 L0 A0 gb0 STK T leaf_chk CFG0 LEAFK c ts Ef ss0 k gs E ms md L A Hok Hlr HI Hfa Hfz Hlv HR Ht).
Qed.
End J.

(* ---------- payloads of 1..1024 bytes: driveK on driveP_ok ---------- *)
Section K.
Hypothesis LEAFK : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> ILB E ss ms md L A (gbx E gs) k ->
  RKsB A gs -> realizes zsegs (mkCfg ms md) T.
Theorem piece_of_driveK : forall (Bnd : Type) (at_ : Bnd -> Wd -> Prop) (M : Type) (R : M -> M -> Prop)
  (mu : Bnd -> Wd -> M) (b : Bnd) (es : Bnd -> Prop) (D : nat -> list byte) c l J kJ gsJ,
  driveP_ok (run_stopsU lin) leaf_chk thr thrc N xs d (map tj l) c J kJ gsJ = true -> sideB c gsJ ->
  (forall w, at_ b w -> sym_at ILB RKsB D J kJ gsJ w) ->
  (forall w, at_ b w -> Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
      forall w', sym_at ILB RKsB D J' k' g' w' -> exists b', es b' /\ at_ b' w' /\ R (mu b' w') (mu b w)) l) ->
  Piece Wd (GoodV T) Bnd at_ M R mu b es.
Proof.
apply (piece_of_sound ILB RKsB T (driveP_ok (run_stopsU lin) leaf_chk thr thrc N xs d) sideB
  (NativeWorld.Exp.DrvKSound.tsemK API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T)).
- intros Ef. exact I.
- intros J kJ gsJ ts Ef H1 H2. exact (conj H1 H2).
- intros c ts Ef ss0 k gs E ms md L A Hok [Hlr Hlv] HI Hfa Hfz HR Ht.
  exact (NativeWorld.Exp.DrvKSound.driveK_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhmax ROOMK
    E0 mem0 md0 L0 A0 gb0 STK T leaf_chk LEAFK c ts Ef ss0 k gs E ms md L A Hok Hlr HI Hfa Hfz Hlv HR Ht).
Qed.
End K.

(* ---------- payload of 0 bytes: driveKW on driveW_ok ---------- *)
Section KW.
Hypothesis LEAFKW : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> ILWB E ss ms md L A (gbx E gs) k ->
  RKsB A gs -> realizes zsegs (mkCfg ms md) T.
Theorem piece_of_driveKW : forall (Bnd : Type) (at_ : Bnd -> Wd -> Prop) (M : Type) (R : M -> M -> Prop)
  (mu : Bnd -> Wd -> M) (b : Bnd) (es : Bnd -> Prop) (D : nat -> list byte) c l J kJ gsJ,
  driveW_ok lin leaf_chk thr thrc N xs d (map tj l) c J kJ gsJ = true -> sideB c gsJ ->
  (forall w, at_ b w -> sym_at ILWB RKsB D J kJ gsJ w) ->
  (forall w, at_ b w -> Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
      forall w', sym_at ILWB RKsB D J' k' g' w' -> exists b', es b' /\ at_ b' w' /\ R (mu b' w') (mu b w)) l) ->
  Piece Wd (GoodV T) Bnd at_ M R mu b es.
Proof.
apply (piece_of_sound ILWB RKsB T (driveW_ok lin leaf_chk thr thrc N xs d) sideB
  (NativeWorld.Exp.DrvKSoundW.tsemKW API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T)).
- intros Ef. exact I.
- intros J kJ gsJ ts Ef H1 H2. exact (conj H1 H2).
- intros c ts Ef ss0 k gs E ms md L A Hok [Hlr Hlv] HI Hfa Hfz HR Ht.
  exact (NativeWorld.Exp.DrvKSoundW.driveKW_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhmax ROOMK
    E0 mem0 md0 L0 A0 gb0 STK T leaf_chk LEAFKW c ts Ef ss0 k gs E ms md L A Hok Hlr HI Hfa Hfz Hlv HR Ht).
Qed.
End KW.
End B.

Print Assumptions piece_of_driveJ.
Print Assumptions piece_of_driveK.
Print Assumptions piece_of_driveKW.

End NativeWorldImage.
