From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWG.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.Exp.VLU.
Require NativeWorld.Exp.VLU1.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnMalloc.
Require NativeWorld.FnPc.FnMallocz.
Require NativeWorld.FnPc.FnMlSite.
Require NativeWorld.FnPc.FnMzSite.
Require NativeWorld.FnPc.FnRules.
Require NativeWorld.FnPc.FnRulesA.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteA.
Require NativeWorld.FnPc.FnSiteF.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnTable5.
Require NativeWorld.FnPc.FnVRules.
Require NativeWorld.FnPc.FnVRules6.
Require NativeWorld.FnPc.FnVRules7.
Require NativeWorld.FnPc.VnCutDefs5.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation VRULES7 := (@NativeWorld.FnPc.FnVRules7.VRULES7 native_image_ctx) (only parsing).
Local Notation all_ok := (@NativeWorld.FnPc.FnTable5.all_ok native_image_ctx) (only parsing).
Local Notation build := (@NativeWorld.FnPc.VnCutDefs5.build native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld.Lib.Reusable Require Import YL0g.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import DrvLDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep.
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs BigV.
From NativeWorld.Exp Require Import DrvUDefs.
From NativeWorld.Exp Require Import VLDefs DrvWDefs DrvWG.
From NativeWorld.Exp Require VLU.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import VLInv DrvPEnt VnEnt DrvPDefs VLU1 DrvWG.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvLRDefs.
From NativeWorld.VSkel Require Import VsBridgeA.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep FnSite FnForm FnForm2 FnSiteG FnSiteF FnRules FnVRules FnSiteA FnRulesA FnMallocz FnMzSite FnVRules6 FnMalloc FnMlSite FnVRules7 FnTable5 VnCutDefs5.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance LinuxProcessSemantics.Common.PropExec.fx0.
Set Printing Width 200.
(* VnCutF7 (2026-11-13, site-alloc job): VnCutF6 over FnVRules7.VRULES7 (rule 4: av_malloc, class A).
   VnCutF6 (2026-11-13, site-alloc job): VnCutF5 over FnVRules6.VRULES6 (FnTable5): rules 0-2 as in VnCutF5 (lifted to
   srule2), rule 3: av_mallocz through the class-A rule FnSiteA.gsiteA.
   VnCutF5 (2026-11-13, site-rules job): VNULL, n = 0, the first call: the generated call table over the rule list
   FnVRules.VRULES (rule 0: av_log_set_level, generic heap-neutral rule; rule 1: av_freep on a NULL slot, generic
   heap-neutral rule; rule 2: av_freep on a live block, generic class-F rule).  One computation, checked by the
   kernel (as VnCutF2). *)
Time Definition GEN := Eval vm_compute in build VRULES7 true 64 128 NU 200 0 v_first0 NativeWorld.Exp.PLDefs.K0 [].
Definition CE : certU := Eval vm_compute in fst (fst GEN).
Definition NEXT0 : list nat := Eval vm_compute in snd (fst GEN).
Definition SITES : list site := Eval vm_compute in snd GEN.
Eval vm_compute in (length SITES, NEXT0, ushape CE).
Eval vm_compute in map (fun r => length (List.filter (fun s : site => Nat.eqb (fst (fst (fst (fst (fst (fst s)))))) r) SITES)) [0%nat; 1%nat; 2%nat; 3%nat; 4%nat].
Time Lemma table_ok : forall fx : FPState,
  (@NativeWorld.FnPc.FnTable5.all_ok native_image_ctx) VRULES7 fx true 64 128 NU XS0 8 17 v_first0 CE NEXT0 SITES = true.
Proof. intros fx. vm_cast_no_check (eq_refl true). Time Qed.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
