From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWInv.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLInv.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from HdJInv6.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* HdJInv6: computation only (untrusted).  HdJInv5 without the 8-byte image chunk at 0x2031f0 (DrvPInv.PINV2W's
   drop_chunk_at): the first call writes it before the loop, a later call arrives with it unknown, so one invariant
   serves both calls.  HdJInv5:  HdJInv4 with the zero split on every heap block (avci's draining fields too).
   HdJInv4: computation only (untrusted).  HdJInv3, plus DrvWInv's zero split on the 104-byte blocks (the packets):
   a zero chunk (CZero or a literal-0 word) is cut into 4-byte zero pieces, since a back edge may leave the fields
   written in 4-byte pieces.  HdJInv3:  HdJInv2 with the arrivals' heap regions normalised by drop_dup8 before the
   join (otherwise JoinAU cuts the 8-byte word and drops ctx->width/height); the goto checks stay against the
   arrivals as they are.  HdJInv2:  HdJInv, plus: in every heap region an 8-byte word chunk at o is dropped when
   4-byte chunks start at o and o + 4 (the engine reads a 4-byte field from the first chunk that covers it, and a
   symbolic 8-byte word gives no 4-byte value: ctx->width/height after avcodec_open2).  HdJInv:  The generalisation of a loop-head join into a packet-loop invariant for
   VNULL's >1024 half, after VLInv / DrvPInv: fresh atoms (numbered from a base b) for
   - the dead registers (VLInv.DEAD), s10 = data (AD = b), s6 = it (AIT = b+1), s11 = ec_pixels (AEC = b+2, no range:
     the increment (w+32)(h+32) is not linear), s0 = flushpattern (AFP = b+3, no range);
   - the frame [sp, sp+240) only, with keyframes [sp+40] (AKF = b+4) and the data copy [sp+24] dropped;
   - ctx's error_concealment (b+5) and debug (b+6), at 520 / 524;
   - the flags of avci->last_pkt_props (b+7, 4 bytes at 40);
   - __stack_chk_guard (b+8);
   with facts AD in [4096, CEIL], AIT in [0, 8095], AD <u end (atom 60), in <=u AD.  ctx is the block in the frame
   slot [sp+120], avci its pointer at 40, last_pkt_props avci's pointer at 56. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP09 YP0l YM05 YK14 YP06.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL01 YL07.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL0d YL08.
From NativeWorld.Lib.Reusable Require Import YL0s.
From Exp Require Import LoopCov.
From NativeWorld.Exp Require Import DrvDefs DrvUDefs DrvWDefs.
From Exp Require Import LinFM LinCov.
From NativeWorld.Exp Require VLInv VLDefs.
From Exp Require JoinAU JoinCov.
From NativeWorld.Exp Require DrvWInv.
Import ListNotations. Open Scope Z_scope.

Definition HEAD : Z := 0x7cf2c.
Definition A_E : nat := 60.
(* overwrite [o, o+w) with CVal w v: zero chunks are cut, other overlapping chunks dropped; offsets stay sorted *)
Definition cut (o e : Z) (c : chunk) : list chunk :=
  let a := c_off c in let b := a + c_len c in
  if (b <=? o) || (e <=? a) then [c] else
  match c_val c with
  | CZero _ => (if a <? o then [mkChunk a (CZero (o - a))] else []) ++ (if e <? b then [mkChunk e (CZero (b - e))] else [])
  | _ => []
  end.
Fixpoint ins_sorted (c : chunk) (cs : list chunk) : list chunk :=
  match cs with [] => [c] | d :: t => if c_off c <? c_off d then c :: cs else d :: ins_sorted c t end.
Definition put_chunk (o : Z) (w : N) (v : sv) (cs : list chunk) : list chunk :=
  ins_sorted (mkChunk o (CVal w v)) (flat_map (cut o (o + Z.of_N w)) cs).
Definition drop_rng (o e : Z) (cs : list chunk) : list chunk := flat_map (cut o e) cs.
Definition with_chunks (r : region) (cs : list chunk) : region :=
  YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) cs.

Definition find_reg (L : sstate) (b : option nat) : option region :=
  find (fun r => obase_eqb (r_base r) b) (ss_mem L).
Definition ptr_at (L : sstate) (b : option nat) (o : Z) : option nat :=
  match find_reg L b with
  | Some r => match find (fun c => c_off c =? o) (r_chunks r) with
              | Some c => match c_val c with CVal _ (SOff n 0) => Some n | _ => None end
              | None => None end
  | None => None end.
Definition blk_ctx (L : sstate) : option nat := ptr_at L (Some 0%nat) (-120).
Definition blk_avci (L : sstate) : option nat := match blk_ctx L with Some c => ptr_at L (Some c) 40 | None => None end.
Definition blk_lpp (L : sstate) : option nat := match blk_avci L with Some a => ptr_at L (Some a) 56 | None => None end.

Section g.
Variable b : nat.
Variables ctx lpp : nat.
Definition AD := b. Definition AIT := (b + 1)%nat. Definition AEC := (b + 2)%nat. Definition AFP := (b + 3)%nat.
Definition AKF := (b + 4)%nat. Definition ACE := (b + 5)%nat. Definition ACD := (b + 6)%nat. Definition AFL := (b + 7)%nat.
Definition AG := (b + 8)%nat. Definition JB := (b + 10)%nat.
Definition dup8 (cs : list chunk) (c : chunk) : bool :=
  match c_val c with
  | CVal 8 _ => existsb (fun d => (c_off d =? c_off c) && (c_len d =? 4)) cs && existsb (fun d => (c_off d =? c_off c + 4) && (c_len d =? 4)) cs
  | _ => false end.
Definition drop_dup8 (r : region) : region := with_chunks r (List.filter (fun c => negb (dup8 (r_chunks r) c)) (r_chunks r)).
Definition hinv_region0 (r : region) : region :=
  match r_base r with
  | Some 0%nat => with_chunks r (put_chunk (-200) 8 (SOff AKF 0) (drop_rng (-216) (-208) (List.filter (fun x => -240 <=? c_off x) (r_chunks r))))
  | Some n => if Nat.eqb n ctx then with_chunks r (put_chunk 520 4 (SOff ACE 0) (put_chunk 524 4 (SOff ACD 0) (r_chunks r)))
              else if Nat.eqb n lpp then with_chunks r (put_chunk 40 4 (SOff AFL 0) (r_chunks r))
              else r
  | None => if (r_lo r <=? NativeWorld.Exp.VLInv.SSP) && (NativeWorld.Exp.VLInv.SSP <? r_hi r) then with_chunks r (put_chunk NativeWorld.Exp.VLInv.SSP 8 (SOff AG 0) (r_chunks r)) else r
  end.
Definition split0 (c : chunk) : list chunk :=
  match c_val c with
  | CZero l => if (l mod 4 =? 0) && (c_off c mod 4 =? 0) then NativeWorld.Exp.DrvWInv.zpieces (c_off c) (Z.to_nat (l / 4)) else [c]
  | CVal w (SLit 0) => if (Z.of_N w mod 4 =? 0) && (c_off c mod 4 =? 0) then NativeWorld.Exp.DrvWInv.zpieces (c_off c) (Z.to_nat (Z.of_N w / 4)) else [c]
  | _ => [c]
  end.
Definition split104 (r : region) : region := with_chunks r (flat_map split0 (r_chunks r)).
Definition hinv_region (r : region) : region :=
  match r_base r with
  | Some 0%nat => hinv_region0 r
  | None => with_chunks (hinv_region0 r) (List.filter (fun c => negb (c_off c =? 0x2031f0)) (r_chunks (hinv_region0 r)))
  | Some _ => split104 (hinv_region0 (drop_dup8 r)) end.
Definition hinv_regs (L : sstate) : list sv :=
  map (fun i => if existsb (Nat.eqb i) NativeWorld.Exp.VLInv.DEAD then SOff (JB + i) 0
                else if Nat.eqb i 26 then SOff AD 0 else if Nat.eqb i 22 then SOff AIT 0
                else if Nat.eqb i 27 then SOff AEC 0 else if Nat.eqb i 8 then SOff AFP 0
                else nth i (ss_regs L) (SLit 0)) (seq 0 32).
Definition hinv_facts (L : sstate) : facts :=
  let G := ss_facts L in
  mkFacts ((AD, mkAF 4096 CEIL_MAX 0) :: (AIT, mkAF 0 8095 0) :: f_atoms G)
          (mkAC BC_LTU (SOff AD 0) (SOff A_E 0) :: mkAC BC_GEU (SOff AD 0) (SOff 10 0) :: f_conds G) (f_alias G).
Definition hmk_inv (L : sstate) : sstate :=
  mkSST HEAD (hinv_regs L) (ss_fregs L) (map hinv_region (ss_mem L)) None (hinv_facts L).
End g.
Definition hkI (b : nat) : nat := (b + 50)%nat.

(* the join of a group of arrivals (same gs), and the invariant built on it *)
Definition join_grp (l : list (sstate * nat * list (nat * sv))) : option (sstate * nat) :=
  match l with [] => None | (L1, k1, _) :: _ =>
    let nx := S (fold_left (fun m x => let '(_, k', _) := x in Nat.max m k') l k1) in
    let nrm (L : sstate) := with_mem L (map (fun r => match r_base r with Some 0%nat | None => r | Some _ => drop_dup8 r end) (ss_mem L)) in
    let Ls := map (fun x => let '(L, _, _) := x in nrm (reord L1 L)) l in
    match JoinAU.au_many nx (nrm L1) [[]] (tl Ls) with Some (J, _, kJ) => Some (J, kJ) | None => None end end.
Definition inv_of (J : sstate) (b : nat) : option sstate :=
  match blk_ctx J, blk_lpp J with
  | Some c, Some p => Some (hmk_inv b c p J)
  | _, _ => None end.
Definition hfixed (gs : list (nat * sv)) : list nat := map fst gs ++ [0%nat; 10%nat; 11%nat; A_E].
(* the goto check of driveJ_ok (goto_chkW without the gs comparisons) for one arrival, with the renaming by ren_by_au *)
Definition hgoto (P : sstate) (gs : list (nat * sv)) (L : sstate) : bool * list (sv * sv) :=
  let L' := reord P L in let '(s, bad) := NativeWorld.Exp.VLDefs.ren_by_au (hfixed gs) P L' in (gotoW_ok s P L gs [], bad).
Definition hsig (P : sstate) (gs : list (nat * sv)) (L : sstate) : ren := fst (NativeWorld.Exp.VLDefs.ren_by_au (hfixed gs) P (reord P L)).

End NativeWorldImage.
