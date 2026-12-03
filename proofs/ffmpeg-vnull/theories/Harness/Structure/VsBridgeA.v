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
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Written by Trevor Hansen, 2026-11, for the boundaries-first form of ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.
   VsBridge: the certificate bridge.  A checked certificate for a stretch of code is a piece of the skeleton's
   cut-point graph (SkCut.Piece), given the two adequacy facts:
   - in:  every concrete state at the piece's start boundary matches the certificate's entry pattern with the
          driver's invariant (sym_at: InvL / InvLW at the pattern, the allocator invariant RK, data streams D);
   - out: every target the certificate jumps to (a TJU goto/join target) lies in one of the piece's end boundaries,
          with a smaller measure.
   Leaves are the driver's own leaf check (its LEAFK section hypothesis, which the instance discharges with the
   contract's return leaf, leafP_K), so the return boundary is merged into the leaf.
   One abstract theorem (piece_of_sound) over the shape the three driver soundness theorems share, and its three
   instances: piece_of_driveJ (>1024, DrvJ2Sound.driveJ_sound), piece_of_driveK (<=1024, n > 0,
   DrvKSound.driveK_sound on driveP_ok) and piece_of_driveKW (n = 0, DrvKSoundW.driveKW_sound on driveW_ok).
   Halting half only: the soundness theorems conclude realizes, not safe_upto (see the write-up). *)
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

(* the world: a configuration with the allocator's ghost state *)
Definition Wd : Type := (config * (layout * astate))%type.
Definition GoodV (T : TSet) (w : Wd) : Prop := realizes zsegs (fst w) T.

Definition tj (x : sstate * nat * list (nat * sv)) : targetU := let '(J, k, g) := x in TJU J k g.
Lemma tfzU_tj : forall l, tfzU (map tj l) = [].
Proof. induction l as [|[[J k] g] l IH]; [reflexivity|]. cbn [map tj tfzU flat_map tfz1U app]. exact IH. Qed.

Section Abs.
Variable IL : env -> sstate -> machine_state -> Model -> layout -> astate -> list (nat * Z) -> nat -> Prop.
Variable RKs : astate -> list (nat * sv) -> Prop.
Variable T : TSet.
Variable Ok : list targetU -> certU -> sstate -> nat -> list (nat * sv) -> bool.
Variable side : certU -> list (nat * sv) -> Prop.
Variable tsem : list targetU -> env -> Prop.
Hypothesis tsem_nil : forall Ef, tsem [] Ef.
Hypothesis tsem_cons : forall J kJ gsJ ts Ef,
  ((KLR <= kJ)%nat /\ forall E ms md L A, IL E J ms md L A (gbx E gsJ) kJ -> fagree (tfzU ts) Ef E -> RKs A gsJ ->
     realizes zsegs (mkCfg ms md) T) -> tsem ts Ef -> tsem (TJU J kJ gsJ :: ts) Ef.
Hypothesis Sound : forall c ts Ef ss0 k gs E ms md L A,
  Ok ts c ss0 k gs = true -> side c gs -> IL E ss0 ms md L A (gbx E gs) k ->
  fagree (tfzU ts) Ef E -> fz_lt (tfzU ts) k = true -> RKs A gs -> tsem ts Ef -> realizes zsegs (mkCfg ms md) T.

(* a symbolic boundary: the concrete states the driver's invariant relates to the pattern J (with data streams D) *)
Definition sym_at (D : nat -> list byte) (J : sstate) (k : nat) (gs : list (nat * sv)) (w : Wd) : Prop :=
  exists E ms md, fst w = mkCfg ms md /\ ed E = D /\ IL E J ms md (fst (snd w)) (snd (snd w)) (gbx E gs) k /\
  RKs (snd (snd w)) gs /\ (KLR <= k)%nat.

Theorem piece_of_sound : forall (Bnd : Type) (at_ : Bnd -> Wd -> Prop) (M : Type) (R : M -> M -> Prop)
  (mu : Bnd -> Wd -> M) (b : Bnd) (es : Bnd -> Prop) (D : nat -> list byte) c (l : list (sstate * nat * list (nat * sv)))
  J kJ gsJ,
  Ok (map tj l) c J kJ gsJ = true -> side c gsJ ->
  (forall w, at_ b w -> sym_at D J kJ gsJ w) ->
  (forall w, at_ b w -> Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
      forall w', sym_at D J' k' g' w' -> exists b', es b' /\ at_ b' w' /\ R (mu b' w') (mu b w)) l) ->
  Piece Wd (GoodV T) Bnd at_ M R mu b es.
Proof.
intros Bnd at_ M R mu b es D c l J kJ gsJ Hok Hside Hin Hout w Hat Hb.
destruct (Hin w Hat) as (E & ms & md & Hc & HD & HI & HR & _).
unfold GoodV. rewrite Hc.
apply (Sound c (map tj l) E J kJ gsJ E ms md (fst (snd w)) (snd (snd w)) Hok Hside HI).
- rewrite tfzU_tj. exact (fagree_refl _ _).
- rewrite tfzU_tj. reflexivity.
- exact HR.
- pose proof (Hout w Hat) as HF. clear Hok Hin Hout. induction HF as [|[[J' k'] g'] l Hx HF IH]; cbn [map].
  + apply tsem_nil.
  + apply tsem_cons; [|exact IH]. destruct Hx as [Hk Hx]. split; [exact Hk|].
    intros E' ms' md' L' A' HI' Hfa HR'.
    assert (HS : sym_at D J' k' g' (mkCfg ms' md', (L', A'))).
    { exists E', ms', md'. split; [reflexivity|]. split; [rewrite (proj2 Hfa); exact HD|].
      split; [exact HI'|]. split; [exact HR'|exact Hk]. }
    destruct (Hx _ HS) as (b' & Hes & Hat' & Hmu). exact (Hb b' Hes _ Hat' Hmu).
Qed.
End Abs.

End NativeWorldImage.
