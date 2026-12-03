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
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation pmV_hints := (@NativeWorld.Exp.DrvWDefs.pmV_hints native_image_ctx) (only parsing).
Local Notation rnV_hints := (@NativeWorld.Exp.DrvWDefs.rnV_hints native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation wpost := (@NativeWorld.Exp.Drv5Defs.wpost native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJG.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJG: computation only (untrusted).  A join generator for VNULL's large-input pre-open tree, on VNULL's image,
   over DrvWDefs' site handling (pmV/rnV/msV/mcV hints, run_stopsU, stopV) from CfgDefs.c_entry (payload size atom 50
   in [1025, 2 ^ 28], end atom 60, the config view inserted on demand as in CfgRun and dropped at every running stop).
   - Joins as in JoinGen.gen3, but producing certU: at an undecided branch whose pc has a join pc j (the table jl),
     both sides are generated with j as the join target; the arrivals at j (state, k, gs) get placeholder gotos; they
     must agree on gs (k may differ: driveW's goto needs only gs_lt), are put in the first arrival's region order
     (reord), anti-unified (JoinAU.au_many, fresh atoms from the largest k; the entry must carry in + size = end as a condition too, see
     DrvJEnt), every arrival is checked with
     DrvWDefs.gotoW_ok, and the placeholders are filled: CUJoin J kJ gs sub rest, rest generated once from J.  If the
     arrivals disagree or a check fails the branch is generated again without the join.  No scope opens inside a sub.
   - A side whose facts LinFM refutes (lin_unsat) becomes a leaf (counted, code 16).
   - The config-view insertion is not a certificate node (driveW has no such case; see DrvJ1's header).
   Statistics are threaded as (code, count): 1 return, 2 loop head, 3 other xs stop, 4 pm, 5 free, 6 free(NULL),
   7 realloc(NULL), 8 memset, 9 memcpy, 10 split0, 11 memcpy0, 13 ecall, 14 other stop (and 2^32 + pc for a config load refused, 2^33 + pc otherwise), 16 lin_unsat leaf,
   17 other pc (and 2^34 + pc), 20 branch (and the branch's pc, counted), 50 config view inserted, 60 join made, 61 join refused (gs), 62 join refused (AU / covers),
   63 no arrivals, 99 depth, 10x site hints missing. *)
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
Import ListNotations.
Open Scope Z_scope.

Fixpoint bumpJ (l : list (Z * N)) (x : Z) : list (Z * N) :=
  match l with [] => [(x, 1%N)] | (y, c) :: t => if y =? x then (y, N.succ c) :: t else (y, c) :: bumpJ t x end.
Definition PH : nat := 999999.
Definition arrJ := (sstate * nat * list (nat * sv))%type.
Record grJ := GRJ { g_c : certU; g_arr : list arrJ; g_st : list (Z * N) }.

Fixpoint fillJ (c : certU) (sigs : list ren) : certU * list ren :=
match c with
| CUGoto i _ => if Nat.eqb i PH then match sigs with s :: t => (CUGoto 0 s, t) | [] => (c, []) end else (c, sigs)
| CUBranch t e => let '(t', s1) := fillJ t sigs in let '(e', s2) := fillJ e s1 in (CUBranch t' e', s2)
| CUSplit0 t e => let '(t', s1) := fillJ t sigs in let '(e', s2) := fillJ e s1 in (CUSplit0 t' e', s2)
| CUPm s => let '(s', r) := fillJ s sigs in (CUPm s', r)
| CUFree s => let '(s', r) := fillJ s sigs in (CUFree s', r)
| CUFreeNull s => let '(s', r) := fillJ s sigs in (CUFreeNull s', r)
| CUReallocNull s => let '(s', r) := fillJ s sigs in (CUReallocNull s', r)
| CUMemset s => let '(s', r) := fillJ s sigs in (CUMemset s', r)
| CUMemcpy s => let '(s', r) := fillJ s sigs in (CUMemcpy s', r)
| CUMemcpy0 s => let '(s', r) := fillJ s sigs in (CUMemcpy0 s', r)
| _ => (c, sigs)
end.

Definition is_brJ (st : run_status) : bool := match st with RS_stopped (SR_branch _ _ _) => true | _ => false end.
Definition maybe0J (s1 : sstate) : bool :=
  match rng6 (ss_facts s1) (sr_get (ss_regs s1) 12) with Some (l, h) => (l <=? 0) && (0 <? h) | None => false end.
Fixpoint jlook (l : list (Z * Z)) (pc : Z) : option Z :=
  match l with [] => None | (a, b) :: t => if a =? pc then Some b else jlook t pc end.
Definition fixedJ (L : sstate) (gs : list (nat * sv)) : list nat :=
  map fst gs ++ gs_offs gs ++ map fst (anchored_atoms (ss_facts L)).

(* the join state without aliases: LoopCov.alias_cov decides an alias only syntactically or by decide_cond2, which
   does not read aliases, so CfgDefs' alias in + size |-> SOff 60 0 is never covered, even by its own arrivals *)
Definition noalias (J : sstate) : sstate :=
  mkSST (ss_pc J) (ss_regs J) (ss_fregs J) (ss_mem J) (ss_resv J) (mkFacts (f_atoms (ss_facts J)) (f_conds (ss_facts J)) []).

Section g. Context {fx : FPState}.
Variable lin : bool.
Variable thr thrc : Z.
Variable NJ : Z.
Variable xs : list Z.
Variable jl : list (Z * Z).

Definition pm_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match pmV_hints NJ s1 k with Some (pi, v, hi) => Some (pm_some_state s1 pi k, (k + KSTEP)%nat, ((k + 17)%nat, v) :: gs) | None => None end.
Definition rn_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match rnV_hints NJ s1 k with Some (ri, v, hi) => Some (rn_state s1 ri k, (k + KSTEP)%nat, ((k + 4)%nat, v) :: gs) | None => None end.
Definition fr_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match free_hints s1 k with Some fi => Some (free_state s1 fi k, (k + KSTEP)%nat, drop_gs (fi_kb fi) gs) | None => None end.
Definition ms_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match msV_hints NJ s1 gs with Some m => let mi := ms6_mi s1 gs m in
    Some (wpost s1 (m_ra m) k memset_clob (gbL (ss_facts s1) gs) (mi_nq mi) (mi_qsz mi) (ms_chunks s1 mi), (k + KSTEP)%nat, gs) | None => None end.
Definition mc_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match mcV_hints NJ s1 gs with Some m => let ci := mc6_ci s1 m in
    Some (wpost s1 (c_ra m) k memcpy_clob (gbL (ss_facts s1) gs) (ci_nq ci) (ci_qsz ci) (mc_chunks s1 ci), (k + KSTEP)%nat, gs) | None => None end.
Definition mc0_nxJ (s1 : sstate) (k : nat) (gs : list (nat * sv)) :=
  match lit_of (sr_get (ss_regs s1) 1) with Some ra => Some (mc0_state s1 ra k, (k + KSTEP)%nat, gs) | None => None end.

Definition stopJ (jo : option Z) : sstate -> bool :=
  stopV thr thrc (xs ++ match jo with Some j => [j] | None => [] end) [].

Fixpoint genJ (dp : nat) (jo : option Z) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) (st : list (Z * N)) : grJ :=
match dp with O => GRJ CULeaf [] (bumpJ st 99) | S d' =>
  let ss := coalesce_ss ss0 in
  let '(s1r, rs) := run_stopsU lin FUEL (stopJ jo) ss in
  let nxt (r : option (sstate * nat * list (nat * sv))) (mk : certU -> certU) (code : Z) :=
    match r with
    | Some (s2, k2, g2) => let g := genJ d' jo s2 k2 g2 (bumpJ st code) in GRJ (mk (g_c g)) (g_arr g) (g_st g)
    | None => GRJ (mk CULeaf) [] (bumpJ st (100 + code))
    end in
  match rs with
  | RS_stopped (SR_load (Some a) _) =>
    if Nat.eqb a A_END && cfg_ins_ok s1r (gbL (ss_facts s1r) gs) then genJ d' jo (cfg_ins s1r) k gs (bumpJ st 50)
    else GRJ CULeaf [] (bumpJ (bumpJ st 14) (2 ^ 32 + ss_pc s1r))
  | RS_stopped (SR_branch bc a b) =>
    let t1 := add_cond s1r (mkAC bc a b) in let t0 := add_cond s1r (mkAC (neg_bc bc) a b) in
    let side (jo' : option Z) (s : sstate) (st' : list (Z * N)) : grJ :=
      if lin_unsat (ss_facts s) then GRJ CULeaf [] (bumpJ st' 16) else genJ d' jo' s k gs st' in
    let pair (jo' : option Z) (st' : list (Z * N)) : grJ :=
      let g1 := side jo' t1 (bumpJ (bumpJ st' 20) (ss_pc s1r)) in let g0 := side jo' t0 (g_st g1) in
      GRJ (CUBranch (g_c g1) (g_c g0)) (g_arr g1 ++ g_arr g0) (g_st g0) in
    let plain := fun _ : unit => pair jo st in
    match jo, jlook jl (ss_pc s1r) with
    | None, Some j =>
      let '(s1', st1) := run_stopsU lin FUEL (stopJ (Some j)) ss in
      if negb ((ss_pc s1' =? ss_pc s1r) && is_brJ st1) then plain tt else
      let g := pair (Some j) st in
      match g_arr g with
      | [] => GRJ (g_c g) [] (bumpJ (g_st g) 63)
      | (L1, _, gs1) :: _ =>
        if negb (forallb (fun x => let '(_, _, g') := x in gs_eqb g' gs1) (g_arr g)) then pair None (bumpJ st 61) else
        let nx := S (fold_left (fun m x => let '(_, k', _) := x in Nat.max m k') (g_arr g) k) in
        let Ls := map (fun x => let '(L, _, _) := x in reord L1 L) (g_arr g) in
        match JoinAU.au_many nx L1 [[]] (tl Ls) with
        | Some (J0, sigs, kJ) => let J := J0 in
          if forallb (fun p => gotoW_ok (fst p) J (snd p) gs1 []) (combine sigs Ls) then
            let sub := fst (fillJ (g_c g) sigs) in
            let r := genJ d' None J kJ gs1 (bumpJ (g_st g) 60) in
            GRJ (CUJoin J kJ gs1 sub (g_c r)) (g_arr r) (g_st r)
          else pair None (bumpJ st 62)
        | None => pair None (bumpJ st 62)
        end
      end
    | _, _ => plain tt
    end
  | RS_running =>
    let s1 := cfg_drop s1r in let pc := ss_pc s1 in
    if match jo with Some j => pc =? j | None => false end then GRJ (CUGoto PH []) [(s1, k, gs)] st
    else if pc =? RET_PC then GRJ CULeaf [] (bumpJ st 1)
    else if existsb (Z.eqb pc) xs then GRJ CULeaf [] (bumpJ st (if pc =? 0x7cf2c then 2 else 3))
    else if pc =? PM_ENTRY then nxt (pm_nxJ s1 k gs) CUPm 4
    else if pc =? REA_PC then nxt (rn_nxJ s1 k gs) CUReallocNull 7
    else if pc =? FREE_PC then
      if fnull_check s1 then nxt (Some (fnull_state s1, k, gs)) CUFreeNull 6 else nxt (fr_nxJ s1 k gs) CUFree 5
    else if pc =? MEMSET_PC then nxt (ms_nxJ s1 k gs) CUMemset 8
    else if pc =? MEMCPY_PC then
      if maybe0J s1 then
        let g1 := genJ d' jo (a2_zero s1 BC_EQ) k gs (bumpJ st 10) in let g0 := genJ d' jo (a2_zero s1 BC_NE) k gs (g_st g1) in
        GRJ (CUSplit0 (g_c g1) (g_c g0)) (g_arr g1 ++ g_arr g0) (g_st g0)
      else if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then nxt (mc0_nxJ s1 k gs) CUMemcpy0 11
      else nxt (mc_nxJ s1 k gs) CUMemcpy 9
    else GRJ CULeaf [] (bumpJ (bumpJ st 17) (2 ^ 34 + pc))
  | RS_ecall => GRJ CULeaf [] (bumpJ st 13)
  | RS_stopped _ => GRJ CULeaf [] (bumpJ (bumpJ st 14) (2 ^ 33 + ss_pc s1r))
  end
end.
End g.

(* nodes, and the leaves of the same tree without joins (a goto stands for every leaf of its join's rest) *)
Local Open Scope N_scope.
Fixpoint nodesJ (c : certU) : N :=
match c with
| CULeaf | CUGoto _ _ => 1
| CUBranch t f | CUSplit0 t f => 1 + nodesJ t + nodesJ f
| CUJoin _ _ _ s r => nodesJ s + nodesJ r
| CUPm s | CUFree s | CUFreeNull s | CUReallocNull s | CUMemset s | CUMemcpy s | CUMemcpy0 s | CULoop _ _ s => 1 + nodesJ s
| CUScan _ cs => 1 + fold_left (fun a x => (a + nodesJ x)%N) cs 0%N
end.
Fixpoint leavesJ (c : certU) : N :=
match c with
| CULeaf => 1
| CUGoto _ _ => 0
| CUBranch t f | CUSplit0 t f => leavesJ t + leavesJ f
| CUJoin _ _ _ s r => leavesJ s + leavesJ r
| CUPm s | CUFree s | CUFreeNull s | CUReallocNull s | CUMemset s | CUMemcpy s | CUMemcpy0 s | CULoop _ _ s => leavesJ s
| CUScan _ cs => fold_left (fun a x => (a + leavesJ x)%N) cs 0%N
end.
Fixpoint pathsJ (gs : list N) (c : certU) : N :=
match c with
| CULeaf => 1
| CUGoto i _ => nth i gs 0
| CUBranch t f | CUSplit0 t f => pathsJ gs t + pathsJ gs f
| CUJoin _ _ _ s r => pathsJ (pathsJ gs r :: gs) s
| CUPm s | CUFree s | CUFreeNull s | CUReallocNull s | CUMemset s | CUMemcpy s | CUMemcpy0 s | CULoop _ _ s => pathsJ gs s
| CUScan _ cs => fold_left (fun a x => (a + pathsJ gs x)%N) cs 0%N
end.
Fixpoint joinsJ (c : certU) : N :=
match c with
| CUBranch t f | CUSplit0 t f => joinsJ t + joinsJ f
| CUJoin _ _ _ s r => 1 + joinsJ s + joinsJ r
| CUPm s | CUFree s | CUFreeNull s | CUReallocNull s | CUMemset s | CUMemcpy s | CUMemcpy0 s | CULoop _ _ s => joinsJ s
| _ => 0
end.

Local Open Scope Z_scope.
(* the harness's own branches with a post-dominator in JoinTab (LLVMFuzzerTestOneInput is [0x7c2a0, 0x7d584)) *)
Definition HSPLITS : list Z :=
  [0x7c6f0; 0x7c71c; 0x7c734; 0x7c754; 0x7c760; 0x7c774; 0x7c790; 0x7cb00; 0x7cb10; 0x7cb18; 0x7cbf4; 0x7ccd4;
   0x7cd34; 0x7cd4c; 0x7cd64; 0x7cd7c; 0x7cd98; 0x7cdb4; 0x7ce08; 0x7ce10; 0x7ce2c; 0x7ce40; 0x7ce74;
   0x7c6e4; 0x7c5d0; 0x7c628; 0x7c6a0; 0x7c7a4; 0x7c7f0; 0x7c840; 0x7c870; 0x7c8bc; 0x7c900; 0x7c93c; 0x7c9b4;
   0x7ca24; 0x7ca64; 0x7cadc; 0x7c584; 0x7c588; 0x7c550].
(* hand-placed joins: the cpu-flags test (av_get_cpu_flags inlined in the sub) and av_image_check_size's tests on
   the config's width/height, joined after the harness zeroes ctx->width (0x7ce78) *)
Definition JEXTRA : list (Z * Z) :=
  [(0x7c2ec, 0x7c2f8); (0x94c50, 0x7ce7c); (0x94c54, 0x7ce7c); (0x94c60, 0x7ce7c); (0x94c7c, 0x7ce7c);
   (0x94d10, 0x7ce7c); (0x94d14, 0x7ce7c); (0x94d20, 0x7ce7c); (0x94d34, 0x7ce7c); (0x94d88, 0x7ce7c); (0x7ce74, 0x7ce7c)].
Definition jl_of (l : list Z) : list (Z * Z) :=
  JEXTRA ++ flat_map (fun pc => match JoinTab.zfind JoinTab.jtab pc with Some j => [(pc, j)] | None => [] end) l.

End NativeWorldImage.
