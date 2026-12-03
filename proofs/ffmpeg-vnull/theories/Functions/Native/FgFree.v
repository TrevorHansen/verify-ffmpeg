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
Require NativeWorld.Exp.DrvFRel.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvFSound.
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
Require NativeWorld.FnPc.CLang.
Require NativeWorld.FnPc.FgDefs.
Require NativeWorld.FnPc.FgLib.
Require NativeWorld.FnPc.FgSound.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnOwn.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1b.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation M := (@NativeWorld.Lib.Reusable.YN08.M native_image_ctx) (only parsing).
Local Notation MR_after := (@NativeWorld.FnPc.FnChl.MR_after native_image_ctx) (only parsing).
Local Notation SCR := (@NativeWorld.Lib.Reusable.YN1u.SCR native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation fc_out := (@NativeWorld.FnPc.FnForm.fc_out native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation present_writable := (@NativeWorld.Lib.Reusable.YN1y.present_writable native_image_ctx) (only parsing).
Local Notation reg_val := (@NativeWorld.FnPc.FgLib.reg_val native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
Local Notation src0_img_range := (@NativeWorld.Lib.Reusable.YN0i.src0_img_range native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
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
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvPost DrvLRRel LeafSite.
From NativeWorld.Exp Require DrvFSound DrvFRel.
From NativeWorld.Lib.Reusable Require YN0i.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
From NativeWorld.FnPc Require Import FgDefs FgSound FgLib CLang FnOwn.
(* FgFree (2026-11-13, fn-gen job): the CALL RULE for a tail call into libc free at a leaf of a function-body
   certificate (FgSound's LTail obligation at FREE_PC).  The kit's own realizations are used: aa_free_null (free(NULL)
   returns at once) and free_SR over aa_free (free of a live block: libc's call_post and the allocator model's
   path).  What the caller's contract receives:
     NULL  the same as a `ret` leaf: the heap view at return is the leaf memory (hmem);
     live  a heap view h' with hframe (footprint: the head's write ranges; exempt: the freed block), the heap event
           [HFree pq n], and every byte the body wrote outside the freed block, the stack area and errno, if it lies
           above the allocator's ceiling and is not the allocator's, or inside another live block, is as the body
           left it.
   The contract's stack number must be ALLOC_STACK (free's grant). *)
Section f. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Definition scr_b (regs : bvmap 5 word) (x : Z) : bool :=
  ((spZ regs - ALLOC_STACK <=? x) && (x <? spZ regs)) || ((errno_addr B <=? x) && (x <? errno_addr B + 4)).
Lemma scr_b_ok : forall regs x, scr_b regs x = true <-> scratch_k B ALLOC_STACK regs x.
Proof. intros regs x. unfold scr_b, scratch_k. rewrite orb_true_iff, !andb_true_iff, !Z.leb_le, !Z.ltb_lt. tauto. Qed.
(* the heap view after free: the body's memory in the stack area and errno, free's result elsewhere *)
Definition hm2 (regs : bvmap 5 word) (m1 m' : word -> option byte) : word -> option byte :=
  fun w => if scr_b regs (bv_unsigned w) then m1 w else m' w.

Variables (Args : Type) (Sct : scontract Args).

Lemma fg_free_tail : forall s a E M ms1,
  ALLOC_STACK <= sc_stk Sct ->
  NativeWorld.FnPc.FnForm.fc_pre (to_fc API Sct) s a ->
  (forall x, in_wrange E M x -> ~ owned B (s_L s) (s_A s) x) ->
  (forall x, in_wrange E M x -> writable_at zsegs (ms_mem ms1) x) ->
  frame_of E M (s_mem s) (ms_mem ms1) ->
  ms1 = @mkst (fp_of ms1) (ms_regs ms1) (Z_to_bv 64 FREE_PC) (ms_mem ms1) (seg_rom zsegs) ->
  frm_zero (ms_fcsr ms1) ->
  getr (ms_regs ms1) 1 = getr (s_regs s) 1 -> regs_preserved (s_regs s) (ms_regs ms1) ->
  (forall r, reg_get (ms_fregs ms1) r = reg_get (@fp_regs (s_fx s)) r) ->
  ((bv_unsigned (getr (ms_regs ms1) 10%bv) = 0 /\
    sc_ret Sct (hs s) a (HS (s_L s) (s_A s) (hmem (sc_stk Sct) (s_regs s) (s_mem s) (ms_mem ms1)) (s_md s)) 0) \/
   exists pq n, In (pq, n) (user_blocks (s_A s)) /\ bv_unsigned (getr (ms_regs ms1) 10%bv) = ptr_addr (s_L s) pq /\
   forall h' r,
     hframe (in_wrange E M) (rng (ptr_addr (s_L s) pq) n) (hs s) h' ->
     heap_steps [HFree pq n] (s_A s) (h_A h') ->
     vm_only (s_md s) (h_md h') ->
     (forall x, 0 <= x < 2 ^ 64 -> in_wrange E M x -> ~ rng (ptr_addr (s_L s) pq) n x -> ~ scratch_k B ALLOC_STACK (s_regs s) x ->
        ((alloc_ceiling <= x /\ ~ owned B (s_L s) (s_A s) x) \/
         (exists pb nb, In (pb, nb) (user_blocks (s_A s)) /\ pb <> pq /\ ptr_addr (s_L s) pb <= x < ptr_addr (s_L s) pb + nb)) ->
        mbyte zsegs (h_mem h') x = mbyte zsegs (ms_mem ms1) x /\ writable_at zsegs (h_mem h') x) ->
     sc_ret Sct (hs s) a h' r) ->
  SR zsegs (mkCfg ms1 (s_md s)) (fc_out (to_fc API Sct) s a).
Proof.
intros [fx L A regs mem md] a E M ms1 Hstk Hpre Hno HWR Hfr Hshape Hfrm1 Hra1 Hpres Hfp Hcase.
cbn [s_fx s_L s_A s_regs s_mem s_md hs] in *.
pose proof Hpre as Hpre'. unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre in Hpre'. cbn [s_fx s_L s_A s_regs s_mem s_md] in Hpre'.
destruct Hpre' as ((Hfrm & _ & Hcp) & _ & _).
pose proof Hcp as (HMR & HW & HB & Hret & Hal & Hceil & Hsp63 & Hstk0 & Htp & Herr & Hauxv).
set (m1 := ms_mem ms1) in *. set (regs1 := ms_regs ms1) in *.
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
destruct (mr_model B MR LAWS _ _ _ _ HMR) as (Hh0 & Hlz & _).
assert (EQ : forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E M x ->
  mbyte zsegs m1 x = mbyte zsegs mem x /\ (writable_at zsegs mem x <-> writable_at zsegs m1 x)).
{ intros x Hx Hn. apply mem_eq_at. apply Hfr. rewrite u64_id by exact Hx. exact Hn. }
assert (Wm : forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs mem x -> writable_at zsegs m1 x).
{ intros x Hx Hw. destruct (YL01.in_wrange_dec E M x) as [Y|Y]; [exact (HWR x Y) | exact (proj1 (proj2 (EQ x Hx Y)) Hw)]. }
assert (HMR1 : MR L A m1 md).
{ apply (MR_after API AX L A mem m1 md (in_wrange E M) HMR (YL01.in_wrange_dec E M)); [exact Hfr | exact Hno | intros x Hx _; exact (HWR x Hx)]. }
assert (Hsp1 : spZ regs1 = spZ regs).
{ unfold spZ. pose proof (Hpres 2 ltac:(unfold callee_saved; lia)) as H2.
  replace (Z_to_bv 5 2) with (2%bv : reg) in H2 by (apply bv_eq; reflexivity). rewrite H2. reflexivity. }
assert (Htp1 : getr regs1 4%bv = getr regs 4%bv).
{ pose proof (Hpres 4 ltac:(unfold callee_saved; lia)) as H4. replace (Z_to_bv 5 4) with (4%bv : reg) in H4 by (apply bv_eq; reflexivity). exact H4. }
assert (SCE : forall x, scratch_k B ALLOC_STACK regs1 x <-> scratch_k B ALLOC_STACK regs x).
{ intros x. unfold scratch_k. rewrite Hsp1. tauto. }
assert (SCR : forall x, scratch_k B ALLOC_STACK regs x -> 0 <= x < 2 ^ 64).
{ intros x Hx. unfold scratch_k, spZ, ALLOC_STACK in *. destruct Hx as [Hx|Hx]; lia. }
assert (SW1 : forall x, scratch_k B ALLOC_STACK regs x -> writable_at zsegs m1 x).
{ intros x Hx. apply Wm; [exact (SCR x Hx)|]. destruct Hx as [Hx|Hx]; [apply Hstk0; lia | exact (Herr x Hx)]. }
assert (SWk : forall x, scratch_k B (sc_stk Sct) regs x -> writable_at zsegs m1 x).
{ intros x Hx. assert (Hr : 0 <= x < 2 ^ 64) by (unfold scratch_k, spZ in *; destruct Hx as [Hx|Hx]; lia).
  apply Wm; [exact Hr|]. destruct Hx as [Hx|Hx]; [apply Hstk0; lia | exact (Herr x Hx)]. }
assert (SKA : forall x, scratch_k B ALLOC_STACK regs x -> scratch_k B (sc_stk Sct) regs x).
{ intros x [Hx|Hx]; [left; lia | right; exact Hx]. }
rewrite Hshape. destruct Hcase as [(Hq0 & Hnull) | (pq & n & Hin & Hqa & Hlive)].
- (* free(NULL) *)
  eapply SR_mono.
  { apply (@aa_free_null rc B API (fp_of ms1) regs1 m1 md).
    + rewrite Hra1. exact Hret.
    + rewrite <- (Z_to_bv_bv_unsigned 64 (getr regs1 10%bv)). fold regs1 in Hq0. rewrite Hq0. reflexivity.
    + exact Hh0.
    + exact Hlz. }
  intros c' ->. exists (FS (fp_of ms1) L A regs1 m1 md). left.
  split; [unfold NativeWorld.FnPc.FnForm.f_at; cbn [s_fx s_L s_A s_regs s_mem s_md]; rewrite Hra1; reflexivity|].
  unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk].
  split; [unfold NativeWorld.FnPc.FnForm.ret_std; cbn [s_fx s_L s_A s_regs s_mem s_md]; split; [split; [exact Hfrm1 | exact Hfp] | split; [exact Hpres | exact HMR1]]|].
  split; [exact SWk|].
  exists (HS L A (hmem (sc_stk Sct) regs mem m1) md). split.
  + unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md s_regs].
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|].
    intros x Hx Hns. assert (Hm : hmem (sc_stk Sct) regs mem m1 (Z_to_bv 64 x) = m1 (Z_to_bv 64 x)).
    { apply hmem_eq. rewrite u64_id by exact Hx. intros Hs. apply Hns. left. exact Hs. }
    destruct (mem_eq_at m1 _ x Hm) as [P1 P2]. split; [exact P1 | tauto].
  + fold regs1 in Hq0. rewrite Hq0. exact Hnull.
- (* free of a live block *)
  assert (Hcpre : call_pre B MR L A regs1 m1 md).
  { split; [exact HMR1|]. split; [exact HW|]. split; [exact HB|]. split; [rewrite Hra1; exact Hret|].
    rewrite Hsp1. split; [exact Hal|]. split; [lia|]. split; [exact Hsp63|].
    split; [intros x Hx; apply SW1; left; exact Hx|].
    split; [rewrite Htp1; exact Htp|].
    split; [intros x Hx; apply SW1; right; exact Hx|].
    intros Hf. rewrite (init_done_of_block A (pq, n) HW Hin) in Hf. discriminate. }
  eapply SR_mono.
  { apply (free_SR B MR (aa_free API) L A regs1 m1 md pq n Hcpre Hin).
    rewrite <- (Z_to_bv_bv_unsigned 64 (getr regs1 10%bv)). fold regs1 in Hqa. rewrite Hqa. reflexivity. }
  intros c' ([[] A'] & tr & Hcp1 & (L' & regs' & mem' & md' & -> & Hpost & (l1 & l2 & Eb1 & Eb2))). cbn [snd] in Hpost, Eb2.
  pose proof Hpost as (HMR' & HW' & HB' & Hly & Hstabl & Hpres' & Hvm & Hprot & Hbk & Hscr).
  change (ms_segs B) with zsegs in Hprot, Hbk, Hscr.
  exists (FS (fp_of ms1) L' A' regs' mem' md'). left.
  split; [unfold NativeWorld.FnPc.FnForm.f_at; cbn [s_fx s_L s_A s_regs s_mem s_md]; rewrite Hra1; reflexivity|].
  unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk].
  split.
  { unfold NativeWorld.FnPc.FnForm.ret_std; cbn [s_fx s_L s_A s_regs s_mem s_md]. split; [split; [exact Hfrm1 | exact Hfp]|].
    split; [intros r Hr; rewrite (Hpres' r Hr); exact (Hpres r Hr) | exact HMR']. }
  assert (HbE : forall x, ptr_addr L pq <= x < ptr_addr L pq + n -> x < alloc_ceiling).
  { intros x Hx. pose proof (mr_blocks_range B MR LAWS L A mem md pq n HMR Hin). lia. }
  split.
  { intros x Hx. destruct (scr_b regs x) eqn:Es.
    - exact (Hscr x (proj2 (SCE x) (proj1 (scr_b_ok regs x) Es))).
    - assert (Hn : ~ scratch_k B ALLOC_STACK regs x) by (intros X; apply scr_b_ok in X; congruence).
      assert (Hc : alloc_ceiling <= x < 2 ^ 64).
      { destruct Hx as [Hx|Hx]; [|exfalso; apply Hn; right; exact Hx]. unfold spZ in *. lia. }
      destruct (Hprot x (or_introl Hc)) as [_ F2].
      + intros Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR Ho). lia.
      + intros Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR' Ho). lia.
      + intros X. exact (Hn (proj1 (SCE x) X)).
      + intros X. pose proof (HbE x X). lia.
      + exact (proj1 F2 (SWk x Hx)). }
  set (hm := hm2 regs m1 mem').
  assert (HMin : forall x, 0 <= x < 2 ^ 64 -> scratch_k B ALLOC_STACK regs x ->
    mbyte zsegs hm x = mbyte zsegs m1 x /\ (writable_at zsegs m1 x <-> writable_at zsegs hm x)).
  { intros x Hx Hs. apply mem_eq_at. unfold hm, hm2. rewrite u64_id by exact Hx. rewrite (proj2 (scr_b_ok regs x) Hs). reflexivity. }
  assert (HMout : forall x, 0 <= x < 2 ^ 64 -> ~ scratch_k B ALLOC_STACK regs x ->
    mbyte zsegs hm x = mbyte zsegs mem' x /\ (writable_at zsegs mem' x <-> writable_at zsegs hm x)).
  { intros x Hx Hs. apply mem_eq_at. unfold hm, hm2. rewrite u64_id by exact Hx.
    destruct (scr_b regs x) eqn:Es; [exfalso; exact (Hs (proj1 (scr_b_ok regs x) Es)) | reflexivity]. }
  assert (Hincl : forall q0 sz, In (q0, sz) (user_blocks A) -> q0 <> pq -> In (q0, sz) (user_blocks A')).
  { intros q0 sz Hq0 Hne. rewrite Eb2. rewrite Eb1 in Hq0. apply in_app_iff in Hq0. apply in_app_iff.
    destruct Hq0 as [Hq0|[Hq0|Hq0]]; [left; exact Hq0 | exfalso; apply Hne; congruence | right; exact Hq0]. }
  assert (NSB : forall x, x < alloc_ceiling -> ~ in_img B x -> ~ scratch_k B ALLOC_STACK regs x).
  { intros x Hx Hni Hs. unfold scratch_k in Hs. destruct Hs as [Hs|Hs]; [unfold spZ, ALLOC_STACK in *; lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs)))]. }
  exists (HS L' A' hm md'). split.
  { unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md s_regs]. split; [reflexivity|]. split; [reflexivity|].
    split; [reflexivity|]. intros y0 Hy0 Hn. destruct (HMout y0 Hy0 (fun X => Hn (SKA y0 X))) as [P1 P2]. split; [exact P1 | symmetry; exact P2]. }
  apply (Hlive (HS L' A' hm md') (bv_unsigned (getr regs' 10%bv))).
  + unfold NativeWorld.FnPc.FnForm2.hframe, rng. cbn [h_L h_A h_mem h_md].
    split; [exact HW'|]. split; [exact HB'|]. split; [exact Hly|]. split; [exact Hstabl|]. split; [exact Hvm|].
    split.
    { intros x Hx No1 No2 NX Nfp.
      assert (Hr : 0 <= x < 2 ^ 64).
      { destruct Hx as [Hx|Hx]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range x Hx) as Hir. lia. }
      destruct (EQ x Hr Nfp) as [E1 E2].
      destruct (scr_b regs x) eqn:Es.
      - destruct (HMin x Hr (proj1 (scr_b_ok regs x) Es)) as [P1 P2]. split; [rewrite P1; exact E1|].
        split; [intros Wm0; exact (proj1 P2 (proj1 E2 Wm0)) | intros Wh; exact (proj2 E2 (proj2 P2 Wh))].
      - assert (Hn : ~ scratch_k B ALLOC_STACK regs x) by (intros X; apply scr_b_ok in X; congruence).
        destruct (HMout x Hr Hn) as [P1 P2].
        destruct (Hprot x Hx No1 No2 (fun X => Hn (proj1 (SCE x) X)) NX) as [F1 F2].
        split; [rewrite P1, F1; exact E1|].
        split; [intros Wm0; exact (proj1 P2 (proj1 F2 (proj1 E2 Wm0))) | intros Wh; exact (proj2 E2 (proj2 F2 (proj2 P2 Wh)))]. }
    intros p0 n0 i I1 I2 Hi Nfp.
    destruct (mr_blocks B MR LAWS L A mem md p0 n0 i HMR I1 Hi) as (_ & Hlo & Hhi & _).
    pose proof (ax_blocks_img AX L A mem md p0 n0 i HMR I1 Hi) as Hni.
    assert (Hr : 0 <= ptr_addr L p0 + i < 2 ^ 64) by lia.
    assert (Hlt : ptr_addr L p0 + i < alloc_ceiling) by lia.
    transitivity (mbyte zsegs mem' (ptr_addr L p0 + i)); [exact (proj1 (HMout _ Hr (NSB _ Hlt Hni)))|].
    rewrite (Hbk p0 n0 i I1 I2 Hi). exact (proj1 (EQ _ Hr Nfp)).
  + cbn [heap_steps h_A]. exists tr, A'. split; [exact Hin|]. split; [exact Hcp1|]. split; [exact HW'|].
    split; [exists l1, l2; split; [exact Eb1 | exact Eb2] | reflexivity].
  + cbn [h_md]. destruct Hvm as (vm' & ->). apply vm_only_vmmaps.
  + intros x Hx Hw Nb Ns Hloc. cbn [h_mem]. destruct (HMout x Hx Ns) as [P1 P2]. rewrite P1. apply and_comm. rewrite <- P2. apply and_comm.
    destruct Hloc as [(Hc & No) | (pb & nb & Hpb & Hne & Hlo & Hhi)].
    * assert (No' : ~ owned B L' A' x) by (intros Ho; pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR' Ho); lia).
      destruct (Hprot x (or_introl (conj Hc (proj2 Hx))) No No' (fun X => Ns (proj1 (SCE x) X)) Nb) as [F1 F2].
      split; [exact F1 | exact (proj1 F2 (HWR x Hw))].
    * pose proof (Hincl pb nb Hpb Hne) as Hpb'.
      split.
      { replace x with (ptr_addr L pb + (x - ptr_addr L pb)) by lia. apply (Hbk pb nb); [exact Hpb | exact Hpb' | lia]. }
      apply (present_writable B). replace x with (ptr_addr L' pb + (x - ptr_addr L pb)) by (rewrite (Hstabl pb nb Hpb Hpb'); lia).
      exact (proj1 (mr_blocks B MR LAWS L' A' mem' md' pb nb (x - ptr_addr L pb) HMR' Hpb' ltac:(lia))).
Qed.
End f.
(* Repeated diagnostic omitted; final audits are in finish/. *)
Lemma hmem_out : forall stk regs m0 m1 x, 0 <= x < 2 ^ 64 -> ~ (spZ regs - stk <= x < spZ regs) ->
  mbyte zsegs (hmem stk regs m0 m1) x = mbyte zsegs m1 x /\ (writable_at zsegs m1 x <-> writable_at zsegs (hmem stk regs m0 m1) x).
Proof. intros stk regs m0 m1 x Hx Hn. apply mem_eq_at. apply hmem_eq. rewrite u64_id by exact Hx. exact Hn. Qed.
Lemma hframe_mono {rc : RunCeil} : forall (fp fp' X : Z -> Prop) h h', (forall x, fp x -> fp' x) -> hframe fp X h h' -> hframe fp' X h h'.
Proof.
intros fp fp' X h h' Hm (H1 & H2 & H3 & H4 & H5 & H6 & H7). split; [exact H1|]. split; [exact H2|]. split; [exact H3|].
split; [exact H4|]. split; [exact H5|]. split.
- intros a Ha N1 N2 NX Nf. apply (H6 a Ha N1 N2 NX). intros F. exact (Nf (Hm a F)).
- intros p n i I1 I2 Hi Nf. apply (H7 p n i I1 I2 Hi). intros F. exact (Nf (Hm _ F)).
Qed.
Ltac regz HS1 r := lazymatch type of HS1 with st_okF _ ?E ?s1 ?ms1 =>
  let t := eval vm_compute in (sr_get (ss_regs s1) r) in
  let t' := eval vm_compute in (fold_bytes (ss_facts s1) (simp0 t)) in
  rewrite (reg_val E s1 ms1 r t t' HS1 eq_refl eq_refl eq_refl); cbn [svz] end.

End NativeWorldImage.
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
Open Scope Z_scope.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Sound DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From ProofKit.Reusable Require Import YO0c.
From NativeWorld.Exp Require DrvKSound DrvKSoundW DrvLRSoundW DrvJ2Sound.
From Skel Require Import SkCut.
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvPost DrvLRRel LeafSite.
From NativeWorld.Exp Require DrvFSound DrvFRel.
From NativeWorld.Lib.Reusable Require YN0i.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
From NativeWorld.FnPc Require Import FgDefs FgSound FgLib CLang FnOwn.
Ltac regz HS1 r := lazymatch type of HS1 with st_okF _ ?E ?s1 ?ms1 =>
  let t := eval vm_compute in (sr_get (ss_regs s1) r) in
  let t' := eval vm_compute in (fold_bytes (ss_facts s1) (simp0 t)) in
  rewrite (reg_val E s1 ms1 r t t' HS1 eq_refl eq_refl eq_refl); cbn [svz] end.
