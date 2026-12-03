From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.BigV.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvST.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWE2.
Require NativeWorld.Exp.DrvWG.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.VLDefs.
Require NativeWorld.Exp.VLU.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation fr_nxV := (@NativeWorld.Exp.DrvWG.fr_nxV native_image_ctx) (only parsing).
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation mcP_check := (@NativeWorld.Exp.DrvPDefs.mcP_check native_image_ctx) (only parsing).
Local Notation msV_check := (@NativeWorld.Exp.DrvWDefs.msV_check native_image_ctx) (only parsing).
Local Notation ms_nxV := (@NativeWorld.Exp.DrvWG.ms_nxV native_image_ctx) (only parsing).
Local Notation pm6_check := (@NativeWorld.Exp.Drv6Defs.pm6_check native_image_ctx) (only parsing).
Local Notation pmV_hints := (@NativeWorld.Exp.DrvWDefs.pmV_hints native_image_ctx) (only parsing).
Local Notation pm_nxV := (@NativeWorld.Exp.DrvWG.pm_nxV native_image_ctx) (only parsing).
Local Notation rn6_check := (@NativeWorld.Exp.Drv6Defs.rn6_check native_image_ctx) (only parsing).
Local Notation rnV_hints := (@NativeWorld.Exp.DrvWDefs.rnV_hints native_image_ctx) (only parsing).
Local Notation rn_nxV := (@NativeWorld.Exp.DrvWG.rn_nxV native_image_ctx) (only parsing).
Local Notation scan_preP := (@NativeWorld.Exp.DrvPDefs.scan_preP native_image_ctx) (only parsing).
Local Notation wpost := (@NativeWorld.Exp.Drv5Defs.wpost native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
(* DrvPG: computation only.  The generator genP, the failure explorer uexpQ (failures tagged by path) and the path
   replay walkQ for DrvPDefs.driveP_ok on VNULL's image (runf = VLU.run_stopsUV true): DrvWE2.uexpP / walkP and
   DrvWG.genWW with the scan spec mk_scP (one data extent [in, ENDL) of stream 0 over ext_enter_pl), scan_preP /
   scan_exitP, and the memcpy source addr_srcP. *)
(* DrvWE2: computation only.  DrvWE on DrvWG's driver (DrvWG.uexpWV) with each failure tagged by its path (one choice per node, reversed) and
   the node's input state, so a failing subtree can be re-checked alone (walkP replays a path). *)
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
From NativeWorld.Exp Require Import Drv6Defs Drv6S2 Drv6SDefs BigV.
From NativeWorld.Exp Require Import DrvUDefs.
From NativeWorld.Exp Require Import VLDefs DrvWDefs DrvWG.
From NativeWorld.Exp Require VLU DrvST.

From NativeWorld.Exp Require Import DrvWE2 DrvPDefs.
Import ListNotations.
Open Scope Z_scope.

Definition mk_scP (ss : sstate) (k : nat) : scspec :=
  let S0 := ext_enter_pl 0 ss in
  let AP := Nat.max (fresh S0) k in
  let rget i := nth i (ss_regs ss) (SLit 0) in
  let DATA := svl (rget 26%nat) in let ENDL := svl (rget 9%nat) in
  let I_regs := map (fun i => if (10 <=? i)%nat && (i <=? 16)%nat then SOff (AP + (i - 10)) 0 else rget i) (seq 0 32) in
  let I_ss := mkSST (ss_pc ss) I_regs (ss_fregs ss) (ss_mem ss) (ss_resv ss) (ss_facts ss) in
  let INV := BX (SX I_ss (ExtMem.XS [] [(([A_PIN], 0), ([AP], 0)); (ENDL, ([A_PIN; A_PN], 0)); (DATA, ([AP], 0)); (([AP], 9), ENDL)]))
                [XD ([A_PIN], 0) ENDL 0 ([A_PIN], 0)] [] [XN 0 ([A_PIN], 0) DATA ([AP], 0) NativeWorld.Exp.DrvST.PAT] (AP + 7) in
  SCS A_PIN INV (BMl ENDL ([AP], 0)) AP 6 100 [0x7cfbc; 0x7cfb0].
Definition mc_nxP (N : Z) (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match mcP_hints N s1 gs with Some m => let ci := mc6_ci s1 m in
    Some (wpost s1 (c_ra m) k memcpy_clob (gbL (ss_facts s1) gs) (ci_nq ci) (ci_qsz ci) (mc_chunks s1 ci), (k + KSTEP)%nat, gs) | None => None end.

Section d. Context {fx : FPState}.
Variable lin : bool.
Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Variable thr thrc : Z.
Variable N : Z.
Variable xs : list Z.
Variable d : nat.

Fixpoint uexpQ (dp : nat) (p : list nat) (ts : list targetU) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : list wfP :=
match dp with O => [WFP (VF 99%nat (ss_pc ss0) k []) p ss0 k gs] | S d' =>
  let ss := coalesce_ss ss0 in
  let '(s1, st) := run_stopsUV true FUEL (stopV thr thrc xs ts) ss in
  let pc := ss_pc s1 in let gb1 := gbL (ss_facts s1) gs in
  let F (b : bool) (code : nat) (info : list sv) := if b then [] else [WFP (VF code pc k info) p ss0 k gs] in
  let go (r : option (sstate * nat * list (nat * sv))) :=
    match r with Some (s2, k2, g2) => uexpQ d' (0%nat :: p) ts s2 k2 g2 | None => [] end in
  F (wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss)) 1%nat [] ++ F (anch_eqb (ss_facts ss) (ss_facts s1)) 2%nat [] ++
  F (forallb (fun p => sv_atoms_lt k (snd p)) gs) 30%nat [] ++
  match st with
  | RS_stopped (SR_branch bc a b) =>
    let st1 := add_cond s1 (mkAC bc a b) in let st0 := add_cond s1 (mkAC (neg_bc bc) a b) in
    (if inloop ts && lin_unsat (ss_facts st1) then [] else uexpQ d' (0%nat :: p) ts st1 k gs) ++
    (if inloop ts && lin_unsat (ss_facts st0) then [] else uexpQ d' (1%nat :: p) ts st0 k gs)
  | RS_running =>
    match ufind pc ts 0 with
    | Some i =>
      match nth_error ts i with
      | Some t =>
        let s := fst (ren_by_au (utgt_fixed t) (utgt_state t) (reord (utgt_state t) s1)) in
        let fz := tfzU (skipn (S i) ts) in
        match t with
        | TJU J kJ gsJ => F (gs_lt kJ gs) 17%nat [] ++ F (gs_eqb gs gsJ) 18%nat [] ++
            F (ss_covers3W (map fst gs ++ gs_offs gs ++ map fst (anchored_atoms (ss_facts J)) ++ fz) s J (reord J s1)) 19%nat [] ++
            F (NativeWorld.Exp.JoinDefs.anch_sub (anchored_atoms (ss_facts J)) (anchored_atoms (ss_facts s1))) 20%nat []
        | TLU P kI gsI m => F (gs_lt kI gs) 17%nat [] ++ F (gs_eqb gs gsI) 18%nat [] ++
            F (ss_covers3W (map fst gs ++ gs_offs gs ++ map fst (anchored_atoms (ss_facts P)) ++ fz) s P (reord P s1)) 19%nat [] ++
            F (NativeWorld.Exp.JoinDefs.anch_sub (anchored_atoms (ss_facts P)) (anchored_atoms (ss_facts s1))) 20%nat [] ++
            F (meas_decD (ss_facts s1) s m d) 21%nat []
        end
      | None => F false 16%nat []
      end
    | None =>
    if pc =? VL_SCAN then
      let sc := mk_scP s1 k in
      match scan_preP sc s1 k gb1 with
      | Some EX => concat (map (fun iL => let '(i, L) := iL in let L' := scan_exitP L in F (exit_ok s1 L') 23%nat [] ++ uexpQ d' (i :: p) ts (exit_stateU L') (Nat.max k (fresh L')) gs) (combine (seq 0 (length EX)) EX))
      | None => F false 22%nat []
      end
    else if pc =? PM_ENTRY then
      match pmV_hints N s1 k with
      | Some (pi, v, hi) => F (pm6_check N s1 pi v hi k gb1) 5%nat [sr_get (ss_regs s1) 12; SLit hi] ++ go (pm_nxV N s1 k gs)
      | None => F false 6%nat [sr_get (ss_regs s1) 12]
      end
    else if pc =? REA_PC then
      match rnV_hints N s1 k with
      | Some (ri, v, hi) => F (rn6_check N s1 ri hi k gb1) 10%nat [v; SLit hi] ++ go (rn_nxV N s1 k gs)
      | None => F false 11%nat [sr_get (ss_regs s1) 11]
      end
    else if pc =? FREE_PC then
      if fnull_check s1 then uexpQ d' (0%nat :: p) ts (fnull_state s1) k gs else
      match free_hints s1 k with
      | Some fi => F (free_check s1 fi k gb1) 7%nat [SOff (fi_kb fi) 0] ++ go (fr_nxV s1 k gs)
      | None => F false 8%nat [sr_get (ss_regs s1) 10]
      end
    else if pc =? MEMSET_PC then
      match msV_hints N s1 gs with
      | Some m => F (msV_check s1 gs m k) 12%nat [sr_get (ss_regs s1) 10; sr_get (ss_regs s1) 12] ++ go (ms_nxV N s1 k gs)
      | None => F false 13%nat [sr_get (ss_regs s1) 10; sr_get (ss_regs s1) 12]
      end
    else if pc =? MEMCPY_PC then
      if maybe0 s1 then uexpQ d' (0%nat :: p) ts (a2_zero s1 BC_EQ) k gs ++ uexpQ d' (1%nat :: p) ts (a2_zero s1 BC_NE) k gs
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then
        match lit_of (sr_get (ss_regs s1) 1) with
        | Some ra => F (memcpy0_check s1 ra k && regs_atoms_lt k (ss_fregs s1)) 31%nat [] ++ go (mc0_nxV s1 k gs)
        | None => F false 31%nat []
        end
      else
      match mcP_hints N s1 gs with
      | Some m => F (mcP_check s1 gs m k) 14%nat [sr_get (ss_regs s1) 10; sr_get (ss_regs s1) 11; sr_get (ss_regs s1) 12] ++ go (mc_nxP N s1 k gs)
      | None => F false 15%nat [sr_get (ss_regs s1) 10; sr_get (ss_regs s1) 11; sr_get (ss_regs s1) 12]
      end
    else F (leaf_chk k gs s1) 4%nat [sr_get (ss_regs s1) 10]
    end
  | RS_ecall => F false 28%nat [sr_get (ss_regs s1) 17]
  | RS_stopped _ => F false 29%nat []
  end
end.

(* the node states along a path (input state, k, gs, choice), root first *)
Fixpoint walkQ (path : list nat) (ts : list targetU) (ss0 : sstate) (k : nat) (gs : list (nat * sv))
  : list (sstate * nat * list (nat * sv)) :=
(ss0, k, gs) ::
match path with [] => [] | c :: path' =>
  let ss := coalesce_ss ss0 in
  let '(s1, st) := run_stopsUV true FUEL (stopV thr thrc xs ts) ss in
  let pc := ss_pc s1 in let gb1 := gbL (ss_facts s1) gs in
  let go (r : option (sstate * nat * list (nat * sv))) :=
    match r with Some (s2, k2, g2) => walkQ path' ts s2 k2 g2 | None => [] end in
  match st with
  | RS_stopped (SR_branch bc a b) =>
    if Nat.eqb c 0 then walkQ path' ts (add_cond s1 (mkAC bc a b)) k gs
    else walkQ path' ts (add_cond s1 (mkAC (neg_bc bc) a b)) k gs
  | RS_running =>
    if pc =? VL_SCAN then
      let sc := mk_scP s1 k in
      match scan_preP sc s1 k gb1 with
      | Some EX => match nth_error EX c with
          | Some L => let L' := scan_exitP L in walkQ path' ts (exit_stateU L') (Nat.max k (fresh L')) gs
          | None => [] end
      | None => []
      end
    else if pc =? PM_ENTRY then go (pm_nxV N s1 k gs)
    else if pc =? REA_PC then go (rn_nxV N s1 k gs)
    else if pc =? FREE_PC then
      if fnull_check s1 then walkQ path' ts (fnull_state s1) k gs else go (fr_nxV s1 k gs)
    else if pc =? MEMSET_PC then go (ms_nxV N s1 k gs)
    else if pc =? MEMCPY_PC then
      if maybe0 s1 then walkQ path' ts (a2_zero s1 (if Nat.eqb c 0 then BC_EQ else BC_NE)) k gs
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then go (mc0_nxV s1 k gs)
      else go (mc_nxP N s1 k gs)
    else []
  | _ => []
  end
end.
Fixpoint genP (dp : nat) (ts : list targetU) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : certU :=
match dp with O => CULeaf | S d' =>
  let '(s1, st) := run_stopsUV true FUEL (stopV thr thrc xs ts) (coalesce_ss ss0) in
  let pc := ss_pc s1 in
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) :=
    match r with Some (s2, k2, g2) => mk (genP d' ts s2 k2 g2) | None => mk CULeaf end in
  match st with
  | RS_stopped (SR_branch bc a b) =>
    let st1 := add_cond s1 (mkAC bc a b) in let st0 := add_cond s1 (mkAC (neg_bc bc) a b) in
    CUBranch (if inloop ts && lin_unsat (ss_facts st1) then CULeaf else genP d' ts st1 k gs)
             (if inloop ts && lin_unsat (ss_facts st0) then CULeaf else genP d' ts st0 k gs)
  | RS_running =>
    match ufind pc ts 0 with
    | Some i => match nth_error ts i with
                | Some t => CUGoto i (fst (ren_by_au (utgt_fixed t) (utgt_state t) (reord (utgt_state t) s1)))
                | None => CULeaf end
    | None =>
    if pc =? VL_SCAN then
      let sc := mk_scP s1 k in
      match scan_preP sc s1 k (gbL (ss_facts s1) gs) with
      | Some EX => CUScan sc (map (fun L => let L' := scan_exitP L in genP d' ts (exit_stateU L') (Nat.max k (fresh L')) gs) EX)
      | None => CUScan sc []
      end
    else if pc =? PM_ENTRY then nxt (pm_nxV N s1 k gs) CUPm
    else if pc =? REA_PC then nxt (rn_nxV N s1 k gs) CUReallocNull
    else if pc =? FREE_PC then
      if fnull_check s1 then CUFreeNull (genP d' ts (fnull_state s1) k gs) else nxt (fr_nxV s1 k gs) CUFree
    else if pc =? MEMSET_PC then nxt (ms_nxV N s1 k gs) CUMemset
    else if pc =? MEMCPY_PC then
      if maybe0 s1 then CUSplit0 (genP d' ts (a2_zero s1 BC_EQ) k gs) (genP d' ts (a2_zero s1 BC_NE) k gs)
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then nxt (mc0_nxV s1 k gs) CUMemcpy0
      else nxt (mc_nxP N s1 k gs) CUMemcpy
    else CULeaf
    end
  | _ => CULeaf
  end
end.

End d.

End NativeWorldImage.
