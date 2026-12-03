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
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnFreepG.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteF.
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
Local Notation C_av_freep := (@NativeWorld.FnPc.FnAvFreep2.C_av_freep native_image_ctx) (only parsing).
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation MR_RUN_ok := (@NativeWorld.Exp.DrvMR.MR_RUN_ok native_image_ctx) (only parsing).
Local Notation SCR := (@NativeWorld.Lib.Reusable.YN1u.SCR native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation av_freep_ok2 := (@NativeWorld.FnPc.FnAvFreep2.av_freep_ok2 native_image_ctx) (only parsing).
Local Notation blk_disj := (@NativeWorld.Exp.LeafRel.blk_disj native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation freep2_pre := (@NativeWorld.FnPc.FnAvFreep2.freep2_pre native_image_ctx) (only parsing).
Local Notation freep2_ret := (@NativeWorld.FnPc.FnAvFreep2.freep2_ret native_image_ctx) (only parsing).
Local Notation fs_ok := (@NativeWorld.FnPc.FnSiteF.fs_ok native_image_ctx) (only parsing).
Local Notation gsiteF := (@NativeWorld.FnPc.FnSiteF.gsiteF native_image_ctx) (only parsing).
Local Notation gsiteF_check := (@NativeWorld.FnPc.FnSiteF.gsiteF_check native_image_ctx) (only parsing).
Local Notation h8 := (@NativeWorld.FnPc.FnForm2.h8 native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation hrange := (@NativeWorld.FnPc.FnForm2.hrange native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation mem_eq_at := (@NativeWorld.Exp.LeafRel.mem_eq_at native_image_ctx) (only parsing).
Local Notation off_scratch := (@NativeWorld.FnPc.FnForm2.off_scratch native_image_ctx) (only parsing).
Local Notation present_writable := (@NativeWorld.Lib.Reusable.YN1y.present_writable native_image_ctx) (only parsing).
Local Notation ptr_chunk_sound := (@NativeWorld.FnPc.FnSiteR.ptr_chunk_sound native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation src0_img_range := (@NativeWorld.Lib.Reusable.YN0i.src0_img_range native_image_ctx) (only parsing).
Local Notation sum_freep := (@NativeWorld.FnPc.FnForm2.sum_freep native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
Local Notation wr8_sound := (@NativeWorld.FnPc.FnBase.wr8_sound native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation wr_not_owned := (@NativeWorld.FnPc.FnSite.wr_not_owned native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG FnSiteF FnFreepG.
(* FnFreepF (2026-11-13, site-rules job): the live-block av_freep call rule RE-DERIVED from the generic class-F rule.
   S_av_freepL     the live-block case of FnForm2.S_av_freep as a summary of its own, with two clauses ADDED:
                   slot_stable in the precondition (the pointer slot is on the stack above the allocator's ceiling
                   or inside a live block other than the freed one: so it is not allocator-owned after the free
                   either; S_av_freep's "not owned at entry" is not enough to know its contents at return), and the
                   slot's writability at return (as in FnFreepG);
   av_freepL_ok    s_holds S_av_freepL at av_freep's address, from the proved contract FnAvFreep2.av_freep_ok2.
                   The heap view at return is the memory at return outside the callee's stack area and the
                   pre-free memory inside it (free's postcondition says nothing about that area);
   fpl_site(_ok)   the site adapter (FnSiteR.freepR_check's contract-specific part);
   freepR_site_g   the instance of FnSiteF.gsiteF. *)

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Definition slot_stable (h : hstate) (p : Z) (pq : sptr) : Prop :=
  alloc_ceiling <= p \/
  (exists pb nb, pb <> pq /\ In (pb, nb) (user_blocks (h_A h)) /\ ptr_addr (h_L h) pb <= p /\ p + 8 <= ptr_addr (h_L h) pb + nb).
Definition freepL_args : Type := (Z * word * sptr * Z)%type.
Definition S_av_freepL : scontract freepL_args :=
  SC ALLOC_STACK (fun a => [fst (fst (fst a))]) (fun _ a x => rng (fst (fst (fst a))) 8 x)
     (fun h a => let '(p, q, pq, n) := a in
        hrange h p 8 /\ h8 h p (bv_unsigned q) /\ blk_at h pq (bv_unsigned q) n /\
        (p + 8 <= bv_unsigned q \/ bv_unsigned q + n <= p) /\ slot_stable h p pq)
     (fun h a h' _ => let '(p, q, pq, n) := a in
        sum_freep h p (Some (pq, n)) h' /\ (forall i, 0 <= i < 8 -> writable_at zsegs (h_mem h') (p + i)))
     s_noexit.

Theorem av_freepL_ok : s_holds API S_av_freepL AV_FREEP.
Proof.
intros [fx L A regs mem md] [[[p q] pq] n] Hpre0. unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, S_av_freepL, NativeWorld.FnPc.FnForm2.abi_pre, hs in Hpre0.
cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_pre fst snd h_L h_A h_mem h_md] in Hpre0.
destruct Hpre0 as ((Hfrm & Harg & Hcp) & Hfpo & (Hur & Hq & (Hin & Hqa) & Hsep & Hstb)).
unfold slot_stable, blk_at in *. cbn [h_L h_A h_mem h_md] in Hin, Hqa, Hstb.
pose proof (Harg 0%nat p eq_refl ltac:(lia)) as Ha0.
replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) in Ha0 by (apply bv_eq; reflexivity).
pose proof Hcp as (HMR & _ & _ & Hret & _ & Hceil & Hsp63 & Hstk & _ & Herr & _).
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
set (s := FS fx L A regs mem md).
assert (Hpre : NativeWorld.FnPc.FnForm.fc_pre (C_av_freep API) s (p, q, Some (pq, n))).
{ unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnAvFreep2.freep2_pre, s. cbn [s_fx s_L s_A s_regs s_mem s_md].
  split; [exact Hfrm|]. split; [exact Ha0|]. split; [exact Hur|]. split; [exact Hq|]. split; [exact HMR|].
  split; [exact Hret|]. split; [exact Hin|]. split; [symmetry; exact Hqa|]. apply call_pre_k_alloc. exact Hcp. }
eapply SR_mono; [exact (av_freep_ok2 API AX s (p, q, Some (pq, n)) Hpre)|].
intros c' (s' & [(Ec & R) | (xpc & _ & [])]). exists s'. left. split; [exact Ec|].
destruct s' as [fx' L' A' regs' mem' md'].
unfold NativeWorld.FnPc.FnAvFreep2.C_av_freep, fc_ret, NativeWorld.FnPc.FnAvFreep2.freep2_ret, s in R. cbn [s_fx s_L s_A s_regs s_mem s_md] in R.
destruct R as (Hstd & regs1 & mem1 & Hfe & Hbz & Hwz & Hpres1 & Hra1 & Ha01 & Hpost & Hheap).
apply call_post_k_alloc in Hpost.
destruct Hpost as (HMR' & HW' & HB' & Hly & Hstabl & Hpres' & Hvm & Hfr & Hbk & Hscr).
change (ms_segs B) with zsegs in Hfr, Hbk, Hscr.
assert (Hsp1 : spZ regs1 = spZ regs).
{ unfold spZ. pose proof (Hpres1 2 ltac:(unfold callee_saved; lia)) as H2.
  replace (Z_to_bv 5 2) with (2%bv : reg) in H2 by (apply bv_eq; reflexivity). rewrite H2. reflexivity. }
assert (SCE : forall x, scratch_k B ALLOC_STACK regs1 x <-> scratch_k B ALLOC_STACK regs x).
{ intros x. unfold scratch_k. rewrite Hsp1. tauto. }
pose proof Hheap as Hheap0. cbn [heap_steps] in Hheap0.
destruct Hheap0 as (tr & A1 & _ & Hcpth & HW1 & (b1 & b2 & Eb1 & Eb2) & EA1). subst A1.
assert (Hincl : forall q0 sz, In (q0, sz) (user_blocks A) -> q0 <> pq -> In (q0, sz) (user_blocks A')).
{ intros q0 sz Hq0 Hne. rewrite Eb2. rewrite Eb1 in Hq0. apply in_app_iff in Hq0. apply in_app_iff.
  destruct Hq0 as [Hq0|[Hq0|Hq0]]; [left; exact Hq0 | exfalso; apply Hne; congruence | right; exact Hq0]. }
assert (SCR : forall x, scratch_k B ALLOC_STACK regs x -> 0 <= x < 2 ^ 64).
{ intros x Hx. unfold scratch_k, spZ, ALLOC_STACK in *. destruct Hx as [Hx|Hx]; lia. }
assert (NSB : forall x, x < alloc_ceiling -> ~ in_img B x -> ~ scratch_k B ALLOC_STACK regs x).
{ intros x Hx Hni Hs. unfold scratch_k in Hs. destruct Hs as [Hs|Hs]; [unfold spZ, ALLOC_STACK in *; lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs)))]. }
(* the heap view: the memory at return outside the callee's stack area, the pre-free memory inside *)
set (sc := fun x : Z => (spZ regs - ALLOC_STACK <=? x) && (x <? spZ regs) || (errno_addr B <=? x) && (x <? errno_addr B + 4)).
assert (SC : forall x, sc x = true <-> scratch_k B ALLOC_STACK regs x).
{ intros x. unfold sc, scratch_k. rewrite orb_true_iff, !andb_true_iff, !Z.leb_le, !Z.ltb_lt. tauto. }
set (hm := fun w : word => if sc (bv_unsigned w) then mem1 w else mem' w).
assert (HMin : forall a, 0 <= a < 2 ^ 64 -> scratch_k B ALLOC_STACK regs a ->
  mbyte zsegs hm a = mbyte zsegs mem1 a /\ (writable_at zsegs mem1 a <-> writable_at zsegs hm a)).
{ intros a Ha Hs. apply mem_eq_at. unfold hm. rewrite u64_id by exact Ha. rewrite (proj2 (SC a) Hs). reflexivity. }
assert (HMout : forall a, 0 <= a < 2 ^ 64 -> ~ scratch_k B ALLOC_STACK regs a ->
  mbyte zsegs hm a = mbyte zsegs mem' a /\ (writable_at zsegs mem' a <-> writable_at zsegs hm a)).
{ intros a Ha Hs. apply mem_eq_at. unfold hm. rewrite u64_id by exact Ha.
  destruct (sc a) eqn:Es; [exfalso; exact (Hs (proj1 (SC a) Es)) | reflexivity]. }
assert (EQ1 : forall a, 0 <= a < 2 ^ 64 -> ~ (p <= a < p + 8) ->
  mbyte zsegs mem1 a = mbyte zsegs mem a /\ (writable_at zsegs mem a <-> writable_at zsegs mem1 a)).
{ intros a Ha Hn. apply mem_eq_at. apply Hfe. unfold FP8. rewrite u64_id by exact Ha. exact Hn. }
destruct Hur as (Hp0 & Hp8 & Hur).
(* the slot at return: zero and writable *)
assert (SLOT : forall i, 0 <= i < 8 -> mbyte zsegs mem' (p + i) = Some (Z_to_bv 8 0) /\ writable_at zsegs mem' (p + i)).
{ intros i Hi. destruct Hstb as [Hst|(pb & nb & Hne & Hpb & Hlo & Hhi)].
  - destruct (Hfr (p + i)) as [F1 F2].
    + left. lia.
    + exact (proj2 (Hur i Hi)).
    + intros Ho. pose proof (mr_owned_low B MR LAWS _ _ _ _ (p + i) HMR' Ho). lia.
    + intros Hs. apply (Hfpo (p + i)); [unfold rng; lia | exact (proj1 (SCE _) Hs)].
    + lia.
    + rewrite F1. split; [exact (Hbz i Hi) | exact (proj1 F2 (Hwz i Hi))].
  - pose proof (Hincl pb nb Hpb Hne) as Hpb'.
    replace (p + i) with (ptr_addr L pb + (p + i - ptr_addr L pb)) by lia.
    assert (Hrg : 0 <= p + i - ptr_addr L pb < nb) by lia.
    rewrite (Hbk pb nb (p + i - ptr_addr L pb) Hpb Hpb' Hrg).
    replace (ptr_addr L pb + (p + i - ptr_addr L pb)) with (p + i) by lia.
    split; [exact (Hbz i Hi)|].
    apply (present_writable B). replace (p + i) with (ptr_addr L' pb + (p + i - ptr_addr L pb)) by (rewrite (Hstabl pb nb Hpb Hpb'); lia).
    exact (proj1 (mr_blocks B MR LAWS L' A' mem' md' pb nb (p + i - ptr_addr L pb) HMR' Hpb' ltac:(lia))). }
assert (NSL : forall i, 0 <= i < 8 -> ~ scratch_k B ALLOC_STACK regs (p + i)).
{ intros i Hi. apply Hfpo. unfold rng. lia. }
unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, S_av_freepL, hs, s. cbn [s_fx s_L s_A s_regs s_mem s_md sc_stk sc_a sc_fp sc_ret fst snd].
split; [exact Hstd|].
split; [intros x Hx; exact (Hscr x (proj2 (SCE x) Hx))|].
exists (HS L' A' hm md'). split.
{ unfold NativeWorld.FnPc.FnForm2.off_scratch. cbn [h_L h_A h_mem h_md s_L s_A s_mem s_md s_regs]. split; [reflexivity|]. split; [reflexivity|].
  split; [reflexivity|]. intros y0 Hy0 Hn. destruct (HMout y0 Hy0 Hn) as [P1 P2]. split; [exact P1 | symmetry; exact P2]. }
split; [|intros i Hi; cbn [h_mem]; exact (proj1 (proj2 (HMout (p + i) ltac:(lia) (NSL i Hi))) (proj2 (SLOT i Hi)))].
unfold NativeWorld.FnPc.FnForm2.sum_freep. split.
{ intros i Hi. cbn [h_mem]. rewrite (proj1 (HMout (p + i) ltac:(lia) (NSL i Hi))). exact (proj1 (SLOT i Hi)). }
split; [|cbn [h_A]; exact Hheap].
unfold NativeWorld.FnPc.FnForm2.hframe, rng. cbn [h_L h_A h_mem h_md].
split; [exact HW'|]. split; [exact HB'|]. split; [exact Hly|]. split; [exact Hstabl|]. split; [exact Hvm|].
split.
{ intros a Ha No1 No2 NX Nfp.
  assert (Hr : 0 <= a < 2 ^ 64).
  { destruct Ha as [Ha|Ha]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range a Ha) as Hir. lia. }
  destruct (EQ1 a Hr Nfp) as [E1 E2].
  destruct (sc a) eqn:Es.
  - destruct (HMin a Hr (proj1 (SC a) Es)) as [P1 P2]. split; [rewrite P1; exact E1|]. split; [intros Wm; exact (proj1 P2 (proj1 E2 Wm)) | intros Wh; exact (proj2 E2 (proj2 P2 Wh))].
  - assert (Hn : ~ scratch_k B ALLOC_STACK regs a) by (intros X; apply SC in X; congruence).
    destruct (HMout a Hr Hn) as [P1 P2].
    destruct (Hfr a Ha No1 No2 (fun X => Hn (proj1 (SCE a) X)) NX) as [F1 F2].
    split; [rewrite P1, F1; exact E1|].
    split; [intros Wm; exact (proj1 P2 (proj1 F2 (proj1 E2 Wm))) | intros Wh; exact (proj2 E2 (proj2 F2 (proj2 P2 Wh)))]. }
intros p0 n0 i I1 I2 Hi Nfp.
destruct (mr_blocks B MR LAWS L A mem md p0 n0 i HMR I1 Hi) as (_ & Hlo & Hhi & _).
pose proof (ax_blocks_img AX L A mem md p0 n0 i HMR I1 Hi) as Hni.
assert (Hr : 0 <= ptr_addr L p0 + i < 2 ^ 64) by lia.
assert (Hlt : ptr_addr L p0 + i < alloc_ceiling) by lia.
rewrite (proj1 (HMout _ Hr (NSB _ Hlt Hni))), (Hbk p0 n0 i I1 I2 Hi). exact (proj1 (EQ1 _ Hr Nfp)).
Qed.

(* ---------- the site adapter ---------- *)
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

Lemma slot_ok_sound : forall E ss ms md L A gs k sp n o,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  call_pre_k B MR ALLOC_STACK L A (ms_regs ms) (ms_mem ms) md ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  slot_ok (ss_facts ss) (gbL (ss_facts ss) gs) ss n o = true ->
  forall x, base_val E (Some n) + o <= x < base_val E (Some n) + o + 8 -> ~ scratch_k B ALLOC_STACK (ms_regs ms) x.
Proof.
intros E ss ms md L A gs k sp n o HI Hcpre Hsp2 Hsp Hslot x Hx Hs.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & _).
pose proof HS as (_ & _ & _ & _ & _ & _ & _ & _ & HG).
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
pose proof Hcpre as (_ & _ & _ & _ & _ & Hceil & Hsp63 & _).
unfold scratch_k in Hs. rewrite Hsp in Hs. rewrite Hsp in Hceil. unfold slot_ok in Hslot. destruct n as [|n'].
- rewrite Hsp2 in Hslot. cbn [sp_of] in Hslot.
  destruct (anch_lo (ss_facts ss) 0) as [K|] eqn:HK; [|discriminate Hslot].
  apply andb_prop in Hslot as [Hs1 Hs2]. apply Z.leb_le in Hs2.
  pose proof (stack_anchored_sound E _ 0%nat K HSA HK) as Han.
  cbn [base_val] in Hx. unfold ALLOC_STACK in *.
  apply orb_prop in Hs1 as [Hs1|Hs1]; apply Z.leb_le in Hs1; destruct Hs as [Hs|Hs]; lia.
- pose proof (blk_size_le _ _ (S n') (gbL_le E _ gs HG)) as Hle.
  destruct (blk_size (gbL (ss_facts ss) gs) (S n')) as [sz|] eqn:Hb1; [|discriminate Hslot].
  destruct (blk_size (gbx E gs) (S n')) as [sz'|] eqn:Hb2; [|contradiction Hle]. cbn [osz_le] in Hle.
  apply andb_prop in Hslot as [Hs1 Hs2]. apply Z.leb_le in Hs1. apply Z.leb_le in Hs2.
  destruct HH as (HH1 & _). destruct (HH1 (S n') sz' (blk_size_In _ _ _ Hb2)) as (_ & _ & p0 & Hp0' & Hpa).
  cbn [base_val] in Hx. rewrite <- Hpa in Hx.
  destruct (mr_blocks B MR LAWS L A (ms_mem ms) md p0 sz' (x - ptr_addr L p0) HMR Hp0' ltac:(lia)) as (_ & Hlo & Hhi & _).
  pose proof (ax_blocks_img AX L A (ms_mem ms) md p0 sz' (x - ptr_addr L p0) HMR Hp0' ltac:(lia)) as Hni.
  replace (ptr_addr L p0 + (x - ptr_addr L p0)) with x in Hni by lia.
  destruct Hs as [Hs|Hs]; [unfold ALLOC_STACK in *; lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs)))].
Qed.

(* the slot is in the caller's frame (anchored above the ceiling) or in a ghost block other than the freed one *)
Definition slotF_ok (G : facts) (gb : list (nat * Z)) (kb n : nat) (o : Z) : bool :=
  match n with
  | O => match anch_lo G 0 with Some K => 0 <=? K + o | None => false end
  | _ => negb (Nat.eqb n kb) && match blk_size gb n with Some sz => (0 <=? o) && (o + 8 <=? sz) | None => false end
  end.
Definition fpl_kb (ss : sstate) : nat :=
  match sr_get (ss_regs ss) 10 with
  | SOff n o => match ptr_chunk (ss_mem ss) n o with
                | Some vq => match fold_bytes (ss_facts ss) vq with SOff kb _ => kb | _ => O end
                | None => O
                end
  | _ => O
  end.
Definition fpl_mem (ss : sstate) : smem :=
  match sr_get (ss_regs ss) 10 with
  | SOff n o => match sstore (ss_mem ss) (Some n) o SZ8 (SLit 0) with Some rs1 => rs1 | None => ss_mem ss end
  | _ => ss_mem ss
  end.
Definition fpl_site : fsite :=
  FSt (fun ss gs k =>
         wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) &&
         match sr_get (ss_regs ss) 10 with
         | SOff n o => wr8 (ss_mem ss) (Some n) o &&
           match ptr_chunk (ss_mem ss) n o, sstore (ss_mem ss) (Some n) o SZ8 (SLit 0) with
           | Some vq, Some _ =>
               sv_eqb (fold_bytes (ss_facts ss) vq) (SOff (fpl_kb ss) 0) &&
               match blk_size (gbL (ss_facts ss) gs) (fpl_kb ss) with Some _ => true | None => false end &&
               slot_ok (ss_facts ss) (gbL (ss_facts ss) gs) ss n o &&
               slotF_ok (ss_facts ss) (gbL (ss_facts ss) gs) (fpl_kb ss) n o
           | _, _ => false
           end
         | _ => false
         end)
      fpl_mem fpl_kb.
Lemma fpl_site_ok : forall PC, fs_ok API E0 mem0 md0 L0 A0 gb0 STK freepL_args S_av_freepL PC fpl_site.
Proof.
intros PC E ss ms md L A gs k sp HI _ Hcpre Hsp2 Hsp Hns.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
unfold fpl_site, fs_chk, fs_mem, fs_kb in *. apply andb_prop in Hns as [Hwr0 Ha0].
set (kb := fpl_kb ss) in *.
unfold fpl_mem.
destruct (sr_get (ss_regs ss) 10) as [| n o | | | | | | | | |] eqn:Hr10; try discriminate Ha0.
apply andb_prop in Ha0 as [Hw8 Ha0].
destruct (ptr_chunk (ss_mem ss) n o) as [vq|] eqn:Hpch; [|discriminate Ha0].
destruct (sstore (ss_mem ss) (Some n) o SZ8 (SLit 0)) as [rs1|] eqn:Hsto; [|discriminate Ha0].
repeat rewrite andb_true_iff in Ha0. destruct Ha0 as (((Hfq & Hbs0) & Hslot) & HslotF). apply sv_eqb_eq in Hfq.
pose proof (wr_checkb_mono _ _ (gbL_le E _ gs HG) _ _ _ Hwr0) as Hwr.
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
set (p := base_val E (Some n) + o).
destruct (wr8_sound E mem (ss_mem ss) (Some n) o HM Hw8) as (Hp0 & Hp8 & Hw).
fold p in Hp0, Hp8, Hw.
assert (G10 : getr regs 10%bv = Z_to_bv 64 p).
{ unfold regs. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite Hr10. reflexivity. }
set (q := sv_denot E vq).
pose proof (ptr_chunk_sound E mem (ss_mem ss) n o vq HM Hpch) as Hqm. fold p q in Hqm.
set (gb := gbx E gs) in *.
pose proof (blk_size_le _ _ kb (gbL_le E _ gs HG)) as Hle. fold gb in Hle.
destruct (blk_size (gbL (ss_facts ss) gs) kb) as [nb0|] eqn:Hb0; [|discriminate Hbs0].
destruct (blk_size gb kb) as [nb|] eqn:Hbsz; [|contradiction Hle]. clear Hle Hbs0.
pose proof HH as (HH1 & HND & HDA).
destruct (HH1 kb nb (blk_size_In _ _ _ Hbsz)) as (Hkbk & Hnb0 & pb & Hpb & Hpba).
assert (Hqa : bv_unsigned q = ptr_addr L pb).
{ unfold q. rewrite <- (fold_bytes_sound E (ss_facts ss) vq HG), Hfq, denot_off0. symmetry. exact Hpba. }
pose proof alloc_ceiling_val as ACV.
destruct (mr_blocks B MR LAWS L A mem md pb nb 0 HMR Hpb ltac:(lia)) as (_ & Hpblo & Hpbhi & _).
assert (CLS : alloc_ceiling <= p \/
  exists pb2 nb2, pb2 <> pb /\ In (pb2, nb2) (user_blocks A) /\ ptr_addr L pb2 <= p /\ p + 8 <= ptr_addr L pb2 + nb2).
{ unfold slotF_ok in HslotF. destruct n as [|n'].
  - destruct (anch_lo (ss_facts ss) 0) as [K|] eqn:HK; [|discriminate HslotF]. apply Z.leb_le in HslotF.
    pose proof (stack_anchored_sound E _ 0%nat K HSA HK) as Han. left. unfold p. cbn [base_val]. lia.
  - apply andb_prop in HslotF as [Hnk Hs2]. apply negb_true_iff, Nat.eqb_neq in Hnk.
    pose proof (blk_size_le _ _ (S n') (gbL_le E _ gs HG)) as Hle. fold gb in Hle.
    destruct (blk_size (gbL (ss_facts ss) gs) (S n')) as [sz|] eqn:Hb1; [|discriminate Hs2].
    destruct (blk_size gb (S n')) as [sz'|] eqn:Hb2; [|contradiction Hle]. cbn [osz_le] in Hle.
    apply andb_prop in Hs2 as [Hs1 Hs2]. apply Z.leb_le in Hs1. apply Z.leb_le in Hs2.
    destruct (HH1 (S n') sz' (blk_size_In _ _ _ Hb2)) as (_ & _ & p2 & Hp2 & Hp2a).
    right. exists p2, sz'. split.
    { intros ->. apply (HDA (S n') sz' kb nb (blk_size_In _ _ _ Hb2) (blk_size_In _ _ _ Hbsz) Hnk). rewrite <- Hp2a, <- Hpba. reflexivity. }
    split; [exact Hp2|]. unfold p. cbn [base_val]. rewrite Hp2a. lia. }
assert (SEP : p + 8 <= bv_unsigned q \/ bv_unsigned q + nb <= p).
{ rewrite Hqa. destruct CLS as [Hc|(pb2 & nb2 & Hne & Hp2 & Hlo2 & Hhi2)]; [right; lia|].
  destruct (Z_le_dec (p + 8) (ptr_addr L pb)) as [Y1|Y1]; [left; exact Y1|].
  destruct (Z_le_dec (ptr_addr L pb + nb) p) as [Y2|Y2]; [right; exact Y2|]. exfalso.
  apply (NativeWorld.Exp.LeafRel.blk_disj API E0 L A mem md pb nb pb2 nb2 (Z.max p (ptr_addr L pb)) HMR Hpb Hp2 (fun X => Hne (eq_sym X))); lia. }
(* the memory after the store of NULL *)
destruct (sstore_sound zsegs E mem (ss_mem ss) (Some n) o SZ8 (SLit 0) rs1 HM Hsto) as (_ & HMw). fold p in HMw.
set (zs := st_bytes (nbytes SZ8) (sv_denot E (SLit 0))) in *.
assert (Hzl : length zs = 8%nat) by reflexivity.
assert (Hzs : forall i, (i < 8)%nat -> nth_error zs i = Some (Z_to_bv 8 0)).
{ intros i Hi. unfold zs, st_bytes. cbn [nbytes]. rewrite nth_error_zbytes by exact Hi.
  change (bv_unsigned (sv_denot E (SLit 0))) with 0. rewrite Z.shiftr_0_l. reflexivity. }
set (mem1 := wbytes mem (Z_to_bv 64 p) zs) in *.
assert (Hskel : skeleton rs1 = skeleton (ss_mem ss)) by (exact (store_region_skeleton _ _ _ _ _ _ Hsto)).
assert (INW : forall i, 0 <= i < 8 -> in_wrange E (ss_mem ss) (p + i)) by (intros i Hi; exact (proj2 (Hw i Hi))).
assert (OUT : forall x, 0 <= x < 2 ^ 64 -> ~ (p <= x < p + 8) -> vis_eq mem mem1 x).
{ intros x Hx Hn. apply mem_eq_at. unfold mem1. apply YN2e.wbytes_other; rewrite ?Hzl; lia. }
assert (W1 : forall x, in_wrange E (ss_mem ss) x -> writable_at zsegs mem1 x).
{ intros x Hx. apply (in_wrange_writable E mem1 rs1 x HMw). exact (in_wrange_skeleton E (ss_mem ss) rs1 x (eq_sym Hskel) Hx). }
assert (Z1 : forall i, 0 <= i < 8 -> mbyte zsegs mem1 (p + i) = Some (Z_to_bv 8 0)).
{ intros i Hi. unfold mem1. rewrite (YN2e.wbytes_mbyte_in zsegs zs mem p (p + i)) by (rewrite ?Hzl; lia). apply Hzs. lia. }
assert (Hframe : frame_of E (ss_mem ss) mem mem1).
{ intros x Hx. pose proof (bvu64 x) as Hxr.
  assert (Hn : ~ (p <= bv_unsigned x < p + Z.of_nat (length zs))).
  { rewrite Hzl. intros Hin. apply Hx. replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia. apply INW. lia. }
  pose proof (YN2e.wbytes_other zs mem p (bv_unsigned x) Hp0 ltac:(rewrite Hzl; lia) Hxr Hn) as Wb.
  rewrite Z_to_bv_bv_unsigned in Wb. exact Wb. }
pose proof (NativeWorld.Exp.DrvMR.MR_RUN_ok MR LAWS AX E _ gb k L A mem mem1 md (ss_mem ss) rs1 HH HMR HG HSA Hwr Hframe Hskel HMw) as HMR1.
exists (p, q, pb, nb), mem1, pb, nb.
cbn [sc_stk sc_a sc_fp sc_pre sc_ret sc_exit S_av_freepL fst snd].
split.
{ intros i w Hn Hi. destruct i as [|i]; [|destruct i; discriminate Hn]. injection Hn as <-.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact G10. }
split.
{ intros x Hx. unfold rng in Hx. apply (slot_ok_sound E ss ms md L A gs k sp n o HI Hcpre Hsp2 Hsp Hslot x). fold p. lia. }
split.
{ split.
  { split; [exact Hp0|]. split; [exact Hp8|]. intros i Hi. cbn [h_mem h_L h_A]. split; [exact (proj1 (Hw i Hi))|].
    exact (wr_not_owned API AX E _ _ k L A mem md _ HH HMR HG HSA Hwr _ (proj2 (Hw i Hi))). }
  split; [exact Hqm|]. split; [split; [exact Hpb | symmetry; exact Hqa]|]. split; [exact SEP|].
  unfold slot_stable. cbn [h_L h_A]. exact CLS. }
split; [exact HMw|]. split; [exact (wdom_skel _ _ Hskel)|].
split.
{ intros x Hx Hnw. apply (OUT x Hx). intros Hin. apply Hnw. replace x with (p + (x - p)) by lia. apply INW. lia. }
split.
{ intros x Hx Hwm. destruct (YL01.in_wrange_dec E (ss_mem ss) x) as [Y|Y]; [exact (W1 x Y)|].
  assert (Hn : ~ (p <= x < p + 8)) by (intros Hin; apply Y; replace x with (p + (x - p)) by lia; apply INW; lia).
  exact (proj1 (proj2 (OUT x Hx Hn)) Hwm). }
split; [exact HMR1|]. split; [reflexivity|]. split; [exact Hpb|]. split; [exact Hpba|].
split; [|intros h' xpc []].
intros h' r Hr0. unfold NativeWorld.FnPc.FnForm2.sum_freep in Hr0. destruct Hr0 as ((Hzh & Hhf & Hhs) & Hwh).
split; [|exact Hhs].
destruct Hhf as (HW' & HB' & Hly & Hstab & Hvm & Hfr & Hbk). cbn [h_L h_A h_mem h_md] in HW', HB', Hly, Hstab, Hvm, Hfr, Hbk.
unfold NativeWorld.FnPc.FnForm2.hframe. cbn [h_L h_A h_mem h_md].
split; [exact HW'|]. split; [exact HB'|]. split; [exact Hly|]. split; [exact Hstab|]. split; [exact Hvm|].
assert (SL : forall x, p <= x < p + 8 ->
  mbyte zsegs (h_mem h') x = mbyte zsegs mem1 x /\ (writable_at zsegs mem1 x <-> writable_at zsegs (h_mem h') x)).
{ intros x Hx. replace x with (p + (x - p)) by lia. rewrite (Hzh (x - p) ltac:(lia)), (Z1 (x - p) ltac:(lia)). split; [reflexivity|].
  split; intros _; [apply Hwh; lia | apply W1; apply INW; lia]. }
split.
{ intros x Hx No1 No2 NX _. destruct (NativeWorld.Exp.DrvFRel.rng_dec p (p + 8) x) as [Y|Y]; [exact (SL x Y)|].
  assert (Hr : 0 <= x < 2 ^ 64).
  { destruct Hx as [Hx|Hx]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range x Hx) as Hir. pose proof NativeWorld.Exp.PostK.img_low. lia. }
  destruct (Hfr x Hx No1 No2 NX Y) as [F1 F2]. destruct (OUT x Hr Y) as [Q1 Q2].
  split; [rewrite F1, Q1; reflexivity|].
  split; [intros Wm; exact (proj1 F2 (proj2 Q2 Wm)) | intros Wh; exact (proj1 Q2 (proj2 F2 Wh))]. }
intros p0 n0 i I1 I2 Hi _. destruct (NativeWorld.Exp.DrvFRel.rng_dec p (p + 8) (ptr_addr L p0 + i)) as [Y|Y]; [exact (proj1 (SL _ Y))|].
destruct (mr_blocks B MR LAWS L A mem md p0 n0 i HMR I1 Hi) as (_ & Hlo0 & Hhi0 & _).
assert (Hr : 0 <= ptr_addr L p0 + i < 2 ^ 64) by lia.
rewrite (Hbk p0 n0 i I1 I2 Hi Y). symmetry. exact (proj1 (OUT _ Hr Y)).
Qed.

(* ---------- the live-block av_freep rule as an instance of the generic class-F rule ---------- *)
Theorem freepR_site_g : forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsiteF_check freepL_args S_av_freepL AV_FREEP fpl_site ss gs ra sp k = true ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsiteF_state freepL_args S_av_freepL fpl_site ss ra sp k) ms' md' L' A'
       (gbx E' (gsiteF_gs fpl_site ss gs)) (k + KSTEP) ->
     (forall hmax Lm Ub, RK hmax Lm Ub A (length gs) -> RK hmax Lm Ub A' (length (gsiteF_gs fpl_site ss gs))) ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
exact (gsiteF API AX E0 mem0 md0 L0 A0 gb0 STK freepL_args S_av_freepL AV_FREEP av_freepL_ok ltac:(vm_compute; discriminate)
         fpl_site (fpl_site_ok AV_FREEP)).
Qed.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
