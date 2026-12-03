(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* 2026-11-17: the live-count bound of DrvJCDefs.certBC_live with the call node's growth counted AT the node:
   a call node of table entry i with declared growth g contributes n + max g (grow i), where grow lists the
   entries' own growths (the g of mruleL_okG, DrvJCGSound).  Computation only; certC and driveJC_ok are DrvJCDefs'. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.DrvJ2Defs.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YK14 YO0i YO0f YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d FStep YN3v YL0c.
From NativeWorld.Lib.Reusable Require Import YL0o.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmPre AlPre PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs Mset1 Drv5Defs.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require JoinDefs.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvLDefs DrvSDefs.
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs.
From Exp Require Import LinFM LinCov LinExit.
From Exp Require EngY LinStep.
From NativeWorld.Exp Require Import DrvUDefs.
From NativeWorld.Exp Require DrvCoal.
From NativeWorld.Exp Require Import DrvWDefs DrvPDefs CfgDefs DrvJ2Defs DrvLRDefs DrvBDefs.
From NativeWorld.Exp Require Import DrvJCDefs.
Import ListNotations.
Fixpoint certBCG_live (grow : list nat) (n : nat) (c : certC) : nat :=
match c with
| CCLeaf | CCGoto _ _ => 0
| CCBranch t f | CCSplit0 t f => Nat.max (certBCG_live grow n t) (certBCG_live grow n f)
| CCPm s | CCReallocNull s => Nat.max n (certBCG_live grow (S n) s)
| CCCall i g cs => Nat.max (n + Nat.max g (nth i grow 0%nat)) (list_max (map (certBCG_live grow (n + g)) cs))
| CCFree c' => certBCG_live grow (pred n) c'
| CCFreeNull c' | CCMemset c' | CCMemcpy c' | CCMemcpy0 c' => certBCG_live grow n c'
| CCJoin _ _ gsJ s r => Nat.max (certBCG_live grow n s) (certBCG_live grow (length gsJ) r)
| CCLoop _ _ b => certBCG_live grow n b
| CCScan _ cs => list_max (map (certBCG_live grow n) cs)
end.

(* without growth the bound dominates DrvJCDefs' *)
End NativeWorldImage.
