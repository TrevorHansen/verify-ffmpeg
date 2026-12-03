From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation pm_check := (@NativeWorld.Exp.DrvDefs.pm_check native_image_ctx) (only parsing).
Local Notation pm_hints := (@NativeWorld.Exp.DrvDefs.pm_hints native_image_ctx) (only parsing).
Local Notation run_stops := (@NativeWorld.Exp.DrvDefs.run_stops native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
(* The Drv2 checker with the harness's return address as a parameter (drive3_ok), and ANULL's harness entry as
   lib_pre_x states it (l_entry).
   - drive3_ok rp is Drv2Defs.drive2_ok with the leaf stop RET_PC replaced by rp; at the contract's entry rp is
     RA_LIB (0x7c18c), the return address lib_contract_x gives, not the driver's test value 0x10.
   - l_entry: sp = atom 0 with a LIB_STACK frame below it; ra = RA_LIB; tp literal; other registers atoms 0..31,
     FP registers atoms 100..131.  The image is split so that only the harness-written globals and errno are
     writable, and image chunks are kept only where the contract gives image bytes: read-only segments (outside the
     allocator's statics and its tables, which the allocator's MR gives back at calls), and the relro bytes the run
     reads (l_relro_rd: these must be listed in HX_hr).  default_cpu_flags / cpu_flags are atoms 40 / 41; c and
     av_log_level are parameters. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import FStep.
From NativeWorld.Lib.Reusable Require Import YL0g YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO0d.
From NativeWorld Require Import YH02.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmPre DrvDefs.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import Drv2Defs.
From Exp Require Import LeafIv.
Import ListNotations.
Open Scope Z_scope.

Definition STOPS3 (rp : Z) : list Z := [PM_ENTRY; FREE_PC; rp].

Section d. Context {fx : FPState}.
Variable rp : Z.
Variable leaf_chk : nat -> list (nat * Z) -> sstate -> bool.
Fixpoint drive3_ok (c : cert2) (ss0 : sstate) (k : nat) (gb : list (nat * Z)) : bool :=
let ss := coalesce_ss ss0 in
let '(s1, st) := run_stops FUEL (STOPS3 rp) ss in
wr_checkb (ss_facts ss) DKEEP gb (ss_mem ss) && anch_eqb (ss_facts ss) (ss_facts s1) &&
match st, c with
| RS_stopped (SR_branch bc a b), C2Branch t f =>
  drive3_ok t (add_cond s1 (mkAC bc a b)) k gb && drive3_ok f (add_cond s1 (mkAC (neg_bc bc) a b)) k gb
| RS_running, C2Leaf => leaf_chk k gb s1
| RS_running, C2Pm cs =>
  match pm_hints s1 k with
  | Some pi => pm_check s1 pi k gb && (pi_n pi <=? RES_N) &&
    drive3_ok cs (pm_some_state s1 pi k) (k + KSTEP) (((k + 17)%nat, pi_n pi) :: gb)
  | None => false
  end
| RS_running, C2Free c' =>
  match free_hints s1 k with
  | Some fi => free_check s1 fi k gb && drive3_ok c' (free_state s1 fi k) (k + KSTEP) (drop_gb (fi_kb fi) gb)
  | None => false
  end
| RS_running, C2FreeNull c' => fnull_check s1 && drive3_ok c' (fnull_state s1) k gb
| _, _ => false
end.
End d.

(* the entry *)
Definition L_ENTRY : Z := 0x7c2a0.            (* LLVMFuzzerTestOneInput = LIBPC *)
Definition L_TDEB_LO : Z := TDEB - 108.           (* debruijn32 - 108: the allocator's statics in .rodata start here *)
Definition L_ERRNO : Z := 0x210f9c.           (* errno_addr src0_msyms *)
Definition L_C : Z := 0x1d7478.               (* &ff_anull_decoder *)
Definition REPL_A : Z := 0x2316e8.            (* __malloc_replaced: posix_memalign's site needs it 0 *)
Definition l_img (lo hi : Z) : chunk := mkChunk lo (CImg (hi - lo)).
Definition l_ro (lo hi : Z) (cs : list chunk) : YP09.region := YP09.mkRegion None lo hi 0 0 cs.
Definition l_rw (lo hi : Z) (cs : list chunk) : YP09.region := YP09.mkRegion None lo hi lo hi cs.
Definition l_regs0 : list sv :=
  map (fun r => if Nat.eqb r 0 then SLit 0 else if Nat.eqb r 1 then SLit RA_LIB else if Nat.eqb r 2 then SOff 0 0
     else if Nat.eqb r 4 then SLit src0_tp else SOff r 0) (seq 0 32).
Definition l_stack : YP09.region := YP09.mkRegion (Some 0%nat) (-LIB_STACK) 0 (-LIB_STACK) 0 [].
Definition l_imem (c lvl : sv) : smem :=
  [l_ro 0x10000 0x7b000 [l_img 0x10000 L_TDEB_LO; l_img TDEB 0x7b000];
   l_ro 0x7b000 0x1ce000 [l_img 0x7b000 0x1ce000];
   l_ro 0x1ce000 0x1f1000 (map (fun q => l_img (fst q) (snd q)) l_relro_rd);
   l_ro 0x1f1000 0x1f1da0 [];
   l_rw 0x1f1da0 0x1f1da8 [mkChunk 0x1f1da0 (CVal 4 (SOff 40 0)); mkChunk 0x1f1da4 (CVal 4 (SOff 41 0))];
   l_ro 0x1f1da8 0x1f1dc0 [l_img 0x1f1db0 0x1f1db8];
   l_rw 0x1f1dc0 0x1f1dc4 [mkChunk 0x1f1dc0 (CVal 4 lvl)];
   l_ro 0x1f1dc4 0x202590 [l_img 0x1f1dc8 0x1f1dd0];
   l_rw 0x202590 0x2025a8 [mkChunk 0x202590 (CVal 8 c)];
   l_ro 0x2025a8 0x2031f0 [];
   l_rw 0x2031f0 0x2031f8 [];
   l_ro 0x2031f8 L_ERRNO [];
   l_rw L_ERRNO (L_ERRNO + 4) [];
   l_ro (L_ERRNO + 4) 0x232000 [l_img REPL_A (REPL_A + 4)]].
Definition l_facts0 : facts :=
  mkFacts [(0%nat, mkAF (CEIL_MIN + LIB_STACK) (2 ^ 47) 4); (11%nat, mkAF 0 1024 0); (10%nat, mkAF 4096 (2 ^ 47) 0)] [] [].
Definition l_entry (c lvl : sv) : sstate :=
  mkSST L_ENTRY l_regs0 (map (fun r => SOff (100 + r) 0) (seq 0 32)) (l_stack :: l_imem c lvl) None l_facts0.
Definition l_first : sstate := l_entry (SLit 0) (SOff 43 0).
Definition l_later : sstate := l_entry (SLit L_C) (SLit 0).

Definition L_SAVED : list Z := [2; 3; 4; 8; 9; 18; 19; 20; 21; 22; 23; 24; 25; 26; 27].
Definition leaf3 (k : nat) (gb : list (nat * Z)) (ss : sstate) : bool :=
  (ss_pc ss =? RA_LIB) && sv_eqb (sr_get (ss_regs ss) 10) (SLit 0) &&
  match ss_resv ss with None => true | Some _ => false end &&
  forallb (fun r => sv_eqb (sr_get (ss_regs ss) (Z_to_bv 5 r)) (nth (Z.to_nat r) l_regs0 (SLit 0))) L_SAVED.

(* the harness's globals at the leaf: c = &ff_anull_decoder and av_log_level = 0, read off the state's chunks *)
Fixpoint chunk_find (cs : list chunk) (off : Z) : option cval :=
  match cs with [] => None | c :: t => if c_off c =? off then Some (c_val c) else chunk_find t off end.
Fixpoint abs_chunk (rs : smem) (off : Z) : option cval :=
  match rs with
  | [] => None
  | r :: t => match r_base r with
              | None => match chunk_find (r_chunks r) off with Some v => Some v | None => abs_chunk t off end
              | Some _ => abs_chunk t off
              end
  end.
Definition L_CADDR : Z := 0x202590.
Definition L_LVL : Z := 0x1f1dc0.
Definition glob_chk (ss : sstate) : bool :=
  match abs_chunk (ss_mem ss) L_CADDR, abs_chunk (ss_mem ss) L_LVL with
  | Some (CVal w (SLit c)), Some (CVal w' (SLit l)) => N.eqb w 8 && (c =? L_C) && N.eqb w' 4 && (l =? 0)
  | _, _ => false
  end.
Definition leaf3g (k : nat) (gb : list (nat * Z)) (ss : sstate) : bool := leaf3 k gb ss && glob_chk ss.

End NativeWorldImage.
