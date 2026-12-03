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
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation driveW_ok := (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) (only parsing).
Local Notation genWW := (@NativeWorld.Exp.DrvWG.genWW native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvPC_later0.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's
   namespace, with the entry VnEnt.v_later0 (n = 0; relro restricted to the contract's HX_hr, VnEnt.V_RELRO), and the verdict stated as a lemma over
   DrvWDefs.driveW_ok true (DrvWSound's checker on VNULL's image) and checked by the kernel. *)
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
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition XS0 : list Z := [VL_SCAN; 0x7d4f0; RA_LIB].
Time Definition CZ_later : certU := Eval vm_compute in genWW true 64 128 NU XS0 300 [] v_later0 NativeWorld.Exp.PLDefs.K0 [].
Time Eval vm_compute in (ushape CZ_later, certV_allocs 8 [] CZ_later).
Lemma vnull_later0_lr : certLR_ok CZ_later = true.
Proof. vm_compute. reflexivity. Qed.
Time Lemma vnull_later0_ok : forall fx : FPState, (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) fx true leafP 64 128 NU XS0 8 [] CZ_later v_later0 NativeWorld.Exp.PLDefs.K0 [] = true.
Proof. intros fx. vm_cast_no_check (eq_refl true). Time Qed.
Print Assumptions vnull_later0_ok.

End NativeWorldImage.
