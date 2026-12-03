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
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.WireEnt.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation cfg_ins_ok := (@NativeWorld.Exp.CfgDefs.cfg_ins_ok native_image_ctx) (only parsing).
Local Notation fin := (@NativeWorld.Lib.Reusable.YN3b.fin native_image_ctx) (only parsing).
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation mc6_check := (@NativeWorld.Exp.Drv6Defs.mc6_check native_image_ctx) (only parsing).
Local Notation ms6_check := (@NativeWorld.Exp.Drv6Defs.ms6_check native_image_ctx) (only parsing).
Local Notation pm6_check := (@NativeWorld.Exp.Drv6Defs.pm6_check native_image_ctx) (only parsing).
Local Notation pm6_hints := (@NativeWorld.Exp.Drv6Defs.pm6_hints native_image_ctx) (only parsing).
Local Notation rn6_check := (@NativeWorld.Exp.Drv6Defs.rn6_check native_image_ctx) (only parsing).
Local Notation rn6_hints := (@NativeWorld.Exp.Drv6Defs.rn6_hints native_image_ctx) (only parsing).
Local Notation stepU := (@NativeWorld.Exp.DrvUDefs.stepU native_image_ctx) (only parsing).
Local Notation wpost := (@NativeWorld.Exp.Drv5Defs.wpost native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from CfgRun.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* Computation only: the large-input path from CfgDefs.c_entry (symbolic size, atom 50 in [1025, 2 ^ 28]) under Drv6's
   site handling (symbolic sizes) with stepU (sym_stepY, or sym_stepL when LINF), depth first, every branch split both
   ways, to the packet-loop head 0x7cf2c or a return.  A load at SOff 60 c with no region inserts the config view
   (cfg_ins, when cfg_ins_ok); the view is dropped (cfg_drop) at every site and leaf. *)
From Stdlib Require Import ZArith NArith List Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YK14 YO0i YO0f YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d FStep YN3v.
From NativeWorld.Lib.Reusable Require Import YL0g YL0o.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmPre PmGlue PmSiteA PmSiteB AlPre.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs DrvGen.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs DrvRDefs.
From Exp Require Import EngY.
From NativeWorld.Exp Require Import WireEnt Mset1 Drv5Defs Drv6Defs Drv6S2 Drv6SDefs DrvUDefs CfgDefs.
Import ListNotations.
Open Scope Z_scope.
#[local] Existing Instance PropExec.fx0.
Set Printing Width 250.

Definition NMAX : Z := 2 ^ 28 + 64.
Definition HEAD : Z := 0x7cf2c.
Definition LINF : bool := false.
Fixpoint runC (fuel : nat) (ss : sstate) (n : N) : sstate * run_status * N :=
match fuel with
| O => (ss, RS_running, n)
| S f => if stop5 64 ss || (ss_pc ss =? HEAD) then (ss, RS_running, n) else
  match stepU LINF ss with
  | SRun ss' => runC f ss' (N.succ n)
  | SEcall ss' => (ss', RS_ecall, n)
  | SStop why => (ss, RS_stopped why, n)
  end
end.

Record sev := mkE { e_kind : Z; e_ra : Z; e_t1 : sv; e_t2 : sv; e_ok : bool }.
Inductive endv := EndInf | EndRet (a0 : sv) | EndHead | EndStop (pc : Z) (why : stop_reason) | EndEcall (pc : Z) | EndOther (pc : Z)
| EndBad (kind : Z) (ra : Z) | EndSite (e : sev).
Record wn := mkW { w_ss : sstate; w_k : nat; w_gs : list (nat * sv) }.
Definition ra_of (s : sstate) : Z := match sr_get (ss_regs s) 1 with SLit z => z | _ => -1 end.
Definition insert_ev (e : sev) (l : list sev) : list sev :=
if existsb (fun x => (e_kind x =? e_kind e) && (e_ra x =? e_ra e) && Bool.eqb (e_ok x) (e_ok e)) l then l else e :: l.
Fixpoint bump (l : list (Z * N)) (x : Z) : list (Z * N) :=
  match l with [] => [(x, 1%N)] | (y, c) :: t => if y =? x then (y, N.succ c) :: t else (y, c) :: bump t x end.

(* segments, steps, branch pcs with split counts, distinct site events, path ends, config-view insertions, work left *)
Fixpoint lexp (budget : nat) (work : list wn) (seg steps : N) (brs : list (Z * N)) (evs : list sev) (ends : list endv) (nins : N)
  : N * N * list (Z * N) * list sev * list endv * N * list wn :=
match budget with
| O => (seg, steps, brs, evs, ends, nins, work)
| S b =>
  match work with
  | [] => (seg, steps, brs, evs, ends, nins, [])
  | w :: rest =>
    let k := w_k w in let gs := w_gs w in let ss := coalesce_ss (w_ss w) in
    let '(s1r, st, n) := runC 400000 ss 0 in
    let seg' := N.succ seg in let steps' := (steps + n)%N in
    let G := ss_facts s1r in let gb := gbL G gs in
    let fin e := lexp b rest seg' steps' brs evs (e :: ends) nins in
    let cont w' e := lexp b (w' :: rest) seg' steps' brs (insert_ev e evs) ends nins in
    let failv e := lexp b rest seg' steps' brs (insert_ev e evs) (EndSite e :: ends) nins in
    if infeasible_last (ss_facts ss) then fin EndInf else
    if negb (wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss)) then fin (EndBad 0 (ss_pc ss)) else
    match st with
    | RS_running =>
      let s1 := cfg_drop s1r in
      let pc := ss_pc s1 in let ra := ra_of s1 in
      if pc =? HEAD then fin EndHead
      else if pc =? RET_PC then fin (EndRet (sr_get (ss_regs s1) 10))
      else if pc =? PM_ENTRY then
        match pm6_hints s1 k with
        | Some (pi, v, hi) =>
          let e := mkE 1 ra v (SLit hi) (pm6_check NMAX s1 pi v hi k gb) in
          if e_ok e then cont (mkW (pm_some_state s1 pi k) (k + KSTEP) (((k + 17)%nat, v) :: gs)) e else failv e
        | None => failv (mkE 1 ra (sr_get (ss_regs s1) 12) (SLit 0) false)
        end
      else if pc =? REA_PC then
        match rn6_hints s1 k with
        | Some (ri, v, hi) =>
          let e := mkE 2 ra v (SLit hi) (rn6_check NMAX s1 ri hi k gb) in
          if e_ok e then cont (mkW (rn_state s1 ri k) (k + KSTEP) (((k + 4)%nat, v) :: gs)) e else failv e
        | None => failv (mkE 2 ra (sr_get (ss_regs s1) 11) (SLit 0) false)
        end
      else if pc =? MEMSET_PC then
        let e0 := mkE 3 ra (sr_get (ss_regs s1) 10) (sr_get (ss_regs s1) 12) in
        match ms6_hints s1 gs with
        | Some m => let mi := ms6_mi s1 gs m in
          if ms6_check s1 gs m k
          then cont (mkW (wpost s1 (m_ra m) k memset_clob gb (mi_nq mi) (mi_qsz mi) (ms_chunks s1 mi)) (k + KSTEP) gs) (e0 true)
          else failv (e0 false)
        | None => failv (e0 false)
        end
      else if pc =? MEMCPY_PC then
        let e0 := mkE 4 ra (sr_get (ss_regs s1) 11) (sr_get (ss_regs s1) 12) in
        let len := sr_get (ss_regs s1) 12 in
        if match rng6 G len with Some (l, h) => (l =? 0) && (0 <? h) | None => false end then
          let s0 := add_cond s1 (mkAC Instr.BC_EQ len (SLit 0)) in
          let ok0 := memcpy0_check s0 ra k && is_zero_rng (rng6 (ss_facts s0) (sr_get (ss_regs s0) 12)) in
          let w0 := if ok0 then mkW (mc0_state s0 ra k) (k + KSTEP) gs else mkW s0 k gs in
          lexp b (w0 :: mkW (add_cond s1 (mkAC Instr.BC_NE len (SLit 0))) k gs :: rest) seg' steps'
            brs (insert_ev (mkE 6 ra len (SLit 0) ok0) evs) ends nins
        else
        match mc6_hints s1 gs with
        | Some m => let ci := mc6_ci s1 m in
          if mc6_check s1 gs m k
          then cont (mkW (wpost s1 (c_ra m) k memcpy_clob gb (ci_nq ci) (ci_qsz ci) (mc_chunks s1 ci)) (k + KSTEP) gs) (e0 true)
          else failv (e0 false)
        | None => failv (e0 false)
        end
      else if pc =? FREE_PC then
        if fnull_check s1 then lexp b (mkW (fnull_state s1) k gs :: rest) seg' steps' brs evs ends nins else
        match free_hints s1 k with
        | Some fi => let e := mkE 5 ra (SOff (fi_kb fi) 0) (SLit 0) (free_check s1 fi k gb) in
          if e_ok e then cont (mkW (free_state s1 fi k) (k + KSTEP) (drop_gs (fi_kb fi) gs)) e else failv e
        | None => failv (mkE 5 ra (sr_get (ss_regs s1) 10) (SLit 0) false)
        end
      else fin (EndOther pc)
    | RS_ecall => fin (EndEcall (ss_pc s1r))
    | RS_stopped (SR_branch c x y) =>
      let pc := ss_pc s1r in
      lexp b (mkW (add_cond s1r (mkAC c x y)) k gs :: mkW (add_cond s1r (mkAC (neg_bc c) x y)) k gs :: rest) seg' steps'
        (bump brs pc) evs ends nins
    | RS_stopped (SR_load (Some a) o) =>
      if Nat.eqb a A_END && cfg_ins_ok s1r gb then lexp b (mkW (cfg_ins s1r) k gs :: rest) seg' steps' brs evs ends (N.succ nins)
      else fin (EndStop (ss_pc s1r) (SR_load (Some a) o))
    | RS_stopped why => fin (EndStop (ss_pc s1r) why)
    end
  end
end.

End NativeWorldImage.
