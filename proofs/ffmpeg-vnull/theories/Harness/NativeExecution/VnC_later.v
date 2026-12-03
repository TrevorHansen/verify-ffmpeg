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
Require NativeWorld.Exp.DrvPG.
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
Require NativeWorld.Exp.VnBody.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnI1.
Require NativeWorld.Exp.VnInv.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation driveP_ok := (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) (only parsing).
Local Notation genP := (@NativeWorld.Exp.DrvPG.genP native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvPC_later.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's
   namespace (zsegs and ztbl are VNULL's image), with the entry VnEnt.v_later (relro restricted to the contract's HX_hr, VnEnt.V_RELRO), and the verdict
   stated as a lemma over DrvUDefs.run_stopsU true (DrvPSound's run) and checked by the kernel. *)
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
From NativeWorld.Exp Require Import VLInv DrvPEnt VnEnt VnI1 DrvPDefs DrvPG VnInv VLU1.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import VnBody.
From NativeWorld.Exp Require Import DrvLRDefs.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Time Definition PREP_later : certU := Eval vm_compute in genP 64 128 NU XSP 300 [TJP] v_later NativeWorld.Exp.PLDefs.K0 [].
Definition FULLP_later : certU := CUJoin PINV2W PKI PGSI PREP_later (CULoop PM_E1 1024 BODYP).
Time Eval vm_compute in (ushape PREP_later, certV_allocs DVP [] FULLP_later).
Lemma vnull_later_lr : certLR_ok FULLP_later = true.
Proof. vm_compute. reflexivity. Qed.
Time Lemma vnull_later_ok : forall fx : FPState, (@NativeWorld.Exp.DrvPDefs.driveP_ok native_image_ctx) fx (run_stopsU true) leafP 64 128 NU XSP DVP [] FULLP_later v_later NativeWorld.Exp.PLDefs.K0 [] = true.
Proof. intros fx. vm_cast_no_check (eq_refl true). Time Qed.
Print Assumptions vnull_later_ok.

End NativeWorldImage.
