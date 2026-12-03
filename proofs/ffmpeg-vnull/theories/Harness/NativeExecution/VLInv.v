From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.VL1.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation vl_entry := (@NativeWorld.Exp.VLDefs.vl_entry native_image_ctx) (only parsing).
(* VLInv: computation only.  The packet-loop invariant for the whole-harness certificate: the three head arrivals of
   pass 1 (VL1) joined by anti-unification (JoinAU.au_many), then generalised by PLInv's recipe (fresh atoms in
   200..245, below k): dead registers, data = AD (s10), it = AIT (s6), ec_pixels = AEC (s11), the frame cut to
   [sp, sp + 240), ctx's error_concealment / debug, __stack_chk_guard; facts AD <u end, in <=u AD and the ranges. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.Riscv Require Import Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP0l YP09 YP06 YP02 YP0e.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import FStep.
From NativeWorld Require Import ZImage.
From NativeWorld.Exp Require Import DrvDefs.
From Exp Require Import LoopX LoopCov JoinCov LinFM LinCov.
From NativeWorld.Exp Require Import BigV Drv6Defs VLDefs VL1.
From Exp Require JoinAU.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.

Definition ARR : list sstate := Eval vm_compute in
  map (fun x => let '(_, _, _, s) := x in s) (List.filter (fun x => let '(pc, _, _, _) := x in pc =? VL_LOOP) P1L).
Definition KI : nat := Eval vm_compute in match P1L with _ :: (_, k, _, _) :: _ => k | _ => O end.
Definition GSI : list (nat * sv) := Eval vm_compute in match P1L with _ :: (_, _, g, _) :: _ => g | _ => [] end.
Definition J3r : option (sstate * list ren * nat) := Eval vm_compute in
  match ARR with a :: t => JoinAU.au_many 260 a [[]] t | [] => None end.
Definition J3 : sstate := match J3r with Some (j, _, _) => j | None => vl_entry end.
Eval vm_compute in match J3r with Some (_, sigs, n) => Some (sigs, n) | None => None end.

Definition AD : nat := 240.  Definition AIT : nat := 241.  Definition AEC : nat := 242.
Definition AG : nat := 243.  Definition ACE : nat := 244.  Definition ACD : nat := 245.
Definition JB : nat := 200.
Definition DEAD : list nat := [1; 6; 7; 10; 11; 12; 13; 14; 15; 16; 23; 28; 29; 30; 31]%nat.
Definition MAXPIX : Z := 135828340736.
Definition CTX : nat := 317.
Definition SSP : Z := 0x2312b0.
Definition END : sv := nth 9 (ss_regs J3) (SLit 0).

Definition set_chunk (o : Z) (c : cval) (cs : list chunk) : list chunk :=
  map (fun x => if Z.eqb (c_off x) o then mkChunk o c else x) cs.
Definition with_chunks (r : YP09.region) (cs : list chunk) : YP09.region :=
  YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) cs.
Definition inv_region (r : YP09.region) : YP09.region :=
  match r_base r with
  | Some 0%nat => with_chunks r (List.filter (fun x => -240 <=? c_off x) (r_chunks r))
  | Some n => if Nat.eqb n CTX then with_chunks r (set_chunk 520 (CVal 4 (SOff ACE 0)) (set_chunk 524 (CVal 4 (SOff ACD 0)) (r_chunks r)))
              else r
  | None => if (r_lo r <=? SSP) && (SSP <? r_hi r) then with_chunks r (set_chunk SSP (CVal 8 (SOff AG 0)) (r_chunks r)) else r
  end.
Definition inv_regs (L : sstate) : list sv :=
  map (fun i => if existsb (Nat.eqb i) DEAD then SOff (JB + i) 0
                else if Nat.eqb i 26 then SOff AD 0 else if Nat.eqb i 22 then SOff AIT 0
                else if Nat.eqb i 27 then SOff AEC 0 else nth i (ss_regs L) (SLit 0)) (seq 0 32).
Definition inv_facts (L : sstate) : facts :=
  let G := ss_facts L in
  mkFacts ((AD, mkAF 4096 (af_hi blk_fact + 1024) 0) :: (AIT, mkAF 0 8095 0) :: (AEC, mkAF 0 MAXPIX 0) :: f_atoms G)
          (mkAC BC_LTU (SOff AD 0) END :: mkAC BC_GEU (SOff AD 0) (SOff 10 0) :: f_conds G) (f_alias G).
Definition mk_inv (L : sstate) : sstate :=
  mkSST VL_LOOP (inv_regs L) (ss_fregs L) (map inv_region (ss_mem L)) None (inv_facts L).
Definition INV0 : sstate := Eval vm_compute in mk_inv J3.
Definition M_E : meas := MDown (SAlu ALU_SUB END (SOff AD 0)).

(* does INV0 cover the three arrivals? *)
Definition fixedI : list nat := map fst GSI ++ [0%nat; 10%nat; 11%nat].
Time Eval vm_compute in map (fun L => let '(s, bad) := ren_by_au fixedI INV0 L in
   (length s, bad, ss_covers3 (map fst GSI) s INV0 L, ss_covers3L (map fst GSI) s INV0 L)) ARR.
Eval vm_compute in (KI, END, length (ss_mem INV0), sv_range (ss_facts INV0) (SAlu ALU_SUB END (SOff AD 0)),
  lin_ub (ss_facts INV0) (SAlu ALU_SUB END (SOff AD 0)) 1024, lin_ub (ss_facts INV0) (SAlu ALU_SUB END (SOff AD 0)) 1023).

(* the parts of ss_covers3 (on the strengthened state), for the report *)
Definition cov3_parts (ps : list nat) (s : ren) (P L0 : sstate) :=
  let L := with_facts L0 (strengthen (ss_facts P) s (ss_facts L0)) in
  let G := ss_facts L in
  (Z.eqb (ss_pc P) (ss_pc L), List.filter (fun a => negb (fixedb s a)) ps,
   List.filter (fun i => negb (sv_eqv (subst s (nth i (ss_regs P) (SLit 0))) (nth i (ss_regs L) (SLit 0)))) (seq 0 32),
   lst_cov s (ss_fregs P) (ss_fregs L), resv_cov s (ss_resv P) (ss_resv L), regions_wf (ss_mem P),
   (length (ss_mem P), length (ss_mem L)),
   map (fun p => (r_base (fst p), r_lo (fst p), r_base (snd p), r_lo (snd p),
                  List.filter (fun c => negb (ex_cov3 s c (r_chunks (snd p)))) (r_chunks (fst p))))
       (List.filter (fun p => negb (region_cov3 s (fst p) (snd p))) (combine (ss_mem P) (ss_mem L))),
   List.filter (fun a => negb (atom_cov s G a)) (f_atoms (ss_facts P)),
   List.filter (fun c => negb (cond_cov s G c)) (f_conds (ss_facts P)),
   List.filter (fun c => negb (alias_cov s G c)) (f_alias (ss_facts P))).
Time Eval vm_compute in map (fun L => let '(s, _) := ren_by_au fixedI INV0 L in cov3_parts (map fst GSI) s INV0 L) ARR.

End NativeWorldImage.
