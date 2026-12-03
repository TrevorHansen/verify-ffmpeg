From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.AlBig4.
Require NativeWorld.Exp.AlBig7.
Require NativeWorld.Exp.AlPre.
Require NativeWorld.Exp.AvSite.
Require NativeWorld.Exp.CallK.
Require NativeWorld.Exp.CfgDefs.
Require NativeWorld.Exp.CfgSnd.
Require NativeWorld.Exp.Drv2Defs.
Require NativeWorld.Exp.Drv2PmSite.
Require NativeWorld.Exp.Drv2Sound.
Require NativeWorld.Exp.Drv5Defs.
Require NativeWorld.Exp.Drv5Lem.
Require NativeWorld.Exp.Drv5Site.
Require NativeWorld.Exp.Drv5Sound.
Require NativeWorld.Exp.Drv6Defs.
Require NativeWorld.Exp.Drv6S0.
Require NativeWorld.Exp.Drv6S1.
Require NativeWorld.Exp.Drv6S2.
Require NativeWorld.Exp.Drv6S3.
Require NativeWorld.Exp.Drv6S4.
Require NativeWorld.Exp.Drv6SDefs.
Require NativeWorld.Exp.DrvBDefs.
Require NativeWorld.Exp.DrvCoal.
Require NativeWorld.Exp.DrvDefs.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2EntOk.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJ2Sound.
Require NativeWorld.Exp.DrvKLeaf.
Require NativeWorld.Exp.DrvKSound.
Require NativeWorld.Exp.DrvKSoundW.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
Require NativeWorld.Exp.DrvPPay.
Require NativeWorld.Exp.DrvPSite.
Require NativeWorld.Exp.DrvPSound.
Require NativeWorld.Exp.DrvPost.
Require NativeWorld.Exp.DrvPostS.
Require NativeWorld.Exp.DrvRDefs.
Require NativeWorld.Exp.DrvRSound.
Require NativeWorld.Exp.DrvSDefs.
Require NativeWorld.Exp.DrvSound.
Require NativeWorld.Exp.DrvUDefs.
Require NativeWorld.Exp.DrvVDefs.
Require NativeWorld.Exp.DrvVLin.
Require NativeWorld.Exp.DrvVSite.
Require NativeWorld.Exp.DrvVSound.
Require NativeWorld.Exp.DrvWDefs.
Require NativeWorld.Exp.DrvWLin.
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.LeafEnt.
Require NativeWorld.Exp.LeafPost.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
Require NativeWorld.Exp.LeafSound.
Require NativeWorld.Exp.LeafWr.
Require NativeWorld.Exp.LinDrv.
Require NativeWorld.Exp.Mset0.
Require NativeWorld.Exp.Mset1.
Require NativeWorld.Exp.PmGlue.
Require NativeWorld.Exp.PmPre.
Require NativeWorld.Exp.PmSiteA.
Require NativeWorld.Exp.PmSiteB.
Require NativeWorld.Exp.ReaSite.
Require NativeWorld.Exp.ReaTop.
Require NativeWorld.Exp.RnBig0.
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HS0 := (@NativeWorld.Lib.Reusable.YN08.HS0 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation fn_ret := (@NativeWorld.FnPc.FnBase.fn_ret native_image_ctx) (only parsing).
Local Notation h_st_ok := (@NativeWorld.FnPc.FnBase.h_st_ok native_image_ctx) (only parsing).
Local Notation in_img1_img := (@NativeWorld.Lib.Reusable.YN0d.in_img1_img native_image_ctx) (only parsing).
Local Notation keepr_ok := (@NativeWorld.FnPc.FnBase.keepr_ok native_image_ctx) (only parsing).
Local Notation mem_ok_one := (@NativeWorld.FnPc.FnBase.mem_ok_one native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation run_stopsU_sound := (@NativeWorld.Exp.DrvWSound.run_stopsU_sound native_image_ctx) (only parsing).
Local Notation wr8_sound := (@NativeWorld.FnPc.FnBase.wr8_sound native_image_ctx) (only parsing).
Local Notation writable_off_img_present := (@NativeWorld.Lib.Reusable.YN0d.writable_off_img_present native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX CallF.
From NativeWorld.Exp Require Import CallK AvSite PmGlue PmPre AlPre PmSiteA PmSiteB.
From Exp Require Import AlgnB FoldBytes.
From NativeWorld.Exp Require Import DrvDefs DrvSound DrvPost DrvPostS DrvCoal DrvMR.
From Exp Require Import ResA ResB.
From NativeWorld.Exp Require Import Drv2PmSite Drv2Defs Drv2Sound.
From Exp Require Import ReaDefs.
From NativeWorld.Exp Require Import ReaSite.
From Exp Require Import ReaRes.
From NativeWorld.Exp Require ReaTop.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
From Exp Require Import LoopCov LoopX JoinCov.
From NativeWorld.Exp Require Import JoinSound DrvLDefs DrvLSound.
From Exp Require Import ExtLin ExtMem ExtLoop ExtBDef ExtBSnd ExtBLoop ExtD0 DrvSFr.
From NativeWorld.Exp Require Import DrvSDefs.
From NativeWorld.Exp Require JoinDefs.
From Exp Require Import LinFM LinCov LinExit.
From NativeWorld.Exp Require Import LinDrv.
From NativeWorld.Exp Require Import Drv6Defs Drv6S0 Drv6S1 Drv6S2 Drv6S3 Drv6SDefs Drv6S4.
From Exp Require EngY LinStep.
From NativeWorld.Exp Require Import DrvUDefs DrvVDefs DrvVLin DrvVSite DrvVSound DrvBDefs.
From Exp Require Import DrvBRes.
From Exp Require Bal7a.
From NativeWorld.Exp Require Import LeafWr LeafRel LeafSite DrvFSite1 DrvPSite DrvPPay.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
From Stdlib Require Import ZArith NArith List Lia Bool Classical_Prop.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound VnEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW VnLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Sound DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From ProofKit.Reusable Require Import YO0c.
From NativeWorld.Exp Require DrvKSound DrvKSoundW DrvLRSoundW DrvJ2Sound.
From Skel Require Import SkCut.
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
Import ListNotations.
Open Scope Z_scope.
(* FnAvFreep: the contract of av_freep (libavutil/mem.c: read the pointer at arg, store NULL there, free the old
   value) and its proof as a function-level piece: one generated instruction run (entry -> the tail jump into free,
   checked by computation), then libc free's contract from the allocator API (aa_free_null / aa_free).
   The statement names no address; av_freep_ok proves it at FnBin.AV_FREEP for this binary. *)

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* precondition: a0 = p; the 8 bytes at p are writable user memory holding the pointer q; q is NULL, or the start
   of a live block (and then the allocator's own call precondition holds: stack room below sp, tp, errno) *)
Definition freep_pre {fx : FPState} (L : layout) (A : astate) (regs : bvmap 5 word) (mem : word -> option byte) (md : Model)
  (p : Z) (q : word) : Prop :=
  frm_zero fp_csr /\ getr regs 10 = Z_to_bv 64 p /\ 0 <= p /\ p + 8 <= 2 ^ 64 /\
  (forall i, 0 <= i < 8 -> writable_at zsegs mem (p + i)) /\
  (forall i, 0 <= i < 8 -> ~ owned B L A (p + i)) /\
  word_mem zsegs mem p (bv_unsigned q) /\ MR L A mem md /\ LinuxProcessSemantics.Common.Hoare.ret_ok (getr regs 1) /\
  (bv_unsigned q = 0 \/
   exists pq n, In (pq, n) (user_blocks A) /\ bv_unsigned q = ptr_addr L pq /\ call_pre B MR L A regs mem md).

(* postcondition (the state is back at ra, see av_freep_holds): callee-saved registers and sp as at entry, FP state
   kept, the allocator invariant holds, and
   - q = NULL: layout, allocator state and model unchanged (no block added or removed, no allocator request); memory
     is the entry's except the 8 bytes at p, which are zero and still writable;
   - q a live block (pq, n): the state mem1 just before free is the entry's with the 8 bytes at p zeroed, and the
     rest is libc free's own postcondition from there: exactly the block (pq, n) is removed from the live list, A'
     is the allocator model's result along a path tr of free (the path carries the kernel requests, which the
     memory-bound invariant RK consumes), the frame is call_post's. *)
Definition freep_post {fx : FPState} (L : layout) (A : astate) (regs : bvmap 5 word) (mem : word -> option byte) (md : Model)
  (p : Z) (q : word) (fx' : FPState) (L' : layout) (A' : astate) (regs' : bvmap 5 word) (mem' : word -> option byte)
  (md' : Model) : Prop :=
  fp_kept fx fx' /\ MR L' A' mem' md' /\ regs_preserved regs regs' /\
  ((bv_unsigned q = 0 /\ L' = L /\ A' = A /\ md' = md /\
    (forall x : word, ~ (p <= bv_unsigned x < p + 8) -> mem' x = mem x) /\
    (forall i, 0 <= i < 8 -> mbyte zsegs mem' (p + i) = Some (Z_to_bv 8 0) /\ writable_at zsegs mem' (p + i)))
   \/
   (exists pq n regs1 mem1 tr,
      In (pq, n) (user_blocks A) /\ bv_unsigned q = ptr_addr L pq /\
      (forall x : word, ~ (p <= bv_unsigned x < p + 8) -> mem1 x = mem x) /\
      (forall i, 0 <= i < 8 -> mbyte zsegs mem1 (p + i) = Some (Z_to_bv 8 0)) /\
      regs_preserved regs regs1 /\
      cpath (free (Some pq) A) tr (tt, A') /\
      call_post B MR L A regs1 mem1 md (fun a => ptr_addr L pq <= a < ptr_addr L pq + n) L' A' regs' mem' md' /\
      (exists l1 l2, user_blocks A = l1 ++ (pq, n) :: l2 /\ user_blocks A' = l1 ++ l2))).

(* the contract: from the entry (pc), the function returns to ra in a state satisfying the post *)
Definition av_freep_holds (pc : Z) : Prop :=
  forall (fx : FPState) L A regs mem md p q, @freep_pre fx L A regs mem md p q ->
  SR zsegs (mkCfg (@mkst fx regs (Z_to_bv 64 pc) mem (seg_rom zsegs)) md)
    (fun c' => exists fx' L' A' regs' mem' md', c' = (@NativeWorld.FnPc.FnBase.fn_ret native_image_ctx) fx' (getr regs 1) regs' mem' md' /\
       @freep_post fx L A regs mem md p q fx' L' A' regs' mem' md').

(* ---------- the instruction run (generated: a computation, checked by the kernel) ---------- *)
Definition freep_M : smem := [YP09.mkRegion (Some 10%nat) 0 8 0 8 [mkChunk 0 (CVal 8 (SOff 200 0))]].
Definition freep_stop (s : sstate) : bool := ss_pc s =? FREE_PC.
Definition freep_run_chk {fx : FPState} (pc : Z) : bool :=
  let e := h_head pc freep_M in
  let '(s1, st) := run_stopsU false 64 freep_stop e in
  match st with RS_running => true | _ => false end && (ss_pc s1 =? FREE_PC) && keepr e s1 &&
  sv_eqb (fold_bytes (ss_facts s1) (sr_get (ss_regs s1) 10)) (SOff 200 0) &&
  zero_check zsegs (ss_mem s1) (SOff 10 0) 8 && wr8 (ss_mem s1) (Some 10%nat) 0.
Lemma freep_run_ok : forall fx : FPState, @freep_run_chk fx AV_FREEP = true.
Proof. intros fx. vm_compute. reflexivity. Qed.

Theorem av_freep_ok : av_freep_holds AV_FREEP.
Proof.
intros fx L A regs mem md p q (Hfrm & Ha0 & Hp0 & Hp8 & Hwr & Hno & Hq & HMR & Hret & Hcase).
pose proof (freep_run_ok fx) as Hchk. unfold freep_run_chk in Hchk.
destruct (run_stopsU false 64 freep_stop (h_head AV_FREEP freep_M)) as [s1 st] eqn:Hrun.
repeat rewrite andb_true_iff in Hchk. destruct Hchk as (((((Hst & Hpc) & Hkeep) & Hfold) & Hzero) & Hw8).
destruct st; try discriminate Hst. clear Hst.
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hfold.
set (E := h_env regs fp_regs (fun _ => q)).
set (ms := mkst regs (Z_to_bv 64 AV_FREEP) mem (seg_rom zsegs)).
assert (Hbase : base_val E (Some 10%nat) = p).
{ cbn [base_val]. unfold E. rewrite h_ew_r by lia. replace (Z_to_bv 5 (Z.of_nat 10)) with (10%bv : reg) by (apply bv_eq; reflexivity). rewrite Ha0.
  apply u64_id. lia. }
assert (HM : mem_ok zsegs E mem freep_M).
{ apply mem_ok_one; [reflexivity|]. unfold region_ok, freep_M. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks]. rewrite Hbase.
  split; [lia|]. split; [lia|]. split; [intros o Ho; apply Hwr; exact Ho|].
  constructor; [|constructor]. intros i Hi. change (c_len (mkChunk 0 (CVal 8 (SOff 200 0)))) with 8 in Hi.
  cbn [c_off c_val]. exists (byte_of_word q i). split.
  - cbn [cbyte]. rewrite denot_off0. unfold E. rewrite (h_ew_x regs fp_regs _ 0). reflexivity.
  - replace (p + 0 + i) with (p + Z.of_nat (Z.to_nat i)) by lia. rewrite (Hq (Z.to_nat i)) by lia. f_equal.
    rewrite le_byte_of_word by lia. f_equal. lia. }
pose proof (h_st_ok AV_FREEP freep_M (fun _ => q) regs mem Hfrm HM) as HS0. fold E in HS0. fold ms in HS0.
destruct (NativeWorld.Exp.DrvWSound.run_stopsU_sound false 64 freep_stop E _ s1 RS_running ms HS0 Hrun) as (ms1 & Hms & HS1 & Hsk & Hfr).
destruct (keepr_ok E _ s1 ms ms1 Hkeep HS0 HS1) as (Hra1 & Hpres & Hfp & Hrv).
change (ms_regs ms) with regs in Hra1, Hpres. change (ms_fregs ms) with fp_regs in Hfp. change (ms_mem ms) with mem in Hfr.
pose proof (st_okF_mkst zsegs E s1 ms1 HS1 Hrv) as Hshape. rewrite Hpc in Hshape.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh & Hlz & Hmat).
apply (SR_msteps zsegs ms ms1 md _ Hh Hlz Hms).
pose proof HS1 as (_ & _ & _ & _ & Hfrm1 & _ & _ & HM1 & HG1).
assert (G10 : getr (ms_regs ms1) 10%bv = q).
{ rewrite (st_okF_regs_ok zsegs E s1 ms1 HS1 10%bv). rewrite <- (fold_bytes_sound E (ss_facts s1) _ HG1).
  change (sr_get (ss_regs s1) 10%bv) with (sr_get (ss_regs s1) 10). rewrite Hfold, denot_off0.
  exact (h_ew_x regs fp_regs _ 0). }
destruct (wr8_sound E (ms_mem ms1) (ss_mem s1) (Some 10%nat) 0 HM1 Hw8) as (_ & _ & Hw1). rewrite Hbase in Hw1.
pose proof (zero_check_sound zsegs E (ms_mem ms1) (ss_mem s1) (SOff 10 0) 8 HM1 Hzero) as Hz1.
assert (Hd10 : bv_unsigned (sv_denot E (SOff 10 0)) = p) by (rewrite denot_off0; exact Hbase).
rewrite Hd10 in Hz1.
assert (Hfr1 : forall x : word, ~ (p <= bv_unsigned x < p + 8) -> ms_mem ms1 x = mem x).
{ intros x Hx. apply Hfr. intros (r & [<-|[]] & Hr). cbn [r_base r_wlo r_whi] in Hr. rewrite Hbase in Hr. lia. }
assert (Wm : forall a, writable_at zsegs mem a -> writable_at zsegs (ms_mem ms1) a).
{ intros a Ha. set (x := Z_to_bv 64 a).
  destruct (Z_le_dec p (bv_unsigned x)) as [H1|H1]; [destruct (Z_lt_dec (bv_unsigned x) (p + 8)) as [H2|H2]|].
  - destruct (Hw1 (bv_unsigned x - p) ltac:(lia)) as [Hw _]. unfold writable_at in Hw |- *.
    replace (p + 0 + (bv_unsigned x - p)) with (bv_unsigned x) in Hw by lia. rewrite Z_to_bv_bv_unsigned in Hw. exact Hw.
  - unfold writable_at, wview in Ha |- *. fold x in Ha |- *. rewrite (Hfr1 x ltac:(lia)). exact Ha.
  - unfold writable_at, wview in Ha |- *. fold x in Ha |- *. rewrite (Hfr1 x ltac:(lia)). exact Ha. }
pose proof YM05.alloc_ceiling_val as ACV.
assert (HMR1 : MR L A (ms_mem ms1) md).
{ eapply (mr_frame B MR LAWS L A mem (ms_mem ms1) md md HMR).
  - intros a Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho) as Hlow.
    unfold mbyte. rewrite Hfr1; [reflexivity|]. rewrite u64_id by lia. intros Hin.
    apply (Hno (a - p)); [lia|]. replace (p + (a - p)) with a by lia. exact Ho.
  - intros a Ho [b Hb]. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho) as Hlow.
    exists b. rewrite Hfr1; [exact Hb|]. rewrite u64_id by lia. intros Hin.
    apply (Hno (a - p)); [lia|]. replace (p + (a - p)) with a by lia. exact Ho.
  - intros pb n i Hin Hi. destruct (mr_blocks B MR LAWS L A mem md pb n i HMR Hin Hi) as ([b Hb] & Hlo & Hhi & _).
    destruct (Z_le_dec p (ptr_addr L pb + i)) as [H1|H1]; [destruct (Z_lt_dec (ptr_addr L pb + i) (p + 8)) as [H2|H2]|].
    + apply (NativeWorld.Lib.Reusable.YN0d.writable_off_img_present (ms_mem ms1)); [lia | |].
      * intros X. exact (ax_blocks_img AX L A mem md pb n i HMR Hin Hi (NativeWorld.Lib.Reusable.YN0d.in_img1_img _ X)).
      * destruct (Hw1 (ptr_addr L pb + i - p) ltac:(lia)) as [Hw _].
        replace (p + 0 + (ptr_addr L pb + i - p)) with (ptr_addr L pb + i) in Hw by lia. exact Hw.
    + exists b. rewrite Hfr1; [exact Hb|]. rewrite u64_id by lia. lia.
    + exists b. rewrite Hfr1; [exact Hb|]. rewrite u64_id by lia. lia.
  - reflexivity.
  - exact Hh.
  - exact Hlz.
  - exact Hmat.
  - reflexivity. }
rewrite Hshape.
destruct Hcase as [Hq0 | (pq & n & Hin & Hqa & Hpre)].
- eapply SR_mono.
  { apply (@aa_free_null rc B API (fp_of ms1) (ms_regs ms1) (ms_mem ms1) md).
    + rewrite Hra1. exact Hret.
    + rewrite G10. rewrite <- (Z_to_bv_bv_unsigned 64 q), Hq0. reflexivity.
    + exact Hh.
    + exact Hlz. }
  intros c' ->. exists (fp_of ms1), L, A, (ms_regs ms1), (ms_mem ms1), md.
  split; [unfold NativeWorld.FnPc.FnBase.fn_ret; rewrite Hra1; reflexivity|].
  split; [split; [exact Hfrm1 | exact Hfp]|].
  split; [exact HMR1|]. split; [exact Hpres|]. left.
  split; [exact Hq0|]. split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfr1|].
  intros i Hi. split; [exact (Hz1 i Hi)|]. destruct (Hw1 i Hi) as [Hw _]. replace (p + 0 + i) with (p + i) in Hw by lia. exact Hw.
- assert (Hpre1 : call_pre B MR L A (ms_regs ms1) (ms_mem ms1) md).
  { destruct Hpre as (_ & HW & HB & _ & Hal & Hceil & Hsp63 & Hstk & Htp & Herr & Hauxv).
    assert (Hsp : spZ (ms_regs ms1) = spZ regs).
    { unfold spZ. pose proof (Hpres 2 ltac:(unfold callee_saved; lia)) as H2.
      replace (Z_to_bv 5 2) with (2%bv : reg) in H2 by (apply bv_eq; reflexivity). rewrite H2. reflexivity. }
    assert (Htp1 : getr (ms_regs ms1) 4%bv = getr regs 4%bv).
    { pose proof (Hpres 4 ltac:(unfold callee_saved; lia)) as H4.
      replace (Z_to_bv 5 4) with (4%bv : reg) in H4 by (apply bv_eq; reflexivity). exact H4. }
    split; [exact HMR1|]. split; [exact HW|]. split; [exact HB|]. split; [rewrite Hra1; exact Hret|].
    rewrite Hsp. split; [exact Hal|]. split; [exact Hceil|]. split; [exact Hsp63|].
    split; [intros a Ha; exact (Wm a (Hstk a Ha))|].
    split; [rewrite Htp1; exact Htp|].
    split; [intros a Ha; exact (Wm a (Herr a Ha))|].
    intros Hf. rewrite (init_done_of_block A (pq, n) HW Hin) in Hf. discriminate. }
  eapply SR_mono.
  { apply (free_SR B MR (aa_free API) L A (ms_regs ms1) (ms_mem ms1) md pq n Hpre1 Hin).
    rewrite G10. rewrite <- (Z_to_bv_bv_unsigned 64 q), Hqa. reflexivity. }
  intros c' ([[] A'] & tr & Hcp & (L' & regs' & mem' & md' & -> & Hpost & Hub)). cbn [snd] in Hpost, Hub.
  exists (fp_of ms1), L', A', regs', mem', md'.
  split; [unfold NativeWorld.FnPc.FnBase.fn_ret; rewrite Hra1; reflexivity|].
  split; [split; [exact Hfrm1 | exact Hfp]|].
  pose proof Hpost as (HMR' & _ & _ & _ & _ & Hpres' & _).
  split; [exact HMR'|].
  split; [intros r Hr; rewrite (Hpres' r Hr); exact (Hpres r Hr)|].
  right. exists pq, n, (ms_regs ms1), (ms_mem ms1), tr.
  split; [exact Hin|]. split; [exact Hqa|]. split; [exact Hfr1|]. split; [exact Hz1|]. split; [exact Hpres|].
  split; [exact Hcp|]. split; [exact Hpost | exact Hub].
Qed.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
