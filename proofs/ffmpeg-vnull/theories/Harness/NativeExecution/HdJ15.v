From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJG2.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.HdJInv6.
Require NativeWorld.Exp.HdJPre64b.
Require NativeWorld.Exp.HdJPreL.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJ15.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJ15:  HdJ13 with HdJInv6, and the later call's arrivals (HdJPreL) checked too.  HdJ13: computation only.  The head invariants from HdJPre64b's 32 arrivals (memset threshold 64): grouped by ghost
   heap and region skeleton (base, lo, hi of every region, in the first arrival's order), each group joined and
   generalised by HdJInv5, and every arrival's goto check against its group's invariant. *)
From Stdlib Require Import ZArith NArith List Bool.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs DrvJG2.
From Exp Require Import LoopCov LinFM LinCov.
From NativeWorld.Exp Require Import HdJInv6.
From NativeWorld.Exp Require HdJPre64b HdJPreL DrvJ2Ent VLInv.
From Exp Require JoinCov.
Import ListNotations. Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.
Definition ARR : list (sstate * nat * list (nat * sv)) := map snd (List.filter (fun x => fst x =? 1) (t_arr NativeWorld.Exp.HdJPre64b.GP)).
Definition L0 : sstate := match ARR with (L, _, _) :: _ => L | [] => NativeWorld.Exp.DrvJ2Ent.pj_first end.
Definition skel (L : sstate) : list (option nat * Z * Z) := map (fun r => (r_base r, r_lo r, r_hi r)) (ss_mem L).
Fixpoint skel_eqb (a b : list (option nat * Z * Z)) : bool :=
  match a, b with [], [] => true | (x, l, h) :: t, (x', l', h') :: t' => obase_eqb x x' && (l =? l') && (h =? h') && skel_eqb t t' | _, _ => false end.
Definition key_eq (x y : sstate * nat * list (nat * sv)) : bool :=
  let '(L, _, g) := x in let '(L', _, g') := y in gs_eqb g g' && skel_eqb (skel (reord L L)) (skel (reord L L')).
Fixpoint groups (l : list (sstate * nat * list (nat * sv))) (acc : list (list (sstate * nat * list (nat * sv)))) :=
  match l with [] => acc | x :: t =>
    groups t ((fix ins (a : list (list (sstate * nat * list (nat * sv)))) := match a with
      | [] => [[x]]
      | (y :: ys) :: r => if key_eq y x then (y :: ys ++ [x]) :: r else (y :: ys) :: ins r
      | [] :: r => ins r end) acc) end.
Definition GR := Eval vm_compute in groups ARR [].
Eval vm_compute in map (fun g => (length g, match g with (_, k, gs) :: _ => (k, length gs) | [] => (O, O) end)) GR.
Definition GS (l : list (sstate * nat * list (nat * sv))) := match l with (_, _, g) :: _ => g | [] => [] end.
Definition JR := Eval vm_compute in map join_grp GR.
Eval vm_compute in map (option_map snd) JR.
Definition IS := Eval vm_compute in map (fun r => match r with Some (J, k) => inv_of J k | None => None end) JR.
Eval vm_compute in map (fun r => match r with Some (J, _) => (blk_ctx J, blk_avci J, blk_lpp J) | None => (None, None, None) end) JR.
Time Eval vm_compute in map (fun p => let '(Iv, l) := p in match Iv with Some P => map (fun x => let '(L, _, g) := x in fst (hgoto P g L)) l | None => [] end) (combine IS GR).
Definition I1 := nth 0 IS None.  Definition I2z := nth 1 IS None.  Definition I2n := nth 2 IS None.
Definition G1 := nth 0 GR [].  Definition G2z := nth 1 GR [].  Definition G2n := nth 2 GR [].
Definition J1r := nth 0 JR None.  Definition J2zr := nth 1 JR None.  Definition J2nr := nth 2 JR None.
(* which of the two gs-18 groups has es = 0: the 64-byte extradata copies hold zeros *)
Eval vm_compute in map (fun g => match g with (L, _, _) :: _ => List.filter (fun r => (r_hi r =? 64) || (r_hi r =? 65)) (ss_mem L) | [] => [] end) GR.
Definition ARRL := map snd (List.filter (fun x => fst x =? 1) (t_arr NativeWorld.Exp.HdJPreL.GP)).
Definition Pof (o : option sstate) : sstate := match o with Some P => P | None => NativeWorld.Exp.DrvJ2Ent.pj_first end.
Time Eval vm_compute in map (fun x => let '(L, k, g) := x in
  (fst (hgoto (Pof I1) g L), fst (hgoto (Pof I2z) g L), fst (hgoto (Pof I2n) g L))) ARRL.

End NativeWorldImage.
