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
Require NativeWorld.Exp.ReaW0b.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnC3Defs.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnForm3.
Require NativeWorld.FnPc.FnFreepF.
Require NativeWorld.FnPc.FnFreepG.
Require NativeWorld.FnPc.FnLogLevel.
Require NativeWorld.FnPc.FnMalloc.
Require NativeWorld.FnPc.FnMallocz.
Require NativeWorld.FnPc.FnOwn.
Require NativeWorld.FnPc.FnSiteF.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation C_av_freepL := (@NativeWorld.FnPc.FnC3Defs.C_av_freepL native_image_ctx) (only parsing).
Local Notation C_av_freepN := (@NativeWorld.FnPc.FnC3Defs.C_av_freepN native_image_ctx) (only parsing).
Local Notation C_av_malloc := (@NativeWorld.FnPc.FnC3Defs.C_av_malloc native_image_ctx) (only parsing).
Local Notation C_av_mallocz := (@NativeWorld.FnPc.FnC3Defs.C_av_mallocz native_image_ctx) (only parsing).
Local Notation C_log_set_level := (@NativeWorld.FnPc.FnC3Defs.C_log_set_level native_image_ctx) (only parsing).
Local Notation S_av_malloc := (@NativeWorld.FnPc.FnMalloc.S_av_malloc native_image_ctx) (only parsing).
Local Notation S_av_mallocz := (@NativeWorld.FnPc.FnMallocz.S_av_mallocz native_image_ctx) (only parsing).
Local Notation alloc_own := (@NativeWorld.FnPc.FnOwn.alloc_own native_image_ctx) (only parsing).
Local Notation av_freepL_ok := (@NativeWorld.FnPc.FnFreepF.av_freepL_ok native_image_ctx) (only parsing).
Local Notation av_freepN_ok := (@NativeWorld.FnPc.FnFreepG.av_freepN_ok native_image_ctx) (only parsing).
Local Notation av_log_set_level_ok := (@NativeWorld.FnPc.FnLogLevel.av_log_set_level_ok native_image_ctx) (only parsing).
Local Notation av_malloc_ok := (@NativeWorld.FnPc.FnMalloc.av_malloc_ok native_image_ctx) (only parsing).
Local Notation av_mallocz_ok := (@NativeWorld.FnPc.FnMallocz.av_mallocz_ok native_image_ctx) (only parsing).
Local Notation free_own := (@NativeWorld.FnPc.FnOwn.free_own native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
Local Notation hsame_others := (@NativeWorld.FnPc.FnOwn.hsame_others native_image_ctx) (only parsing).
Local Notation ret3 := (@NativeWorld.FnPc.FnForm3.ret3 native_image_ctx) (only parsing).
Local Notation s3_holds := (@NativeWorld.FnPc.FnForm3.s3_holds native_image_ctx) (only parsing).
Local Notation s3_of_base := (@NativeWorld.FnPc.FnForm3.s3_of_base native_image_ctx) (only parsing).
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
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require ReaW0b.
From NativeWorld.Exp Require Import AlBig4 PmGlue AlPre PmPre.
From NativeWorld.FnPc Require Import FnAvFreep FnForm FnAvFreep2 FnForm2 FnChl FnSiteG FnSiteF FnFreepG FnFreepF FnLogLevel FnMallocz FnMalloc.
From NativeWorld.FnPc Require Import FnOwn FnForm3 FnC3Defs.
(* FnC3 (2026-11-13, form-v3 job): the five contracts in use, re-stated in the extended form (FnForm3) and re-proved.
     contract              ownership list at entry  effect              write footprint   stack N
     av_log_set_level      []                       unchanged           rng lvl 4         0
     av_freep, NULL slot   []                       unchanged           rng p 8           ALLOC_STACK = 8192
     av_freep, live block  [(pq, n)]                freed               rng p 8           ALLOC_STACK = 8192
     av_mallocz            []                       one fresh (q, n)    none              MZ_STK = 8288
     av_malloc             []                       one fresh (q, n)    none              ML_STK = 8288
   Every return outcome also carries others_same (every other live block: same address, size, contents outside the
   footprint) and vm_only.  The proofs: the FnForm2 code proofs (FnLogLevel / FnFreepG / FnFreepF / FnMallocz /
   FnMalloc: the checker's walk of each function in the pinned binary) through FnForm3.s3_of_base, with the new
   clauses derived from the frames those contracts already state (hsame; hframe + heap_steps) by FnOwn's lemmas.
   own_pre_*: the ownership precondition follows from the base precondition, so base_of_s3 gives back the FnForm2
   contract that the call rules and their (unchanged) site adapters consume. *)


Section p. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.

Lemma vm_same : forall h h', h_md h' = h_md h -> vm_only (h_md h) (h_md h').
Proof. intros h h' E. rewrite E. apply vm_only_refl. Qed.
Lemma vm_frame : forall fp X h h', hframe fp X h h' -> vm_only (h_md h) (h_md h').
Proof. intros fp X h h' (_ & _ & _ & _ & (vm' & E) & _). rewrite E. apply vm_only_vmmaps. Qed.
Lemma ret3_same : forall {Args} (C : scontract3 Args) h a h',
  c3_own C h a = [] -> c3_eff C a = OSame -> hsame (c3_wfp C h a) h h' -> ret3 C h a h'.
Proof.
intros Args C h a h' Ho He Hs. unfold NativeWorld.FnPc.FnForm3.ret3. rewrite Ho, He. split; [intros p n []|].
split; [exact (hsame_others _ h h' Hs) | apply vm_same; exact (proj1 (proj2 (proj2 Hs)))].
Qed.

Theorem log_set_level_holds3 : s3_holds API (C_log_set_level AV_LOG_LEVEL) AV_LOG_SET_LEVEL.
Proof.
apply s3_of_base; [vm_compute; split; discriminate | exact (av_log_set_level_ok API AX)|].
intros h a h' r _ (Hs & _). exact (ret3_same (C_log_set_level AV_LOG_LEVEL) h a h' eq_refl eq_refl Hs).
Qed.
Theorem freepN_holds3 : s3_holds API C_av_freepN AV_FREEP.
Proof.
apply s3_of_base; [vm_compute; split; discriminate | exact (av_freepN_ok API AX)|].
intros h a h' r _ ((_ & Hs) & _). exact (ret3_same C_av_freepN h a h' eq_refl eq_refl Hs).
Qed.
Theorem freepL_holds3 : s3_holds API C_av_freepL AV_FREEP.
Proof.
apply s3_of_base; [vm_compute; split; discriminate | exact (av_freepL_ok API AX)|].
intros h [[[p q] pq] n] h' r _ ((_ & Hf & Hst) & _). cbn [c3_own c3_eff c3_wfp NativeWorld.FnPc.FnC3Defs.C_av_freepL]. unfold NativeWorld.FnPc.FnForm3.ret3. cbn [c3_own c3_eff c3_wfp NativeWorld.FnPc.FnC3Defs.C_av_freepL].
destruct (free_own _ _ h h' pq n Hf Hst) as (_ & Hp & Ho).
split; [exact Hp|]. split; [exact Ho | exact (vm_frame _ _ h h' Hf)].
Qed.
Lemma ret3_alloc : forall (S : scontract Z) h n h',
  (exists q, hframe (fun _ => False) (fun _ => False) h h' /\ heap_steps [HAlloc q n] (h_A h) (h_A h')) ->
  ret3 (SC3 S (fun _ _ => []) alloc1 (fun _ _ _ => False)) h n h'.
Proof.
intros S h n h' (q & Hf & Hst). unfold NativeWorld.FnPc.FnForm3.ret3. cbn [c3_own c3_eff c3_wfp].
destruct (alloc_own _ _ h h' q n Hf Hst) as (Hp & Ho).
split; [exact Hp|]. split; [exact Ho | exact (vm_frame _ _ h h' Hf)].
Qed.
Theorem mallocz_holds3 : s3_holds API C_av_mallocz AV_MALLOCZ.
Proof.
apply s3_of_base; [vm_compute; split; discriminate | exact (av_mallocz_ok API AX PMRA)|].
intros h n h' r _ (q & Hf & Hst & _). exact (ret3_alloc S_av_mallocz h n h' (ex_intro _ q (conj Hf Hst))).
Qed.
Theorem malloc_holds3 : s3_holds API C_av_malloc AV_MALLOC.
Proof.
apply s3_of_base; [vm_compute; split; discriminate | exact (av_malloc_ok API AX PMRA)|].
intros h n h' r _ (q & Hf & Hst & _). exact (ret3_alloc S_av_malloc h n h' (ex_intro _ q (conj Hf Hst))).
Qed.
End p.

(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
