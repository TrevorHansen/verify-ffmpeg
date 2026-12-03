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
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnSite.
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
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation C_av_freep := (@NativeWorld.FnPc.FnAvFreep2.C_av_freep native_image_ctx) (only parsing).
Local Notation FREE_POST_ok := (@NativeWorld.Exp.DrvPost.FREE_POST_ok native_image_ctx) (only parsing).
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HI1 := (@NativeWorld.Lib.Reusable.YN06.HI1 native_image_ctx) (only parsing).
Local Notation HL1 := (@NativeWorld.Lib.Reusable.YN0n.HL1 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hbs := (@NativeWorld.Exp.ReaY02.Hbs native_image_ctx) (only parsing).
Local Notation Hctx := (@NativeWorld.Lib.Reusable.YN1s.Hctx native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Inv2_factsU := (@NativeWorld.Exp.DrvWSound.Inv2_factsU native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation MR_RUN_ok := (@NativeWorld.Exp.DrvMR.MR_RUN_ok native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_holds := (@NativeWorld.FnPc.FnForm.fc_holds native_image_ctx) (only parsing).
Local Notation fc_holds_use := (@NativeWorld.FnPc.FnForm.fc_holds_use native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_check_mono := (@NativeWorld.Exp.Drv6S1.free_check_mono native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation free_hints_spec := (@NativeWorld.Exp.DrvSound.free_hints_spec native_image_ctx) (only parsing).
Local Notation free_post_hw := (@NativeWorld.Lib.Reusable.YL1b.free_post_hw native_image_ctx) (only parsing).
Local Notation freep2_pre := (@NativeWorld.FnPc.FnAvFreep2.freep2_pre native_image_ctx) (only parsing).
Local Notation freep2_ret := (@NativeWorld.FnPc.FnAvFreep2.freep2_ret native_image_ctx) (only parsing).
Local Notation mbyte_wrap := (@NativeWorld.FnPc.FnSite.mbyte_wrap native_image_ctx) (only parsing).
Local Notation mem_ok_ext := (@NativeWorld.FnPc.FnSite.mem_ok_ext native_image_ctx) (only parsing).
Local Notation rel_envL := (@NativeWorld.Exp.DrvLRRel.rel_envL native_image_ctx) (only parsing).
Local Notation rel_frameL := (@NativeWorld.Exp.DrvLRRel.rel_frameL native_image_ctx) (only parsing).
Local Notation rel_freeL := (@NativeWorld.Exp.DrvLRRel.rel_freeL native_image_ctx) (only parsing).
Local Notation st_ok_mkst := (@NativeWorld.Lib.Reusable.YN1d.st_ok_mkst native_image_ctx) (only parsing).
Local Notation wr8_sound := (@NativeWorld.FnPc.FnBase.wr8_sound native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation wr_not_owned := (@NativeWorld.FnPc.FnSite.wr_not_owned native_image_ctx) (only parsing).
Local Notation writable_wrap := (@NativeWorld.FnPc.FnSite.writable_wrap native_image_ctx) (only parsing).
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
From NativeWorld.Exp Require DrvFSound.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2.
(* FnSiteR: the HEAP-CHANGING call rule (2026-11-12, resource-contracts job).
   free_post_inv   the generic step: at a symbolic state at libc free's entry whose a0 is a ghost block (the
                   drivers' free_hints / free_check), a concrete result that satisfies libc free's POSTCONDITION
                   from this state (call_post with the block exempt, the live list minus the block, a path of
                   the allocator model) re-establishes the harness invariant at the drivers' own return pattern
                   free_state, with the block dropped from the ghost heap.  This is the drivers' CUFree case with
                   the execution of free replaced by a postcondition: the kit's free_post_hw, rel_freeL and
                   FREE_POST_ok are applied unchanged.
   freepR_site     av_freep's contract (FnAvFreep2.C_av_freep, extended form) at a harness call site whose pointer
                   slot holds a live ghost block: the contract's intermediate state (the 8 bytes at p zeroed, a0 =
                   the block) is rebuilt as a symbolic state by the kit's symbolic store (sstore_sound) and
                   register splice (st_ok_splice_havoc), and free_post_inv does the rest.  Neither av_freep's nor
                   free's code is used: only the contract.  The continuation receives the invariant at the return
                   pattern AND the transfer of the resource invariant RK across the free (RK_free on the
                   contract's allocator path). *)

Lemma st_okF_refx : forall E S (fxA fxB : FPState) regs pc mem,
  st_okF zsegs E S (@mkst fxA regs pc mem (seg_rom zsegs)) ->
  (forall r, reg_get (@fp_regs fxB) r = reg_get (@fp_regs fxA) r) -> frm_zero (@fp_csr fxB) ->
  st_okF zsegs E S (@mkst fxB regs pc mem (seg_rom zsegs)).
Proof.
intros E S fxA fxB regs pc mem (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9) Hr Hf.
split; [intros r; cbn [ms_fregs mkst]; rewrite Hr; exact (H1 r)|].
split; [exact H2|]. split; [exact H3|]. split; [exact H4|]. split; [exact Hf|]. split; [exact H6|].
split; [exact H7|]. split; [exact H8 | exact H9].
Qed.

(* the symbolic value of the 8-byte slot at base n, offset o *)
Definition is_val8 (o : Z) (c : chunk) : bool := (c_off c =? o) && match c_val c with CVal w _ => N.eqb w 8 | _ => false end.
Definition ptr_chunk (rs : smem) (n : nat) (o : Z) : option sv :=
  match List.find (fun r => obase_eqb (r_base r) (Some n) && existsb (is_val8 o) (r_chunks r)) rs with
  | Some r => match List.find (is_val8 o) (r_chunks r) with
              | Some c => match c_val c with CVal _ v => Some v | _ => None end
              | None => None
              end
  | None => None
  end.
Lemma ptr_chunk_sound : forall E m rs n o v, mem_ok zsegs E m rs -> ptr_chunk rs n o = Some v ->
  word_mem zsegs m (base_val E (Some n) + o) (bv_unsigned (sv_denot E v)).
Proof.
intros E m rs n o v HM H. unfold ptr_chunk in H.
destruct (List.find _ rs) as [r|] eqn:Hr; [|discriminate].
apply find_some in Hr as [Hin Hc]. apply andb_prop in Hc as [Hb _]. apply obase_eqb_eq in Hb.
destruct (List.find (is_val8 o) (r_chunks r)) as [c|] eqn:Hcf; [|discriminate].
apply find_some in Hcf as [Hcin Hcc]. unfold is_val8 in Hcc. apply andb_prop in Hcc as [Ho Hv]. apply Z.eqb_eq in Ho.
destruct (c_val c) as [w v0 | ? | ? | ? ? ?] eqn:Hcv; try discriminate. apply N.eqb_eq in Hv. subst w. injection H as ->.
destruct (mem_ok_region zsegs E m rs r HM Hin) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
specialize (Hch c Hcin). rewrite Hb in Hch. intros k Hk.
destruct (Hch (Z.of_nat k)) as (b & Hb1 & Hb2). { unfold c_len. rewrite Hcv. cbn [cv_len]. lia. }
rewrite Hcv in Hb1. cbn [cbyte] in Hb1. injection Hb1 as <-. rewrite Ho in Hb2. rewrite Hb2. f_equal. symmetry.
apply le_byte_of_word. exact Hk.
Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

(* ---------- the generic step: libc free's postcondition at a free site ---------- *)
Lemma free_post_inv : forall E s1 ms1 md L A gs k fi regs' mem' md' L' A' tr p n,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E s1 ms1 md L A (gbx E gs) k ->
  free_hints s1 k = Some fi -> free_check s1 fi k (gbL (ss_facts s1) gs) = true ->
  gs_atoms_lt k gs = true ->
  blk_size (gbx E gs) (fi_kb fi) = Some n -> In (p, n) (user_blocks A) -> ptr_addr L p = bv_unsigned (ew E (fi_kb fi)) ->
  call_post B MR L A (ms_regs ms1) (ms_mem ms1) md (fun a => ptr_addr L p <= a < ptr_addr L p + n) L' A' regs' mem' md' ->
  (exists b1 b2, user_blocks A = b1 ++ (p, n) :: b2 /\ user_blocks A' = b1 ++ b2) ->
  cpath (free (Some p) A) tr (tt, A') ->
  exists E2, env_agree k E E2 /\
    InvLW API E0 mem0 md0 L0 A0 gb0 STK E2 (free_state s1 fi k)
      (@mkst (fp_of ms1) regs' (getr (ms_regs ms1) 1%bv) mem' (seg_rom zsegs)) md' L' A'
      (gbx E2 (drop_gs (fi_kb fi) gs)) (k + KSTEP) /\
    length (drop_gs (fi_kb fi) gs) = pred (length gs).
Proof.
intros E s1 ms1 md L A gs k fi regs' mem' md' L' A' tr p n HI1 Hfi Hfc0 Hga Hbsz Hp Hpa Hpost Hsplit Hpath.
pose proof HI1 as (((HS1 & HSA1 & HMR1 & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
pose proof (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 HI1)) as HG.
pose proof (free_check_mono _ _ s1 fi k (gbL_le E _ gs HG) Hfc0) as Hfc.
set (gb := gbx E gs) in *.
destruct (free_hints_spec s1 k fi Hfi) as (Hfold & Hst2).
pose proof Hfc as Hfc'. unfold NativeWorld.Exp.DrvDefs.free_check in Hfc'.
apply andb_prop in Hfc' as [Hfc' _]. apply andb_prop in Hfc' as [Hfc' _]. apply andb_prop in Hfc' as [_ Hck].
pose proof HH as HH0. destruct HH as (HH1 & HND & HDA).
pose proof (st_okF_to_legacy zsegs E s1 ms1 HS1) as HL1.
destruct (site_check_hw_sound B _ _ _ _ _ _ _ _ Hck) as (Hpc & Hra & Hrv & Hcp & _).
pose proof (@ProofKit.Reusable.YP03.st_ok_mkst zsegs (fp_of ms1) E s1 ms1 HL1 Hrv) as Hshape.
destruct (@call_pre_intro (fp_of ms1) rc B MR E s1 ms1 L A md (fi_sp fi) HL1 HSA1 HMR1 HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcp) as (Hpre & Hsp & Hsplo).
assert (Hblks : forall kb sz, In (kb, sz) (drop_gb (fi_kb fi) gb) ->
  exists q, In (q, sz) (user_blocks A) /\ ptr_addr L q = bv_unsigned (ew E kb) /\ q <> p).
{ intros kb' sz Hin. unfold drop_gb in Hin. apply filter_In in Hin as [Hin Hne]. cbn [fst] in Hne.
  apply negb_true_iff in Hne. apply Nat.eqb_neq in Hne.
  destruct (HH1 kb' sz Hin) as (_ & _ & q & Hq & Hqa). exists q. split; [exact Hq|]. split; [exact Hqa|].
  intros ->. apply (HDA kb' sz (fi_kb fi) n Hin (blk_size_In _ _ _ Hbsz) Hne). rewrite <- Hqa, <- Hpa. reflexivity. }
assert (HL1' : @st_ok zsegs (fp_of ms1) E s1 (@mkst (fp_of ms1) (ms_regs ms1) (Z_to_bv 64 FREE_PC) (ms_mem ms1) (seg_rom zsegs))).
{ rewrite Hshape in HL1. rewrite Hpc in HL1. exact HL1. }
destruct ((@NativeWorld.Lib.Reusable.YL1b.free_post_hw native_image_ctx) (fp_of ms1) rc B API AX E s1 ms1 md L A p n (fi_sp fi) DKEEP (drop_gb (fi_kb fi) gb) k (fi_l1 fi)
  (fi_rs2 fi) (fi_ra fi) regs' mem' md' L' A' HL1' HSA1 Hck Hst2 HMR1 Hp Hsp Hsplo Hblks Hpost Hsplit)
  as (g & HS2 & HSA2 & HMR' & HW' & HB' & Hvm & Hkeep & Hhi & Hbk).
assert (FA : forall a, (alloc_ceiling <= a < 2 ^ 64 \/ (in_img B a /\ ~ static_owned B a /\ ~ (ms_ctx B <= a < ms_ctx B + CTX_SIZE))) ->
  ~ (bv_unsigned (ew E 0) + fi_sp fi - ALLOC_STACK <= a < bv_unsigned (ew E 0) + fi_sp fi) ->
  ~ (errno_addr B <= a < errno_addr B + 4) ->
  mbyte zsegs mem' a = mbyte zsegs (ms_mem ms1) a /\ (writable_at zsegs (ms_mem ms1) a <-> writable_at zsegs mem' a)).
{ intros a Ha Hns Hne.
  destruct Hpost as (_ & _ & _ & _ & _ & _ & _ & Hfr & _).
  destruct (Hfr a) as [F1 F2].
  + destruct Ha as [Ha|(Ha & _)]; [left; exact Ha | right; exact Ha].
  + intros Ho. destruct Ha as [Ha|(Ha & Hst & Hctx)].
    * pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR1 Ho). lia.
    * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L A (ms_mem ms1) md a HMR1 Ha Ho)) | exact (Hst Ho)].
  + intros Ho. destruct Ha as [Ha|(Ha & Hst & Hctx)].
    * pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR' Ho). lia.
    * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L' A' mem' md' a HMR' Ha Ho)) | exact (Hst Ho)].
  + unfold scratch, spZ. rewrite Hsp. intros [Hs|Hs]; [exact (Hns Hs) | exact (Hne Hs)].
  + intros He. destruct (mr_blocks B MR LAWS L A (ms_mem ms1) md p n (a - ptr_addr L p) HMR1 Hp ltac:(lia)) as (_ & _ & Hhi' & _).
    destruct Ha as [Ha|(Ha & _)]; [lia|].
    apply (ax_blocks_img AX L A (ms_mem ms1) md p n (a - ptr_addr L p) HMR1 Hp ltac:(lia)).
    replace (ptr_addr L p + (a - ptr_addr L p)) with a by lia. exact Ha.
  + split; [exact F1 | exact F2]. }
assert (FS : forall a, (bv_unsigned (ew E 0) + fi_sp fi - ALLOC_STACK <= a < bv_unsigned (ew E 0) + fi_sp fi) \/
  (errno_addr B <= a < errno_addr B + 4) -> writable_at zsegs mem' a).
{ intros a Ha. destruct Hpost as (_ & _ & _ & _ & _ & _ & _ & _ & _ & Hscr). apply Hscr.
  unfold scratch, spZ. rewrite Hsp. exact Ha. }
set (ms' := @mkst (fp_of ms1) regs' (getr (ms_regs ms1) 1%bv) mem' (seg_rom zsegs)).
set (E2 := post_env E k regs' g).
assert (HA2 : env_agree k E E2) by apply post_env_agree.
pose proof (rel_freeL API E0 mem0 md0 L0 A0 gb0 STK 1 E s1 (ms_mem ms1) md L A gb k fi p n A' L' mem' md'
  regs' g HRel HH0 HMR1 Hfi Hfc Hbsz Hp Hpa Hvm Hsplit Hkeep Hbk FA FS) as HRP.
assert (Hlen : length (drop_gs (fi_kb fi) gs) = pred (length gs)).
{ apply NativeWorld.Exp.DrvFSound.length_drop_gsF.
  - rewrite <- (map_fst_gbx E gs). exact HND.
  - rewrite <- (map_fst_gbx E gs). fold gb. apply (in_map fst _ (fi_kb fi, n)). exact (blk_size_In _ _ _ Hbsz). }
assert (HCN' : (length (user_blocks A') <= length (user_blocks A0) + length (drop_gb (fi_kb fi) gb))%nat).
{ unfold gb. rewrite <- gbx_drop, length_gbx, Hlen. unfold gb in HCN. rewrite length_gbx in HCN.
  destruct Hsplit as (b1 & b2 & Hb1 & Hb2). rewrite Hb2. rewrite Hb1 in HCN.
  rewrite length_app in *. cbn [length] in *. lia. }
exists E2. split; [exact HA2|]. split; [|exact Hlen].
rewrite gbx_drop, (gbx_agree k E _ gs HA2 Hga). fold gb. split; [split|].
- exact (FREE_POST_ok API TABS E s1 ms1 md L A gb k fi p n A' L' ms' md' g (proj1 (proj1 HI1)) Hfi Hfc Hbsz Hp Hpa HS2 HSA2 HMR' HW' HB' Hsplit Hkeep).
- exact (free_keeps_init_done (Some p) A tr tt A' Hid (cpath_yields _ _ _ Hpath)).
- split; [exact HRP|]. split; [exact (savok_agreeW E0 E E2 k HSV HA2 HKL)|]. split; [lia|]. exact HCN'.
Qed.

(* ---------- av_freep's contract at a site that frees a live ghost block ---------- *)
Variable AVFP : Z.
Hypothesis FREEP : fc_holds (C_av_freep API) AVFP.

Definition CS14 : list reg := [5;6;7;11;12;13;14;15;16;17;28;29;30;31]%bv.
(* the symbolic state at the jump into free: pc = free, ra as at entry, a0 = the slot's value, the other caller-saved
   registers fresh atoms k .. k+13, the 8 bytes of the slot zero *)
Definition freepR_mid (ss : sstate) (ra : Z) (k : nat) (vq : sv) (rs1 : smem) : sstate :=
  mkSST FREE_PC (sr_sets (ss_regs ss) ([(1%bv, SLit ra); (10%bv, vq)] ++ junk_upd k CS14)) (ss_fregs ss) rs1 None (ss_facts ss).
Definition freepR_parts (ss : sstate) (ra : Z) (k : nat) : option (sstate * fr_info) :=
  match sr_get (ss_regs ss) 10 with
  | SOff n o =>
    match ptr_chunk (ss_mem ss) n o, sstore (ss_mem ss) (Some n) o SZ8 (SLit 0) with
    | Some vq, Some rs1 =>
      let sm := freepR_mid ss ra k vq rs1 in
      match free_hints sm (k + KSTEP) with Some fi => Some (sm, fi) | None => None end
    | _, _ => None
    end
  | _ => None
  end.
Definition freepR_check (ss : sstate) (gs : list (nat * sv)) (ra : Z) (k : nat) : bool :=
  (ss_pc ss =? AVFP) && match ss_resv ss with None => true | Some _ => false end &&
  sv_eqb (sr_get (ss_regs ss) 1) (SLit ra) && bv_eqb (v_jalr (Z_to_bv 64 ra) 0) (Z_to_bv 64 ra) &&
  ss_atoms_lt k ss && regs_atoms_lt k (ss_fregs ss) && gs_atoms_lt k gs && gs_atoms_lt (k + KSTEP) gs &&
  wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) &&
  match sr_get (ss_regs ss) 10 with
  | SOff n o => wr8 (ss_mem ss) (Some n) o &&
    match ptr_chunk (ss_mem ss) n o, sstore (ss_mem ss) (Some n) o SZ8 (SLit 0) with
    | Some vq, Some rs1 =>
      let sm := freepR_mid ss ra k vq rs1 in
      sv_atoms_lt k vq && mem_atoms_lt k rs1 &&
      match free_hints sm (k + KSTEP) with
      | Some fi => free_check sm fi (k + KSTEP) (gbL (ss_facts ss) gs) &&
                   sv_eqb (fold_bytes (ss_facts ss) vq) (SOff (fi_kb fi) 0) && call_pre_check B ss (fi_sp fi)
      | None => false
      end
    | _, _ => false
    end
  | _ => false
  end.
(* the return pattern (the drivers' free_state of the intermediate state) and the ghost heap after the call *)
Definition freepR_state (ss : sstate) (ra : Z) (k : nat) : sstate :=
  match freepR_parts ss ra k with Some (sm, fi) => free_state sm fi (k + KSTEP) | None => ss end.
Definition freepR_gs (ss : sstate) (ra : Z) (k : nat) (gs : list (nat * sv)) : list (nat * sv) :=
  match freepR_parts ss ra k with Some (sm, fi) => drop_gs (fi_kb fi) gs | None => gs end.

Theorem freepR_site : forall E ss ms md L A gs k ra T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  freepR_check ss gs ra k = true ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (freepR_state ss ra k) ms' md' L' A' (gbx E' (freepR_gs ss ra k gs)) (k + KSTEP + KSTEP) ->
     (forall hmax Lm Ub, RK hmax Lm Ub A (length gs) -> RK hmax Lm Ub A' (length (freepR_gs ss ra k gs))) ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E ss ms md L A gs k ra T HI Hck HK.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
unfold freepR_check in Hck. repeat rewrite andb_true_iff in Hck.
destruct Hck as (((((((((Hpc & Hrv) & Hra) & Hjr) & Hat) & Hfat) & Hga) & Hga2) & Hwr0) & Ha0).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra. apply bv_eqb_eq in Hjr.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
unfold freepR_state, freepR_gs, freepR_parts in HK.
destruct (sr_get (ss_regs ss) 10) as [| n o | | | | | | | | |] eqn:Hr10; try discriminate Ha0.
apply andb_prop in Ha0 as [Hw8 Ha0].
destruct (ptr_chunk (ss_mem ss) n o) as [vq|] eqn:Hpch; [|discriminate Ha0].
destruct (sstore (ss_mem ss) (Some n) o SZ8 (SLit 0)) as [rs1|] eqn:Hsto; [|discriminate Ha0].
cbv zeta in Ha0, HK.
apply andb_prop in Ha0 as [Ha0 Hfh]. apply andb_prop in Ha0 as [Hvqat Hrs1at].
set (sm := freepR_mid ss ra k vq rs1) in *.
destruct (free_hints sm (k + KSTEP)) as [fi|] eqn:Hfi; [|discriminate Hfh].
apply andb_prop in Hfh as [Hfh Hcpc]. apply andb_prop in Hfh as [Hfc0 Hfq]. apply sv_eqb_eq in Hfq.
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG) _ _ _ Hwr0) as Hwr.
pose proof (st_okF_mkst zsegs E ss ms HS Hrv') as Hshape. rewrite Hpc in Hshape.
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
set (p := base_val E (Some n) + o).
destruct (wr8_sound E mem (ss_mem ss) (Some n) o HM Hw8) as (Hp0 & Hp8 & Hw).
fold p in Hp0, Hp8, Hw.
assert (G10 : getr regs 10%bv = Z_to_bv 64 p).
{ unfold regs. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite Hr10. reflexivity. }
assert (G1 : getr regs 1%bv = Z_to_bv 64 ra).
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
set (q := sv_denot E vq).
pose proof (ptr_chunk_sound E mem (ss_mem ss) n o vq HM Hpch) as Hqm. fold p q in Hqm.
(* the ghost block *)
set (gb := gbx E gs) in *.
pose proof (free_check_mono _ _ sm fi (k + KSTEP) (gbL_le E _ gs HG) Hfc0) as Hfc.
fold gb in Hfc. pose proof Hfc as Hfc'. unfold NativeWorld.Exp.DrvDefs.free_check in Hfc'.
apply andb_prop in Hfc' as [Hfc' _]. apply andb_prop in Hfc' as [Hfc' _]. apply andb_prop in Hfc' as [Hbs _].
destruct (blk_size gb (fi_kb fi)) as [nb|] eqn:Hbsz; [|discriminate Hbs]. clear Hbs.
pose proof HH as (HH1 & HND & HDA).
destruct (HH1 (fi_kb fi) nb (blk_size_In _ _ _ Hbsz)) as (Hkbk & _ & pb & Hpb & Hpba).
assert (Hqa : bv_unsigned q = ptr_addr L pb).
{ unfold q. rewrite <- (fold_bytes_sound E (ss_facts ss) vq HG), Hfq, denot_off0. symmetry. exact Hpba. }
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl.
destruct (@call_pre_intro (fp_of ms) rc B MR E ss ms L A md (fi_sp fi) HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpc) as (Hcpre & _ & _).
fold regs mem in Hcpre.
(* the contract *)
set (s := FS (fp_of ms) L A regs mem md).
assert (Hpre : NativeWorld.FnPc.FnForm.fc_pre (C_av_freep API) s (p, q, Some (pb, nb))).
{ unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnAvFreep2.freep2_pre, s. cbn [s_fx s_L s_A s_regs s_mem s_md].
  split; [exact Hfrm|]. split; [exact G10|].
  split.
  { split; [exact Hp0|]. split; [exact Hp8|]. intros i Hi. split; [exact (proj1 (Hw i Hi))|].
    exact (wr_not_owned API AX E _ _ k L A mem md _ HH HMR HG HSA Hwr _ (proj2 (Hw i Hi))). }
  split; [exact Hqm|]. split; [exact HMR|]. split; [rewrite G1; exact Hjr|].
  split; [exact Hpb|]. split; [exact Hqa | exact Hcpre]. }
rewrite Hshape. fold regs mem.
change (mkCfg (mkst regs (Z_to_bv 64 AVFP) mem (seg_rom zsegs)) md) with (f_entry AVFP s).
apply (fc_holds_use (C_av_freep API) AVFP s (p, q, Some (pb, nb)) T FREEP Hpre); [|intros s' xpc []].
intros [fx' L' A' regs' mem' md'] Hret. unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, fc_ret, NativeWorld.FnPc.FnAvFreep2.freep2_ret, s in Hret.
cbn [s_fx s_L s_A s_regs s_mem s_md] in Hret.
destruct Hret as (((Hfk & Hfz) & Hpres & HMR') & regs1 & mem1 & Hfe & Hbz & Hwz & Hpres1 & Hra1 & Ha01 & Hpost & Hheap).
cbn [heap_steps] in Hheap. destruct Hheap as (tr & A1 & _ & Hcp & HW1 & Hsplit & EA). subst A1.
unfold NativeWorld.FnPc.FnForm.f_at, s. cbn [s_fx s_L s_A s_regs s_mem s_md]. rewrite G1.
(* the intermediate state as a symbolic state *)
assert (Hfr1 : forall x : word, ~ (p <= bv_unsigned x < p + 8) -> mem1 x = mem x) by (intros x Hx; exact (Hfe x Hx)).
destruct (sstore_sound zsegs E mem (ss_mem ss) (Some n) o SZ8 (SLit 0) rs1 HM Hsto) as (_ & HMw). fold p in HMw.
set (zs := st_bytes (nbytes SZ8) (sv_denot E (SLit 0))) in *.
assert (Hzl : length zs = 8%nat) by reflexivity.
assert (Hzs : forall i, (i < 8)%nat -> nth_error zs i = Some (Z_to_bv 8 0)).
{ intros i Hi. unfold zs, st_bytes. cbn [nbytes]. rewrite nth_error_zbytes by exact Hi.
  change (bv_unsigned (sv_denot E (SLit 0))) with 0. rewrite Z.shiftr_0_l. reflexivity. }
assert (Hmb : forall a, mbyte zsegs mem1 a = mbyte zsegs (wbytes mem (Z_to_bv 64 p) zs) a).
{ intros a. rewrite (mbyte_wrap mem1 a), (mbyte_wrap (wbytes mem (Z_to_bv 64 p) zs) a). set (x := Z_to_bv 64 a).
  pose proof (bv_unsigned_in_range _ x) as Hx. change (bv_modulus 64) with (2 ^ 64) in Hx.
  destruct (Z_le_dec p (bv_unsigned x)) as [H1|H1]; [destruct (Z_lt_dec (bv_unsigned x) (p + 8)) as [H2|H2]|].
  - rewrite (YN2e.wbytes_mbyte_in zsegs zs mem p (bv_unsigned x)) by (rewrite ?Hzl; lia).
    rewrite Hzs by lia. replace (bv_unsigned x) with (p + (bv_unsigned x - p)) at 1 by lia. apply Hbz. lia.
  - rewrite (YN2e.wbytes_mbyte_out zsegs zs mem p (bv_unsigned x)) by (rewrite ?Hzl; lia).
    unfold mbyte. rewrite Z_to_bv_bv_unsigned, (Hfr1 x ltac:(lia)). reflexivity.
  - rewrite (YN2e.wbytes_mbyte_out zsegs zs mem p (bv_unsigned x)) by (rewrite ?Hzl; lia).
    unfold mbyte. rewrite Z_to_bv_bv_unsigned, (Hfr1 x ltac:(lia)). reflexivity. }
assert (Hmw : forall a, writable_at zsegs (wbytes mem (Z_to_bv 64 p) zs) a -> writable_at zsegs mem1 a).
{ intros a Ha. apply writable_wrap. apply writable_wrap in Ha. set (x := Z_to_bv 64 a) in *.
  pose proof (bv_unsigned_in_range _ x) as Hx. change (bv_modulus 64) with (2 ^ 64) in Hx.
  destruct (Z_le_dec p (bv_unsigned x)) as [H1|H1]; [destruct (Z_lt_dec (bv_unsigned x) (p + 8)) as [H2|H2]|].
  - replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia. apply Hwz. lia.
  - unfold writable_at, wview in Ha |- *. rewrite Z_to_bv_bv_unsigned in Ha |- *. rewrite (Hfr1 x ltac:(lia)).
    rewrite <- (Z_to_bv_bv_unsigned 64 x) in Ha at 1.
    rewrite (YN2e.wbytes_other zs mem p (bv_unsigned x)) in Ha by (rewrite ?Hzl; lia).
    rewrite Z_to_bv_bv_unsigned in Ha. exact Ha.
  - unfold writable_at, wview in Ha |- *. rewrite Z_to_bv_bv_unsigned in Ha |- *. rewrite (Hfr1 x ltac:(lia)).
    rewrite <- (Z_to_bv_bv_unsigned 64 x) in Ha at 1.
    rewrite (YN2e.wbytes_other zs mem p (bv_unsigned x)) in Ha by (rewrite ?Hzl; lia).
    rewrite Z_to_bv_bv_unsigned in Ha. exact Ha. }
pose proof (mem_ok_ext E _ mem1 rs1 Hmb Hmw HMw) as HM1.
assert (Hskel : skeleton rs1 = skeleton (ss_mem ss)) by (exact (store_region_skeleton _ _ _ _ _ _ Hsto)).
assert (Hframe : frame_of E (ss_mem ss) mem mem1).
{ intros x Hx. apply Hfr1. intros Hin. apply Hx.
  replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia. exact (proj2 (Hw (bv_unsigned x - p) ltac:(lia))). }
pose proof (NativeWorld.Exp.DrvMR.MR_RUN_ok MR LAWS AX E _ gb k L A mem mem1 md (ss_mem ss) rs1 HH HMR HG HSA Hwr Hframe Hskel HM1) as HMR1.
set (E1 := havoc E k (map (getr regs1) CS14)).
assert (HA : env_agree k E E1) by apply env_agree_havoc.
rewrite Hshape in HSl. fold regs mem in HSl.
pose proof (@st_ok_splice_havoc (fp_of ms) zsegs k E ss regs regs1 _ FREE_PC mem mem1 rs1 [(1%bv, SLit ra); (10%bv, vq)] CS14 HSl Hat
  ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity)
  ltac:(cbn [forallb snd]; rewrite Hvqat; reflexivity) Hrs1at) as HSP.
assert (Hsame : forall r, reg_in r (map fst [(1%bv : reg, SLit ra); (10%bv : reg, vq)] ++ CS14) = false -> getr regs1 r = getr regs r).
{ intros r Hr. destruct (reg_cases r) as (j & Hj & ->).
  do 32 (destruct j as [|j]; [first
    [ exfalso; vm_compute in Hr; discriminate Hr
    | lazymatch goal with |- getr _ (Z_to_bv 5 (Z.of_nat ?m)) = _ =>
        let z := eval vm_compute in (Z.of_nat m) in exact (Hpres1 z ltac:(unfold callee_saved; lia)) end
    | reflexivity ] |]). lia. }
assert (Hupd : Forall (fun p0 : reg * sv => bv_eqb (fst p0) 0 = false /\ getr regs1 (fst p0) = sv_denot E (snd p0))
  [(1%bv, SLit ra); (10%bv, vq)]).
{ constructor; [|constructor; [|constructor]]; cbn [fst snd].
  - split; [reflexivity|]. rewrite Hra1, G1. reflexivity.
  - split; [reflexivity|]. exact Ha01. }
specialize (HSP Hsame Hupd HM1). fold E1 in HSP.
set (msm := @mkst (fp_of ms) regs1 (Z_to_bv 64 FREE_PC) mem1 (seg_rom zsegs)) in *.
assert (HSm : st_okF zsegs E1 sm msm).
{ apply (@st_ok_to_F zsegs (fp_of ms)).
  - exact HSP.
  - exact (fregs_ok_agree k E E1 _ _ HA Hfat (st_okF_fregs_ok zsegs E ss ms HS)).
  - exact Hfrm. }
pose proof (rel_frameL API AX E0 mem0 md0 L0 A0 gb0 STK 1 E (ss_mem ss) rs1 mem mem1 md L A gb k
  HRel HMR HH Hframe Hskel HM1) as HRel1.
pose proof (rel_envL API AX E0 mem0 md0 L0 A0 gb0 STK 1 E E1 rs1 mem1 md L A gb k (k + KSTEP)
  HRel1 HMR1 HH HA (Nat.le_add_r k KSTEP) Hrs1at) as HRel2.
assert (Hgbx1 : gbx E1 gs = gb) by exact (gbx_agree k E E1 gs HA Hga).
assert (HIm : InvLW API E0 mem0 md0 L0 A0 gb0 STK E1 sm msm md L A (gbx E1 gs) (k + KSTEP)).
{ rewrite Hgbx1. split; [split; [|exact Hid]|].
  - split; [exact HSm|]. split; [exact (stack_anchored_agree_ss k E E1 ss HA Hat HSA)|]. split; [exact HMR1|].
    split; [exact HW|]. split; [exact HB|].
    exact (NativeWorld.Exp.Drv5Lem.HeapInv_agree E E1 L A gb k (k + KSTEP) HH HA ltac:(lia)).
  - split; [exact HRel2|]. split; [exact (savok_agreeW E0 E E1 k HSV HA HKL)|]. split; [lia|]. exact HCN. }
assert (Hew : ew E1 (fi_kb fi) = ew E (fi_kb fi)) by (exact (proj1 HA (fi_kb fi) Hkbk)).
destruct (free_post_inv E1 sm msm md L A gs (k + KSTEP) fi regs' mem' md' L' A' tr pb nb HIm Hfi Hfc0 Hga2
  ltac:(rewrite Hgbx1; exact Hbsz) Hpb ltac:(rewrite Hew; exact Hpba) Hpost Hsplit Hcp) as (E2 & HA2 & HI2 & Hlen).
apply (HK E2 (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) md' L' A').
- destruct HA as [HAw HAd]. destruct HA2 as [HA2w HA2d]. split; [|congruence].
  intros j Hj. rewrite (HA2w j ltac:(lia)). exact (HAw j Hj).
- destruct HI2 as (((HS2 & R2) & Hid2) & R3).
  assert (Era : getr (ms_regs msm) 1%bv = Z_to_bv 64 ra) by (unfold msm; cbn [ms_regs mkst]; rewrite Hra1; exact G1).
  rewrite Era in HS2.
  split; [split; [split; [|exact R2]|exact Hid2]|exact R3].
  apply (st_okF_refx E2 _ (fp_of msm) fx' regs' (Z_to_bv 64 ra) mem' HS2); [|exact Hfk].
  intros r. rewrite Hfz. reflexivity.
- intros hmax Lm Ub HRK. rewrite Hlen.
  exact (RK_free hmax Lm Ub A (length gs) pb nb tr tt A' HRK Hpb Hcp HW1 Hsplit).
Qed.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
