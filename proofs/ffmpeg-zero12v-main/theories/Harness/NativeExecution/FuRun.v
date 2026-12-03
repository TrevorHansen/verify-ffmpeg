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
(* The symbolic chains of the NULL paths of the release functions and of av_frame_unref (F-state engine).
   Computation only; soundness is in Codec/Alloc/FuKit.v and Fu.v. *)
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
From NativeWorld.Exp Require Import BaRun RsRun FrRun UnRun FpRun.
From Exp Require Import StepX EngAmo EngBr EngChunk EngY FoldBytes.
From Exp Require Import FnBaseH.
Open Scope Z_scope.

Definition rest2 : list nat := [3; 4; 20; 21; 22; 23; 24; 25; 26; 27]%nat.
(* what a fragment's end state is checked against: pc, no reservation, F registers untouched, the listed registers,
   the untouched callee-saved registers, and the memory description *)
Definition fok (ss : sstate) (st : run_status) (pc : Z) (l : list (reg * sv)) (rest : list nat) (M : smem) : Prop :=
  st = RS_running /\ ss_pc ss = pc /\ ss_resv ss = None /\ ss_fregs ss = h_fregs /\
  forallb (fun p => sv_eqb (sr_get (ss_regs ss) (fst p)) (snd p)) l = true /\
  forallb (fun i => sv_eqb (sr_get (ss_regs ss) (nat_to_reg i)) (SOff i 0)) rest = true /\
  ss_mem ss = M.
Ltac fok_tac := vm_compute; repeat (split; [reflexivity|]); reflexivity.
Definition stkr (n : Z) (cs : list chunk) : YP09.region := YP09.mkRegion (Some 2%nat) (-n) 0 (-n) 0 cs.
Definition keep5 : list (reg * sv) := [(1%bv, SOff 1 0); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 9 0); (18%bv, SOff 18 0); (19%bv, SOff 19 0)].
(* av_freep(a), *a = NULL *)
Definition fz_cell (cs : list chunk) : YP09.region := YP09.mkRegion (Some 10%nat) 0 8 0 8 cs.
Definition fz0 : sstate := mkSST FP_ENTRY h_regs h_fregs [fz_cell [mkChunk 0 (CVal 8 (SLit 0))]] None (mkFacts [pf10] [] []).
Definition fz_r := sym_run_toY src0segs src0tbl 200 FP_JR fz0.

Definition FP_T1v : Z := FP_T1.
Lemma fz_ok : fok (fst fz_r) (snd fz_r) FP_JR ((6%bv, SLit FP_T1) :: (10%bv, SLit 0) :: keep5) rest2 [fz_cell (map (fun o => mkChunk o (CVal 1 (SLit 0))) [3; 2; 1; 0; 7; 6; 5; 4])].
Proof. fok_tac. Qed.
(* av_buffer_unref(a), *a = NULL: to the ret *)
Definition BUN_RET : Z := 0x9bc00.
Definition ro_cell8 (b : nat) (o : Z) (v : sv) : YP09.region := YP09.mkRegion (Some b) o (o + 8) o o [mkChunk o (CVal 8 v)].
Definition bn0 : sstate := mkSST BU_ENTRY h_regs h_fregs [stkr 32 []; ro_cell8 10 0 (SLit 0)] None (mkFacts [spf; pf10] [] []).
Definition bn_r := sym_run_toY src0segs src0tbl 200 BUN_RET bn0.
Definition bn_cs : list chunk := [mkChunk (-24) (CVal 8 (SOff 9 0)); mkChunk (-16) (CVal 8 (SOff 8 0)); mkChunk (-8) (CVal 8 (SOff 1 0))].
Lemma bn_ok : fok (fst bn_r) (snd bn_r) BUN_RET ((10%bv, SOff 10 0) :: keep5) rest2 [stkr 32 bn_cs; ro_cell8 10 0 (SLit 0)].
Proof. fok_tac. Qed.
(* av_dict_free(a), *a = NULL: to the tail jump into av_freep *)
Definition DICT_FREE : Z := 0x89e8c.
Definition dn0 : sstate := mkSST DICT_FREE h_regs h_fregs [stkr 32 []; ro_cell8 10 0 (SLit 0)] None (mkFacts [spf; pf10] [] []).
Definition dn_r := sym_run_toY src0segs src0tbl 200 FP_ENTRY dn0.
Lemma dn_ok : fok (fst dn_r) (snd dn_r) FP_ENTRY ((10%bv, SOff 10 0) :: keep5) rest2 [stkr 32 bn_cs; ro_cell8 10 0 (SLit 0)].
Proof. fok_tac. Qed.
(* av_frame_side_data_free(sd, nbp), *nbp = 0: *nbp := 0, to the tail jump av_freep(sd) *)
Definition SD_FREE : Z := 0x9b028.
Definition pf11 : nat * afact := (11%nat, mkAF 4096 (2 ^ 47) 0).
Definition nb_cell : YP09.region := YP09.mkRegion (Some 11%nat) 0 4 0 4 [mkChunk 0 (CVal 4 (SLit 0))].
Definition sd0 : sstate := mkSST SD_FREE h_regs h_fregs [stkr 64 []; nb_cell] None (mkFacts [spf; pf10; pf11] [] []).
Definition sd_r := sym_run_toY src0segs src0tbl 200 FP_ENTRY sd0.
Definition sd_cs : list chunk := map (fun p => mkChunk (fst p) (CVal 8 (SOff (snd p) 0))) [(-56, 21%nat); (-48, 20%nat); (-40, 19%nat); (-32, 18%nat); (-24, 9%nat); (-16, 8%nat); (-8, 1%nat)].
Lemma sd_ok : fok (fst sd_r) (snd sd_r) FP_ENTRY ((10%bv, SOff 10 0) :: keep5) rest2 [stkr 64 sd_cs; nb_cell].
Proof. fok_tac. Qed.
(* av_channel_layout_uninit(a), order 0: the 24 bytes zeroed, to the ret *)
Definition CHL_UNINIT : Z := 0x859b4. Definition CHL_RET : Z := 0x859f0.
Definition chl_blk (cs : list chunk) : YP09.region := YP09.mkRegion (Some 10%nat) 0 24 0 24 cs.
Definition ch0 : sstate := mkSST CHL_UNINIT h_regs h_fregs [stkr 16 []; chl_blk [mkChunk 0 (CVal 4 (SLit 0))]] None (mkFacts [spf; pf10] [] []).
Definition ch_r := sym_run_toY src0segs src0tbl 200 CHL_RET ch0.
Lemma ch_ok : fok (fst ch_r) (snd ch_r) CHL_RET keep5 rest2
  [stkr 16 [mkChunk (-16) (CVal 8 (SOff 8 0)); mkChunk (-8) (CVal 8 (SOff 1 0))]; chl_blk (map (fun o => mkChunk o (CVal 8 (SLit 0))) [16; 8; 0])].
Proof. fok_tac. Qed.
(* ---------- av_frame_unref: the fragments between its calls ---------- *)
Definition FU_ENTRY : Z := 0x99978. Definition FU_R1 : Z := 0x999a4. Definition FU_LOOP : Z := 0x999b4. Definition FU_R3 : Z := 0x999f0.
Definition FU_R4 : Z := 0x999f8. Definition FU_R5 : Z := 0x99a00. Definition FU_R6 : Z := 0x99a08. Definition FU_R7 : Z := 0x99a10.
Definition FU_R8 : Z := 0x99a28. Definition FU_JAL : Z := 0x99a38. Definition FU_R9 : Z := 0x99a3c. Definition FU_RET : Z := 0x99aa4.
Definition FU_AUIPC : Z := 0x1cea34.
Definition pf8 : nat * afact := (8%nat, mkAF 4096 (2 ^ 47) 0).
Definition noF : facts := mkFacts [] [] [].
Definition fu_cs : list chunk := map (fun p => mkChunk (fst p) (CVal 8 (SOff (snd p) 0))) [(-40, 19%nat); (-32, 18%nat); (-24, 9%nat); (-16, 8%nat); (-8, 1%nat)].
Definition fa0 : sstate := mkSST FU_ENTRY h_regs h_fregs [stkr 48 []] None (mkFacts [spf; pf10] [] []).
Definition fa_r := sym_run_toY src0segs src0tbl 200 SD_FREE fa0.
Lemma fa_ok : fok (fst fa_r) (snd fa_r) SD_FREE [(1%bv, SLit FU_R1); (2%bv, SOff 2 (-48)); (8%bv, SOff 10 0); (9%bv, SOff 9 0); (18%bv, SOff 18 0); (19%bv, SOff 19 0); (10%bv, SOff 10 264); (11%bv, SOff 10 272)] rest2 [stkr 48 fu_cs].
Proof. fok_tac. Qed.
Definition fb0 : sstate := mkSST FU_R1 h_regs h_fregs [] None noF.
Definition fb_r := sym_run_toY src0segs src0tbl 200 BU_ENTRY fb0.
Lemma fb_ok : fok (fst fb_r) (snd fb_r) BU_ENTRY [(1%bv, SLit FU_LOOP); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 8 248); (18%bv, SOff 8 184); (10%bv, SOff 8 184)] rest2 [].
Proof. fok_tac. Qed.
Definition lregs (o : Z) : list sv := sr_set (sr_set h_regs 9 (SOff 8 248)) 18 (SOff 8 o).
Definition fc0 (i : Z) : sstate := mkSST FU_LOOP (lregs (176 + 8 * i)) h_fregs [] None noF.
Definition fc_r (i : Z) := sym_run_toY src0segs src0tbl 200 BU_ENTRY (fc0 i).
Lemma fc_ok : forall i, In i [1; 2; 3; 4; 5; 6; 7] ->
  fok (fst (fc_r i)) (snd (fc_r i)) BU_ENTRY [(1%bv, SLit FU_LOOP); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 8 248); (18%bv, SOff 8 (184 + 8 * i)); (10%bv, SOff 8 (184 + 8 * i))] rest2 [].
Proof. intros i Hi. cbn [In] in Hi. repeat (destruct Hi as [<- | Hi]; [fok_tac|]). destruct Hi. Qed.
Definition ro_cell4 (b : nat) (o : Z) (v : sv) : YP09.region := YP09.mkRegion (Some b) o (o + 4) o o [mkChunk o (CVal 4 v)].
Definition fd0 : sstate := mkSST FU_LOOP (lregs 240) h_fregs [ro_cell4 8 256 (SLit 0)] None (mkFacts [pf8] [] []).
Definition fd_r := sym_run_toY src0segs src0tbl 200 FP_ENTRY fd0.
Lemma fd_ok : fok (fst fd_r) (snd fd_r) FP_ENTRY [(1%bv, SLit FU_R3); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (10%bv, SOff 8 248)] rest2 [ro_cell4 8 256 (SLit 0)].
Proof. fok_tac. Qed.
Definition fe0 (pc : Z) : sstate := mkSST pc h_regs h_fregs [] None noF.
Definition fe_r (pc q : Z) := sym_run_toY src0segs src0tbl 200 q (fe0 pc).
Definition fe_l (ra o : Z) : list (reg * sv) := [(1%bv, SLit ra); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (9%bv, SOff 9 0); (18%bv, SOff 18 0); (10%bv, SOff 8 o)].
Lemma fe_ok3 : fok (fst (fe_r FU_R3 DICT_FREE)) (snd (fe_r FU_R3 DICT_FREE)) DICT_FREE (fe_l FU_R4 312) rest2 []. Proof. fok_tac. Qed.
Lemma fe_ok4 : fok (fst (fe_r FU_R4 BU_ENTRY)) (snd (fe_r FU_R4 BU_ENTRY)) BU_ENTRY (fe_l FU_R5 328) rest2 []. Proof. fok_tac. Qed.
Lemma fe_ok5 : fok (fst (fe_r FU_R5 BU_ENTRY)) (snd (fe_r FU_R5 BU_ENTRY)) BU_ENTRY (fe_l FU_R6 336) rest2 []. Proof. fok_tac. Qed.
Lemma fe_ok6 : fok (fst (fe_r FU_R6 RU_ENTRY)) (snd (fe_r FU_R6 RU_ENTRY)) RU_ENTRY (fe_l FU_R7 376) rest2 []. Proof. fok_tac. Qed.
Definition fi0 : sstate := mkSST FU_R7 h_regs h_fregs [ro_cell8 8 96 (SOff 8 0)] None (mkFacts [pf8] [] []).
Definition fi_r := sym_run_toY src0segs src0tbl 200 CHL_UNINIT fi0.
Lemma fi_ok : fok (fst fi_r) (snd fi_r) CHL_UNINIT (fe_l FU_R8 384) rest2 [ro_cell8 8 96 (SOff 8 0)].
Proof. fok_tac. Qed.
Lemma fj_ok : fok (fst (fe_r FU_R8 FU_JAL)) (snd (fe_r FU_R8 FU_JAL)) FU_JAL [(1%bv, SLit FU_AUIPC); (2%bv, SOff 2 0); (8%bv, SOff 8 0); (10%bv, SOff 8 0); (11%bv, SLit 0); (12%bv, SLit 424)] rest2 [].
Proof. fok_tac. Qed.
(* the epilogue: the defaults written into the zeroed frame, the saved registers reloaded *)
Definition aS3 := 200%nat. Definition aS2 := 201%nat. Definition aS1 := 202%nat. Definition aS0 := 203%nat. Definition aRA := 204%nat.
Definition fk_stk : YP09.region := YP09.mkRegion (Some 2%nat) 8 48 8 8
  [mkChunk 8 (CVal 8 (SOff aS3 0)); mkChunk 16 (CVal 8 (SOff aS2 0)); mkChunk 24 (CVal 8 (SOff aS1 0)); mkChunk 32 (CVal 8 (SOff aS0 0)); mkChunk 40 (CVal 8 (SOff aRA 0))].
Definition fw (lo hi : Z) (cs : list chunk) : YP09.region := YP09.mkRegion (Some 8%nat) lo hi lo hi cs.
Definition fk0 : sstate := mkSST FU_R9 h_regs h_fregs
  [fk_stk; fw 96 104 []; fw 116 120 []; fw 124 132 []; fw 136 160 []; fw 276 300 []; fw 304 312 []; fw 408 420 []] None (mkFacts [spf; pf8] [] []).
Definition fk_r := sym_run_toY src0segs src0tbl 200 FU_RET fk0.
Definition NOPTSv : Z := 9223372036854775808.
Definition fk_mem : smem :=
  [fk_stk; fw 96 104 [mkChunk 96 (CVal 8 (SOff 8 0))]; fw 116 120 [mkChunk 116 (CVal 4 (SLit 18446744073709551615))];
   fw 124 132 [mkChunk 128 (CVal 4 (SLit 1)); mkChunk 124 (CVal 4 (SLit 0))];
   fw 136 160 [mkChunk 152 (CVal 8 (SLit 4294967296)); mkChunk 144 (CVal 8 (SLit NOPTSv)); mkChunk 136 (CVal 8 (SLit NOPTSv))];
   fw 276 300 [mkChunk 296 (CVal 4 (SLit 0)); mkChunk 288 (CVal 8 (SLit 8589934594)); mkChunk 280 (CVal 8 (SLit 8589934592)); mkChunk 276 (CVal 4 (SLit 0))];
   fw 304 312 [mkChunk 304 (CVal 8 (SLit NOPTSv))]; fw 408 420 [mkChunk 416 (CVal 4 (SLit 0)); mkChunk 408 (CVal 8 (SLit 0))]].
Lemma fk_ok : fok (fst fk_r) (snd fk_r) FU_RET [(1%bv, SOff aRA 0); (2%bv, SOff 2 48); (8%bv, SOff aS0 0); (9%bv, SOff aS1 0); (18%bv, SOff aS2 0); (19%bv, SOff aS3 0)] rest2 fk_mem.
Proof. fok_tac. Qed.
Definition FU_W_JAL : bv 32 := 0x924080e7%bv.     (* jalr -1756(ra) *)
Definition FU_I12 : bv 12 := 2340%bv.
Lemma fu_d_jal : decode_any FU_W_JAL = Some (Jalr 1 1 FU_I12, 4%Z). Proof. unfold FU_W_JAL, FU_I12. vm_refl_bv. Qed.
Lemma fu_e : is_ecall FU_W_JAL = false. Proof. vm_compute. reflexivity. Qed.
Lemma fu_v_jal : v_jalr (Z_to_bv 64 FU_AUIPC) (bv_signed FU_I12) = Z_to_bv 64 YH03.src0_A_memset /\ v_addi (Z_to_bv 64 FU_JAL) 4 = Z_to_bv 64 FU_R9.
Proof. split; apply bv_eq; vm_compute; reflexivity. Qed.
Section b. Context {fx : PropExec.FPState}.
Lemma fetch_chl_ret : fetch_word src0segs (Z_to_bv 64 CHL_RET) = Some RU_W_RET.
Proof. unfold RU_W_RET. rewrite <- (Z_to_bv_bv_unsigned 32 (0x00008067%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
Lemma fetch_fu_ret : fetch_word src0segs (Z_to_bv 64 FU_RET) = Some RU_W_RET.
Proof. unfold RU_W_RET. rewrite <- (Z_to_bv_bv_unsigned 32 (0x00008067%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
Lemma fetch_fu_jal : fetch_word src0segs (Z_to_bv 64 FU_JAL) = Some FU_W_JAL.
Proof. unfold FU_W_JAL. rewrite <- (Z_to_bv_bv_unsigned 32 (0x924080e7%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
Lemma fetch_bun_ret : fetch_word src0segs (Z_to_bv 64 BUN_RET) = Some RU_W_RET.
Proof. unfold RU_W_RET. rewrite <- (Z_to_bv_bv_unsigned 32 (0x00008067%bv : bv 32)). apply src0tbl_ok. vm_compute. reflexivity. Qed.
End b.
End NativeWorldImage.
