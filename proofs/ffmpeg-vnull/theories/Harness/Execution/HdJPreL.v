(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJPreL.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJPreL: computation only.  HdJPre64b from pj_later (a later call).  HdJPre64b:  HdJPre64 with node budget 6000 (3000 was reached).  HdJPre64:  HdJPre with genJ5 (HdJG), memset threshold 64 (as the <=1024 certificates) and VL_SCAN in xs.  HdJPre:  VNULL's >1024 pre-open tree as DrvJ2B6 (DrvJ2G4.genJ4 from pj_first, the same joins,
   memset threshold 256, node budget 3000) but with the loop head 0x7cf2c as an outer join scope that is never closed
   (as DrvJ2H1): every head arrival is a placeholder CUGoto i [(PHA, SLit 1)] and its state is in t_arr, tagged 1. *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0g YL01 YL07 YH00 YH02 YL0d YL08 YL0s.
From Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJG DrvJG2 DrvJG3 LeafDefs DrvJ2Ent DrvJ2G4 DrvJ2Defs DrvJ2LDefs HdJG.
From Exp Require DrvGen CfgRun VLU VLDefs.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition JL : list (Z * Z) := Eval vm_compute in List.filter (fun p => negb ((fst p =? 0x9eeec) || ((snd p =? -1) && negb (fst p =? 0x840dc)))) JOPEN2 ++ JOPEN ++ jl_of HSPLITS.
Time Definition GP := Eval vm_compute in genJ5 (VLU.run_stopsUV true) 64 128 CfgRun.NMAX [VLDefs.VL_SCAN; 0x7d4f0; RA_LIB] JL 6000%N 600 [0x7cf2c] pj_later DrvGen.K0 [] [].
Eval vm_compute in (nodesJ (t_c GP), leavesJ (t_c GP), joinsJ (t_c GP), length (t_arr GP), map fst (t_arr GP)).
Eval vm_compute in List.filter (fun p => fst p <? 1000) (t_st GP).
