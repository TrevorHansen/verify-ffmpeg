Require Exp.HdJPreL.
Require NativeWorld.CertificateDataBridge.
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgRun.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2G4.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJG.
Require NativeWorld.Exp.DrvJG2.
Require NativeWorld.Exp.DrvJG3.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.HdJG.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLU.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation genJ5 := (@NativeWorld.Exp.HdJG.genJ5 native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJPreL.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJPreL: computation only.  HdJPre64b from pj_later (a later call).  HdJPre64b:  HdJPre64 with node budget 6000 (3000 was reached).  HdJPre64:  HdJPre with genJ5 (HdJG), memset threshold 64 (as the <=1024 certificates) and VL_SCAN in xs.  HdJPre:  VNULL's >1024 pre-open tree as DrvJ2B6 (DrvJ2G4.genJ4 from pj_first, the same joins,
   memset threshold 256, node budget 3000) but with the loop head 0x7cf2c as an outer join scope that is never closed
   (as DrvJ2H1): every head arrival is a placeholder CUGoto i [(PHA, SLit 1)] and its state is in t_arr, tagged 1. *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJG DrvJG2 DrvJG3 LeafDefs DrvJ2Ent DrvJ2G4 DrvJ2Defs DrvJ2LDefs HdJG.
From NativeWorld.Exp Require DrvGen CfgRun VLU VLDefs.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition JL : list (Z * Z) := Eval vm_compute in List.filter (fun p => negb ((fst p =? 0x9eeec) || ((snd p =? -1) && negb (fst p =? 0x840dc)))) JOPEN2 ++ JOPEN ++ jl_of HSPLITS.
Definition GP := NativeWorld.CertificateDataBridge.import_generation Exp.HdJPreL.GP.
Eval vm_compute in (nodesJ (t_c GP), leavesJ (t_c GP), joinsJ (t_c GP), length (t_arr GP), map fst (t_arr GP)).
Eval vm_compute in List.filter (fun p => fst p <? 1000) (t_st GP).

End NativeWorldImage.
