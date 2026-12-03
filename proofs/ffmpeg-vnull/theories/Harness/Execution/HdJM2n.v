(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJM2n.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJM2n:  HdJL2n from HdJ15's invariant (HdJInv6: also for the later call).  HdJL2n:  HdJK2n from HdJ13's invariant (built from HdJPre64b's arrivals, HdJInv5).  HdJK2n:  HdJF2n with HdJ8's invariants (HdJInv3).  HdJF2n:  HdJD2n with HdJ6's invariants (HdJInv2) and HdJG2.genJ6 (load stops kept as arrivals -15).  HdJD2n: computation only.  The packet-loop body from head invariant I2n (HdJ3) under driveJ_ok's CULoop: one step
   from the coalesced invariant, then HdJG.genJ6 (DrvJ2G4.genJ4 with the scan) with the head 0x7cf2c as an outer scope (back edges are
   placeholders tagged 1, their states in t_arr), no joins, stops 0x7d4f0 / RA_LIB, memset threshold 64; each back
   edge's goto check against I2n (HdJInv.hgoto). *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0g YL01 YL07 YH00 YH02 YL0d YL08 YL0s.
From Exp Require Import DrvDefs DrvUDefs DrvWDefs CfgDefs DrvJG DrvJG2 DrvJG3 LeafDefs DrvJ2G4 DrvJ2Defs DrvJ2LDefs LoopCov LinFM LinCov HdJInv6 HdJG2.
From Exp Require DrvGen CfgRun VLU HdJ15 VLInv VLDefs.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition P : sstate := match HdJ15.I2n with Some P => P | None => DrvJ2Ent.pj_first end.
Definition GS : list (nat * sv) := HdJ15.GS HdJ15.G2n.
Definition KI : nat := Eval vm_compute in match HdJ15.J2nr with Some (_, k) => hkI k | None => O end.
Definition H1 : sstate := Eval vm_compute in fst (VLU.run_stopsUV true 1 (fun _ => false) (coalesce_ss P)).
Eval vm_compute in (KI, ss_pc H1, snd (VLU.run_stopsUV true 1 (fun _ => false) (coalesce_ss P))).
Time Definition GB := Eval vm_compute in genJ6 (VLU.run_stopsUV true) 64 128 CfgRun.NMAX [VLDefs.VL_SCAN; 0x7d4f0; RA_LIB] [] 40000%N 900 [0x7cf2c] H1 KI GS [].
Eval vm_compute in (nodesJ (t_c GB), leavesJ (t_c GB), length (t_arr GB), map fst (t_arr GB)).
Eval vm_compute in List.filter (fun p => fst p <? 1000) (t_st GB).
Eval vm_compute in List.filter (fun p => 1000 <=? fst p) (t_st GB).
Time Eval vm_compute in map (fun x => let '(_, (L, k, g)) := x in (k, gs_eqb g GS, fst (hgoto P GS L))) (t_arr GB).
Definition bad := List.filter (fun x => let '(t, (L, k, g)) := x in (t =? 1) && negb (fst (hgoto P GS L))) (t_arr GB).
Time Eval vm_compute in map (fun x => let '(_, (L, k, g)) := x in
  let L' := reord P L in let s := hsig P GS L in (snd (hgoto P GS L), VLInv.cov3_parts (hfixed GS) s P L')) (firstn 2 bad).
Eval vm_compute in List.filter (fun p => 2 ^ 40 <=? fst p) (t_st GB).
Definition ST := map (fun x => let '(_, (L, _, _)) := x in L) (List.filter (fun x => fst x <? 0) (t_arr GB)).
Eval vm_compute in map (fun L => (ss_pc L, firstn 18 (ss_regs L))) (firstn 2 ST).
