(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJG2.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJG2: computation only (untrusted).  DrvJG.genJ with nested join scopes: jo is the stack of the active join
   pcs (innermost first), so a scope may open inside another scope's sub when its join pc differs from every active
   one.  An arrival at an active pc j (the first match, at position i) is a placeholder CUGoto i tagged with the
   scope's depth (the renaming [(PHA, SLit depth)]); the arrivals carry the same tag, and a scope fills only its own
   placeholders (fillJ2 walks every constructor, CUJoin's sub and rest included), passing the others up in order.
   Since every CUJoin pushes its target on top of ts, position i in jo is the goto's index in driveW's ts.
   Statistics as in DrvJG. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import
  BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import
  YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import
  YH00 YH02 YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04 YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib Require Import ZImage.
From Exp Require Import StepX CallF CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB AlgnB FoldBytes DrvDefs
  ResB Drv2Defs DrvRDefs Mset1 Drv5Defs.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a YL0o YL02.
From Exp Require Import LoopCov LoopX JoinCov DrvLDefs.
From Exp Require JoinDefs JoinAU.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr DrvSDefs.
From Exp Require Import EngY LinFM LinCov LinExit LinStep Drv6Defs Drv6S2 Drv6SDefs.
From Exp Require Import DrvUDefs DrvWDefs CfgDefs.
From Exp Require DrvGen JoinTab.
From Exp Require Import DrvJG.
Import ListNotations.
Open Scope Z_scope.

Definition PHA : nat := 999999.
Definition tag_of (s : ren) : option Z := match s with [(a, SLit z)] => if Nat.eqb a PHA then Some z else None | _ => None end.
Definition arrT := (Z * arrJ)%type.
Record grT := GRT { t_c : certU; t_arr : list arrT; t_st : list (Z * N) }.

Fixpoint fillJ2 (d : Z) (c : certU) (sigs : list ren) : certU * list ren :=
match c with
| CUGoto i s => match tag_of s with
                | Some z => if z =? d then match sigs with s' :: t => (CUGoto i s', t) | [] => (c, []) end else (c, sigs)
                | None => (c, sigs) end
| CUBranch t e => let '(t', s1) := fillJ2 d t sigs in let '(e', s2) := fillJ2 d e s1 in (CUBranch t' e', s2)
| CUSplit0 t e => let '(t', s1) := fillJ2 d t sigs in let '(e', s2) := fillJ2 d e s1 in (CUSplit0 t' e', s2)
| CUJoin J k g t e => let '(t', s1) := fillJ2 d t sigs in let '(e', s2) := fillJ2 d e s1 in (CUJoin J k g t' e', s2)
| CUPm s => let '(s', r) := fillJ2 d s sigs in (CUPm s', r)
| CUFree s => let '(s', r) := fillJ2 d s sigs in (CUFree s', r)
| CUFreeNull s => let '(s', r) := fillJ2 d s sigs in (CUFreeNull s', r)
| CUReallocNull s => let '(s', r) := fillJ2 d s sigs in (CUReallocNull s', r)
| CUMemset s => let '(s', r) := fillJ2 d s sigs in (CUMemset s', r)
| CUMemcpy s => let '(s', r) := fillJ2 d s sigs in (CUMemcpy s', r)
| CUMemcpy0 s => let '(s', r) := fillJ2 d s sigs in (CUMemcpy0 s', r)
| _ => (c, sigs)
end.
Fixpoint posZ (x : Z) (l : list Z) (i : nat) : option nat :=
  match l with [] => None | y :: t => if y =? x then Some i else posZ x t (S i) end.

Section g. Context {fx : FPState}.
Variable lin : bool.
Variable thr thrc : Z.
Variable NJ : Z.
Variable xs : list Z.
Variable jl : list (Z * Z).

Definition stopT (jo : list Z) : sstate -> bool := stopV thr thrc (xs ++ jo) [].

Fixpoint genT (dp : nat) (jo : list Z) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) (st : list (Z * N)) : grT :=
match dp with O => GRT CULeaf [] (bumpJ st 99) | S d' =>
  let ss := coalesce_ss ss0 in
  let '(s1r, rs) := run_stopsU lin FUEL (stopT jo) ss in
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) (code : Z) :=
    match r with
    | Some (s2, k2, g2) => let g := genT d' jo s2 k2 g2 (bumpJ st code) in GRT (mk (t_c g)) (t_arr g) (t_st g)
    | None => GRT (mk CULeaf) [] (bumpJ st (100 + code))
    end in
  match rs with
  | RS_stopped (SR_load (Some a) _) =>
    if Nat.eqb a A_END && cfg_ins_ok s1r (gbL (ss_facts s1r) gs) then genT d' jo (cfg_ins s1r) k gs (bumpJ st 50)
    else GRT CULeaf [] (bumpJ (bumpJ st 14) (2 ^ 32 + ss_pc s1r))
  | RS_stopped (SR_branch bc a b) =>
    let t1 := add_cond s1r (mkAC bc a b) in let t0 := add_cond s1r (mkAC (neg_bc bc) a b) in
    let side (jo' : list Z) (s : sstate) (st' : list (Z * N)) : grT :=
      if lin_unsat (ss_facts s) then GRT CULeaf [] (bumpJ (bumpJ st' 16) (2 ^ 35 + ss_pc s1r)) else genT d' jo' s k gs st' in
    let pair (jo' : list Z) (st' : list (Z * N)) : grT :=
      let g1 := side jo' t1 (bumpJ (bumpJ st' 20) (ss_pc s1r)) in let g0 := side jo' t0 (t_st g1) in
      GRT (CUBranch (t_c g1) (t_c g0)) (t_arr g1 ++ t_arr g0) (t_st g0) in
    match jlook jl (ss_pc s1r) with
    | Some j =>
      if existsb (Z.eqb j) jo then pair jo st else
      let '(s1', st1) := run_stopsU lin FUEL (stopT (j :: jo)) ss in
      if negb ((ss_pc s1' =? ss_pc s1r) && is_brJ st1) then pair jo st else
      let dz := Z.of_nat (S (length jo)) in
      let g := pair (j :: jo) st in
      let own := map snd (List.filter (fun x => fst x =? dz) (t_arr g)) in
      let others := List.filter (fun x => negb (fst x =? dz)) (t_arr g) in
      match own with
      | [] => GRT (t_c g) others (bumpJ (t_st g) 63)
      | (L1, _, gs1) :: _ =>
        if negb (forallb (fun x => let '(_, _, g') := x in gs_eqb g' gs1) own) then pair jo (bumpJ (bumpJ st 61) (2 ^ 36 + j)) else
        let nx := S (fold_left (fun m x => let '(_, k', _) := x in Nat.max m k') own k) in
        let Ls := map (fun x => let '(L, _, _) := x in reord L1 L) own in
        match JoinAU.au_many nx L1 [[]] (tl Ls) with
        | Some (J, sigs, kJ) =>
          if forallb (fun p => gotoW_ok (fst p) J (snd p) gs1 []) (combine sigs Ls) then
            let sub := fst (fillJ2 dz (t_c g) sigs) in
            let r := genT d' jo J kJ gs1 (bumpJ (bumpJ (t_st g) 60) (2 ^ 37 + j)) in
            GRT (CUJoin J kJ gs1 sub (t_c r)) (others ++ t_arr r) (t_st r)
          else pair jo (bumpJ (bumpJ st 62) (2 ^ 36 + j))
        | None => pair jo (bumpJ (bumpJ st 62) (2 ^ 36 + j))
        end
      end
    | None => pair jo st
    end
  | RS_running =>
    let s1 := cfg_drop s1r in let pc := ss_pc s1 in
    match posZ pc jo 0 with
    | Some i => let dz := Z.of_nat (length jo - i) in GRT (CUGoto i [(PHA, SLit dz)]) [(dz, (s1, k, gs))] st
    | None =>
    if pc =? RET_PC then GRT CULeaf [] (bumpJ st 1)
    else if existsb (Z.eqb pc) xs then GRT CULeaf [] (bumpJ st (if pc =? 0x7cf2c then 2 else 3))
    else if pc =? PM_ENTRY then nxt (pm_nxJ NJ s1 k gs) CUPm 4
    else if pc =? REA_PC then nxt (rn_nxJ NJ s1 k gs) CUReallocNull 7
    else if pc =? FREE_PC then
      if fnull_check s1 then nxt (Some (fnull_state s1, k, gs)) CUFreeNull 6 else nxt (fr_nxJ s1 k gs) CUFree 5
    else if pc =? MEMSET_PC then nxt (ms_nxJ NJ s1 k gs) CUMemset 8
    else if pc =? MEMCPY_PC then
      if maybe0J s1 then
        let g1 := genT d' jo (a2_zero s1 BC_EQ) k gs (bumpJ st 10) in let g0 := genT d' jo (a2_zero s1 BC_NE) k gs (t_st g1) in
        GRT (CUSplit0 (t_c g1) (t_c g0)) (t_arr g1 ++ t_arr g0) (t_st g0)
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then nxt (mc0_nxJ s1 k gs) CUMemcpy0 11
      else nxt (mc_nxJ NJ s1 k gs) CUMemcpy 9
    else GRT CULeaf [] (bumpJ (bumpJ st 17) (2 ^ 34 + pc))
    end
  | RS_ecall => GRT CULeaf [] (bumpJ st 13)
  | RS_stopped _ => GRT CULeaf [] (bumpJ (bumpJ st 14) (2 ^ 33 + ss_pc s1r))
  end
end.
End g.

(* avcodec_open2's error exits: the tests before ff_decode_preinit meet at the av_log call 0x9efcc, the later ones
   at the error label 0x9f0a8 (jal ff_codec_close) *)
Definition JOPEN : list (Z * Z) :=
  [(0x9ecdc, 0x9efcc); (0x9ecfc, 0x9efcc); (0x9ed04, 0x9efcc); (0x9ed24, 0x9efcc); (0x9ed50, 0x9efcc);
   (0x9eddc, 0x9f0a8); (0x9ee4c, 0x9f0a8); (0x9eecc, 0x9f0a8); (0x9ef4c, 0x9f0a8); (0x9ef5c, 0x9f0a8); (0x9ef64, 0x9f0a8)].
