From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJG.
Require NativeWorld.Exp.DrvJG2.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation cfg_ins_ok := (@NativeWorld.Exp.CfgDefs.cfg_ins_ok native_image_ctx) (only parsing).
Local Notation fr_nxJ := (@NativeWorld.Exp.DrvJG.fr_nxJ native_image_ctx) (only parsing).
Local Notation mc_nxJ := (@NativeWorld.Exp.DrvJG.mc_nxJ native_image_ctx) (only parsing).
Local Notation ms_nxJ := (@NativeWorld.Exp.DrvJG.ms_nxJ native_image_ctx) (only parsing).
Local Notation pm_nxJ := (@NativeWorld.Exp.DrvJG.pm_nxJ native_image_ctx) (only parsing).
Local Notation rn_nxJ := (@NativeWorld.Exp.DrvJG.rn_nxJ native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJG3.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJG3: DrvJG2.genT with a join pc -1 meaning the return address (ra) at the split, for callees with several
   call sites, and a global node budget B; a site whose hints fail also counts 2^38 + its ra (statistic code 0 counts generator calls; past B every call
   is a leaf, code 98), so a run gives partial counts in bounded time.  DrvJG2's header:
   DrvJG2: computation only (untrusted).  DrvJG.genJ with nested join scopes: jo is the stack of the active join
   pcs (innermost first), so a scope may open inside another scope's sub when its join pc differs from every active
   one.  An arrival at an active pc j (the first match, at position i) is a placeholder CUGoto i tagged with the
   scope's depth (the renaming [(PHA, SLit depth)]); the arrivals carry the same tag, and a scope fills only its own
   placeholders (fillJ2 walks every constructor, CUJoin's sub and rest included), passing the others up in order.
   Since every CUJoin pushes its target on top of ts, position i in jo is the goto's index in driveW's ts.
   Statistics as in DrvJG. *)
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
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs CfgDefs.
From NativeWorld.Exp Require DrvGen.
From Exp Require JoinTab.
From NativeWorld.Exp Require Import DrvJG.
From NativeWorld.Exp Require DrvJG2.
Import ListNotations.
Open Scope Z_scope.

Import DrvJG2.
Section g. Context {fx : FPState}.
Variable lin : bool.
Variable thr thrc : Z.
Variable NJ : Z.
Variable xs : list Z.
Variable jl : list (Z * Z).
Variable B : N.
Fixpoint cnt0 (l : list (Z * N)) : N := match l with [] => 0 | (y, c) :: t => if y =? 0 then c else cnt0 t end.


Fixpoint genB (dp : nat) (jo : list Z) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) (st : list (Z * N)) : grT :=
match dp with O => GRT CULeaf [] (bumpJ st 99) | S d' =>
  if (B <=? cnt0 st)%N then GRT CULeaf [] (bumpJ st 98) else let st := bumpJ st 0 in
  let ss := coalesce_ss ss0 in
  let '(s1r, rs) := run_stopsU lin FUEL (NativeWorld.Exp.DrvJG2.stopT thr thrc xs jo) ss in
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) (code : Z) :=
    match r with
    | Some (s2, k2, g2) => let g := genB d' jo s2 k2 g2 (bumpJ st code) in GRT (mk (t_c g)) (t_arr g) (t_st g)
    | None => GRT (mk CULeaf) [] (bumpJ (bumpJ st (100 + code)) (2 ^ 38 + match lit_of (sr_get (ss_regs s1r) 1) with Some r => r | None => 0 end))
    end in
  match rs with
  | RS_stopped (SR_load (Some a) _) =>
    if Nat.eqb a A_END && cfg_ins_ok s1r (gbL (ss_facts s1r) gs) then genB d' jo (cfg_ins s1r) k gs (bumpJ st 50)
    else GRT CULeaf [] (bumpJ (bumpJ st 14) (2 ^ 32 + ss_pc s1r))
  | RS_stopped (SR_branch bc a b) =>
    let t1 := add_cond s1r (mkAC bc a b) in let t0 := add_cond s1r (mkAC (neg_bc bc) a b) in
    let side (jo' : list Z) (s : sstate) (st' : list (Z * N)) : grT :=
      if lin_unsat (ss_facts s) then GRT CULeaf [] (bumpJ (bumpJ st' 16) (2 ^ 35 + ss_pc s1r)) else genB d' jo' s k gs st' in
    let pair (jo' : list Z) (st' : list (Z * N)) : grT :=
      let g1 := side jo' t1 (bumpJ (bumpJ st' 20) (ss_pc s1r)) in let g0 := side jo' t0 (t_st g1) in
      GRT (CUBranch (t_c g1) (t_c g0)) (t_arr g1 ++ t_arr g0) (t_st g0) in
    match match jlook jl (ss_pc s1r) with
          | Some j => if j =? -1 then lit_of (sr_get (ss_regs s1r) 1) else Some j
          | None => None end with
    | Some j =>
      if existsb (Z.eqb j) jo then pair jo st else
      let '(s1', st1) := run_stopsU lin FUEL (NativeWorld.Exp.DrvJG2.stopT thr thrc xs (j :: jo)) ss in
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
            let r := genB d' jo J kJ gs1 (bumpJ (bumpJ (t_st g) 60) (2 ^ 37 + j)) in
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
        let g1 := genB d' jo (a2_zero s1 BC_EQ) k gs (bumpJ st 10) in let g0 := genB d' jo (a2_zero s1 BC_NE) k gs (t_st g1) in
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

(* avcodec_open2's field-default tests (both sides meet), and its callees joined at their return address *)
Definition JOPEN2 : list (Z * Z) :=
  [(0x9ebd4, 0x9ebf0); (0x9ebdc, 0x9ebf0); (0x9ebf8, 0x9ec84); (0x9ec10, 0x9ec84); (0x9ec30, 0x9ec84); (0x9ec58, 0x9ec84);
   (0x9ec88, 0x9ecd8); (0x9ec90, 0x9ecd8); (0x9eca8, 0x9ecd8); (0x9ece4, 0x9ed00); (0x9ecf0, 0x9ed00);
   (0x9ed10, 0x9ed28); (0x9ed18, 0x9ed28); (0x9ed90, 0x9edb4); (0x9ed98, 0x9edb4); (0x9eda0, 0x9edb4);
   (0x9eeec, 0x9ef08); (0x9ef34, 0x9ef50);
   (0x94d10, -1); (0x94d14, -1); (0x94d20, -1); (0x94d34, -1); (0x94d88, -1); (0x840dc, -1)].

End NativeWorldImage.
