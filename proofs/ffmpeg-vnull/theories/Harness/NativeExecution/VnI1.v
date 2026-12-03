From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.PLDefs.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.WireEnt.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation END := (@NativeWorld.Exp.VLInv.END native_image_ctx) (only parsing).
Local Notation vgen := (@NativeWorld.Exp.VLDefs.vgen native_image_ctx) (only parsing).
Local Notation vleaves := (@NativeWorld.Exp.VLDefs.vleaves native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvPI1.v (the ANULL run dir's tmp/t) for VNULL's kit, with the entry p_first replaced by VnEnt.v_first (relro restricted to the contract's HX_hr, VnEnt.V_RELRO). *)
(* DrvPI1: computation only.  VL1's pass 1 from VnEnt.v_first (payload ghost block (10, atom 11), no region on
   atom 10, RA_LIB, restricted image): the run to the packet-loop head, its arrivals, KI / GSI and their join J3. *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP0l YP09 YP06 YP02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import FStep.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld Require Import ZImage.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import BigV Drv6Defs VLDefs DrvPEnt VnEnt.
From NativeWorld.Exp Require WireEnt PLDefs.
From Exp Require JoinAU.
From NativeWorld.Exp Require VLInv.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition XSP1 : list Z := [VL_SCAN; VL_LOOP; RA_LIB].
Time Definition PP1 : vcert := Eval vm_compute in vgen XSP1 200 [] v_first NativeWorld.Exp.PLDefs.K0 PGS0.
Eval vm_compute in vshape PP1.
Time Definition PP1L := Eval vm_compute in vleaves XSP1 [] PP1 v_first NativeWorld.Exp.PLDefs.K0 PGS0.

Definition PARR : list sstate := Eval vm_compute in
  map (fun x => let '(_, _, _, s) := x in s) (List.filter (fun x => let '(pc, _, _, _) := x in pc =? VL_LOOP) PP1L).
Definition PKI : nat := Eval vm_compute in match List.filter (fun x => let '(pc, _, _, _) := x in pc =? VL_LOOP) PP1L with (_, k, _, _) :: _ => k | _ => O end.
Definition PGSI : list (nat * sv) := Eval vm_compute in match List.filter (fun x => let '(pc, _, _, _) := x in pc =? VL_LOOP) PP1L with (_, _, g, _) :: _ => g | _ => [] end.
Eval vm_compute in (PKI, PGSI, NativeWorld.Exp.VLInv.KI, NativeWorld.Exp.VLInv.GSI, length PARR).
Definition PJ3r := Eval vm_compute in
  match PARR with a :: t => JoinAU.au_many 260 a [[]] t | [] => None end.
Definition PJ3 : sstate := match PJ3r with Some (j, _, _) => j | None => v_first end.
Eval vm_compute in match PJ3r with Some (_, _, n) => Some n | None => None end.
Eval vm_compute in (ss_regs PJ3, ss_facts PJ3, NativeWorld.Exp.VLInv.END).
Eval vm_compute in map (fun r => (r_base r, r_lo r, r_hi r, r_wlo r, r_whi r, length (r_chunks r))) (ss_mem PJ3).

End NativeWorldImage.
