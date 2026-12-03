From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlDefs.
Require NativeWorld.Exp.AvmzRun.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.AlNull.
Require NativeWorld.Exp.AlProof.
Require NativeWorld.Exp.AvPreAll.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YN07.
Require NativeWorld.Lib.Reusable.YN0a.
Require NativeWorld.Lib.Reusable.YN0b.
Require NativeWorld.Lib.Reusable.YN0g.
Require NativeWorld.Lib.Reusable.YN1d.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation Z_to_bv8_mod := (@NativeWorld.Lib.Reusable.YN07.Z_to_bv8_mod native_image_ctx) (only parsing).
Local Notation denp := (@NativeWorld.Exp.AlPre.denp native_image_ctx) (only parsing).
Local Notation regs_ok_init := (@NativeWorld.Lib.Reusable.YN07.regs_ok_init native_image_ctx) (only parsing).
Local Notation region_ok_intro7 := (@NativeWorld.Lib.Reusable.YN07.region_ok_intro native_image_ctx) (only parsing).
Local Notation fetch_avzend := (@NativeWorld.Exp.AvmzRun.fetch_avzend native_image_ctx) (only parsing).
Local Notation step_avzmset := (@NativeWorld.Exp.AvmzRun.step_avzmset native_image_ctx) (only parsing).
Local Notation U_off0 := (@NativeWorld.Lib.Reusable.YN07.U_off0 native_image_ctx) (only parsing).
Local Notation bytes_are := (@NativeWorld.Lib.Reusable.YN07.bytes_are native_image_ctx) (only parsing).
Local Notation chunk_ok_val := (@NativeWorld.Lib.Reusable.YN07.chunk_ok_val native_image_ctx) (only parsing).
Local Notation ew_EV := (@NativeWorld.Lib.Reusable.YN07.ew_EV native_image_ctx) (only parsing).
Local Notation nat_to_reg_ridx := (@NativeWorld.Lib.Reusable.YN07.nat_to_reg_ridx native_image_ctx) (only parsing).
Local Notation nth_regs_init := (@NativeWorld.Lib.Reusable.YN07.nth_regs_init native_image_ctx) (only parsing).
Local Notation region_ok_intro := (@NativeWorld.Lib.Reusable.YN0g.region_ok_intro native_image_ctx) (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation src0tbl_ok := (@NativeWorld.YH00.src0tbl_ok native_image_ctx) (only parsing).
Local Notation st_ok_mkst := (@NativeWorld.Lib.Reusable.YN1d.st_ok_mkst native_image_ctx) (only parsing).
(* The symbolic chains of the buffer release side, on the F-state engine (EngY):
   av_freep(a) (0x842c4): eight byte loads / stores on the cell, the pointer folded, tail jump to free;
   av_buffer_default_free(opaque, data) (0x9ba20): mv a0, a1; j av_free;
   av_buffer_unref(bufp) (0x9bb84), non-NULL ref whose buffer has refcount 1, free = av_buffer_default_free and
   flags_internal 0: entry to the av_freep call; from its return through amoadd.w to the indirect call of the
   buffer's free function; from that return to the tail jump into av_free.
   Computation only; soundness and the contracts are in Codec/Alloc/Fp.v and BufUn.v. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK1b YK15 YK0n YP0n YM06 YK0s YM02 YP0m YP0e YP09 YP02 YP0l YP0k YP06 YP03 YO0i YO0f YK1a YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YP04 YP0g.
From NativeWorld Require Import YH00.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YH03.
From NativeWorld Require Import YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d.
From NativeWorld.Lib.Reusable Require Import YN0b YN07 YN0a YN1d YN0g.
From ProofKit.Reusable Require YO0c.
From Exp Require Import Exp7.
From NativeWorld.Exp Require Import AlDefs AlProof AlNull AlPre PmPre. From NativeWorld.Exp Require Import AvPreAll.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
From NativeWorld.Exp Require Import AvmzRun.
From NativeWorld.Exp Require Import BaRun RsRun FrRun UnRun.
From Exp Require Import StepX EngAmo EngBr EngChunk EngY FoldBytes.
From Exp Require Import FnBaseH.
Open Scope Z_scope.

(* ---------- av_freep ---------- *)
Definition FP_ENTRY : Z := 0x842c4. Definition FP_JR : Z := 0x84344.
Definition FP_W_JR : bv 32 := 0x23430067%bv.     (* jr 564(t1) *)
Definition FP_I12 : bv 12 := 564%bv.
Definition FP_T1 : Z := 0x1bf340.
Definition aV := 200%nat.
Definition fp_cell : YP09.region := YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff aV 0))].
Definition fpG : facts := mkFacts [pf10; (aV, mkAF 4096 (2 ^ 47) 4)] [] [].
Definition fp0 : sstate := mkSST FP_ENTRY h_regs h_fregs [fp_cell] None fpG.
Definition fp_r1 := sym_run_toY src0segs src0tbl 200 FP_JR fp0.
Definition fp1f : sstate := fold_r 10 (fst fp_r1).
Definition fp1 (tgt : Z) : sstate := jp fp1f tgt.
Definition l_fp : list (reg * sv) := [(1%bv, SOff 1 0); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 9 0); (10%bv, SOff aV 0)].
Lemma fp_chain_ok : forall tgt,
  snd fp_r1 = RS_running /\ ss_pc fp1f = FP_JR /\ ss_resv fp1f = None /\ sr_get (ss_regs fp1f) 6 = SLit FP_T1 /\
  ss_fregs (fp1 tgt) = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs (fp1 tgt)) (fst p)) (snd p)) l_fp = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs (fp1 tgt)) (nat_to_reg i)) (SOff i 0)) callee_rest = true /\
  ss_mem (fp1 tgt) = [ru_cell'].
Proof. intros tgt. vm_compute. repeat (split; [reflexivity|]). reflexivity. Qed.
(* ---------- av_buffer_default_free ---------- *)
Definition DFE : Z := 0x9ba20.
Definition df0 : sstate := mkSST DFE h_regs h_fregs [] None (mkFacts [] [] []).
Definition df_r := sym_run_toY src0segs src0tbl 20 AVF df0.
Definition l_df : list (reg * sv) := [(1%bv, SOff 1 0); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 9 0); (10%bv, SOff 11 0)].
Lemma df_chain_ok :
  snd df_r = RS_running /\ ss_pc (fst df_r) = AVF /\ ss_resv (fst df_r) = None /\ ss_fregs (fst df_r) = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs (fst df_r)) (fst p)) (snd p)) l_df = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs (fst df_r)) (nat_to_reg i)) (SOff i 0)) callee_rest = true /\
  ss_mem (fst df_r) = [].
Proof. vm_compute. repeat (split; [reflexivity|]). reflexivity. Qed.
(* ---------- av_buffer_unref ---------- *)
Definition BU_ENTRY : Z := 0x9bb84. Definition BU_R1 : Z := 0x9bba8. Definition BU_CALL : Z := 0x9bbd0. Definition BU_R2 : Z := 0x9bbd4.
Definition aRf := 200%nat. Definition aBf := 201%nat.           (* (1): the AVBufferRef block, its buffer field *)
Definition bu1_stk (cs : list chunk) : YP09.region := YP09.mkRegion (Some 2%nat) (-32) 0 (-32) 0 cs.
Definition bu1_cs : list chunk := [mkChunk (-24) (CVal 8 (SOff 9 0)); mkChunk (-16) (CVal 8 (SOff 8 0)); mkChunk (-8) (CVal 8 (SOff 1 0))].
Definition bu1_cell : YP09.region := YP09.mkRegion (Some 10%nat) 0 8 0 0 [mkChunk 0 (CVal 8 (SOff aRf 0))].
Definition bu1_ref : YP09.region := YP09.mkRegion (Some aRf) 0 24 0 0 [mkChunk 0 (CVal 8 (SOff aBf 0))].
Definition bu1G : facts := mkFacts [spf; pf10; (aRf, mkAF 4096 (2 ^ 47) 4)] [] [].
Definition bu10 : sstate := mkSST BU_ENTRY h_regs h_fregs [bu1_stk []; bu1_cell; bu1_ref] None bu1G.
Definition bu_r1 := sym_run_toY src0segs src0tbl 200 FP_ENTRY bu10.
Definition l_bu1 : list (reg * sv) := [(1%bv, SLit BU_R1); (2%bv, SOff 2 (-32)); (8%bv, SOff aBf 0); (9%bv, SOff 9 0); (10%bv, SOff 10 0)].
Lemma bu1_chain_ok :
  snd bu_r1 = RS_running /\ ss_pc (fst bu_r1) = FP_ENTRY /\ ss_resv (fst bu_r1) = None /\ ss_fregs (fst bu_r1) = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs (fst bu_r1)) (fst p)) (snd p)) l_bu1 = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs (fst bu_r1)) (nat_to_reg i)) (SOff i 0)) callee_rest = true /\
  ss_mem (fst bu_r1) = [bu1_stk bu1_cs; bu1_cell; bu1_ref].
Proof. vm_compute. repeat (split; [reflexivity|]). reflexivity. Qed.
Definition aDt := 200%nat. Definition aOq := 201%nat.           (* (2): the data pointer and opaque of the AVBuffer (at s0) *)
Definition bu2_buf (rc : sv) : YP09.region := YP09.mkRegion (Some 8%nat) 0 48 0 48
  [mkChunk 0 (CVal 8 (SOff aDt 0)); mkChunk 16 (CVal 4 rc); mkChunk 24 (CVal 8 (SLit DFE)); mkChunk 32 (CVal 8 (SOff aOq 0)); mkChunk 44 (CVal 4 (SLit 0))].
Definition bu2G : facts := mkFacts [(8%nat, mkAF 4096 (2 ^ 47) 4)] [] [].
Definition bu20 : sstate := mkSST BU_R1 h_regs h_fregs [bu2_buf (SLit 1)] None bu2G.
Definition bu_r2 := sym_run_toY src0segs src0tbl 200 BU_CALL bu20.
Definition bu2 : sstate := jl (fst bu_r2) DFE BU_R2.
Definition l_bu2 : list (reg * sv) := [(1%bv, SLit BU_R2); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SLit 0); (10%bv, SOff aOq 0); (11%bv, SOff aDt 0)].
Lemma bu2_chain_ok :
  snd bu_r2 = RS_running /\ ss_pc (fst bu_r2) = BU_CALL /\ ss_resv (fst bu_r2) = None /\ sr_get (ss_regs (fst bu_r2)) 12 = SLit DFE /\
  ss_fregs bu2 = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs bu2) (fst p)) (snd p)) l_bu2 = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs bu2) (nat_to_reg i)) (SOff i 0)) callee_rest = true /\
  (exists cs, ss_mem bu2 = [YP09.mkRegion (Some 8%nat) 0 48 0 48 cs]).
Proof. vm_compute. repeat (split; [reflexivity|]). eexists. reflexivity. Qed.
Definition aS1r := 202%nat. Definition aS0r := 203%nat. Definition aRAr := 204%nat.   (* (3): the saved registers *)
Definition bu3_frame : YP09.region := YP09.mkRegion (Some 2%nat) 8 32 8 8
  [mkChunk 8 (CVal 8 (SOff aS1r 0)); mkChunk 16 (CVal 8 (SOff aS0r 0)); mkChunk 24 (CVal 8 (SOff aRAr 0))].
Definition bu30 : sstate := mkSST BU_R2 (sr_set h_regs 9 (SLit 0)) h_fregs [bu3_frame] None (mkFacts [spf] [] []).
Definition bu_r3 := sym_run_toY src0segs src0tbl 200 AVF bu30.
Definition l_bu3 : list (reg * sv) := [(1%bv, SOff aRAr 0); (2%bv, SOff 2 32); (8%bv, SOff aS0r 0); (9%bv, SOff aS1r 0); (10%bv, SOff 8 0)].
Lemma bu3_chain_ok :
  snd bu_r3 = RS_running /\ ss_pc (fst bu_r3) = AVF /\ ss_resv (fst bu_r3) = None /\ ss_fregs (fst bu_r3) = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs (fst bu_r3)) (fst p)) (snd p)) l_bu3 = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs (fst bu_r3)) (nat_to_reg i)) (SOff i 0)) callee_rest = true /\
  ss_mem (fst bu_r3) = [bu3_frame].
Proof. vm_compute. repeat (split; [reflexivity|]). reflexivity. Qed.
Section b. Context {fx : PropExec.FPState}.
Lemma fetch_fp_jr : fetch_word src0segs (Z_to_bv 64 FP_JR) = Some FP_W_JR.
Proof. unfold FP_W_JR. rewrite <- (Z_to_bv_bv_unsigned 32 (0x23430067%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
Lemma fetch_bu_call : fetch_word src0segs (Z_to_bv 64 BU_CALL) = Some RU_W_CALL.
Proof. unfold RU_W_CALL. rewrite <- (Z_to_bv_bv_unsigned 32 (0x000600e7%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
End b.
Lemma fp_d_jr : decode_any FP_W_JR = Some (Jalr 0 6 FP_I12, 4%Z). Proof. unfold FP_W_JR, FP_I12. vm_refl_bv. Qed.
Lemma fp_e : is_ecall FP_W_JR = false. Proof. vm_compute. reflexivity. Qed.
Lemma fp_v_jr : v_jalr (Z_to_bv 64 FP_T1) (bv_signed FP_I12) = Z_to_bv 64 (ms_free src0_msyms). Proof. apply bv_eq. vm_compute. reflexivity. Qed.
Lemma bu_v_call : v_jalr (Z_to_bv 64 DFE) (bv_signed (0%bv : bv 12)) = Z_to_bv 64 DFE /\ v_addi (Z_to_bv 64 BU_CALL) 4 = Z_to_bv 64 BU_R2.
Proof. split; apply bv_eq; vm_compute; reflexivity. Qed.

End NativeWorldImage.
