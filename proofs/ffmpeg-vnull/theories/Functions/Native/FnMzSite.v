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
Require NativeWorld.FnPc.FnMallocz.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteA.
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
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation S_av_mallocz := (@NativeWorld.FnPc.FnMallocz.S_av_mallocz native_image_ctx) (only parsing).
Local Notation as_ok := (@NativeWorld.FnPc.FnSiteA.as_ok native_image_ctx) (only parsing).
Local Notation fld8 := (@NativeWorld.FnPc.FnForm.fld8 native_image_ctx) (only parsing).
Local Notation h8 := (@NativeWorld.FnPc.FnForm2.h8 native_image_ctx) (only parsing).
Local Notation mz_pre := (@NativeWorld.FnPc.FnMallocz.mz_pre native_image_ctx) (only parsing).
Local Notation mz_ret := (@NativeWorld.FnPc.FnMallocz.mz_ret native_image_ctx) (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnSiteF FnSiteA FnMallocz.
From NativeWorld.Exp Require Import AlPre.
(* FnMzSite (2026-11-13, site-alloc job): the site adapter of av_mallocz's contract for the class-A rule
   (FnSiteA.as_ok).  The check asks the symbolic state at av_mallocz's entry for: a literal size 0 < n <= INT_MAX in
   a0; __malloc_replaced zero (the kit's own posix_memalign check, zero_check at REPL); max_alloc_size held as image
   bytes (a CImg chunk at 0x1f1dc8 in an absolute region), whose value is INT_MAX (checked on the image by
   vm_compute).  The new block's bytes are zero (as_zero = true).  Everything else the contract needs comes from the
   harness invariant (allocator invariant, st_init_done) and from the rule (the grant ok04). *)
Definition maxa_chk (rs : smem) : bool :=
  existsb (fun r => match r_base r with
                    | None => existsb (fun c => (c_off c =? MAXA) && match c_val c with CImg l => l =? 8 | _ => false end) (r_chunks r)
                    | Some _ => false end) rs.
Definition mz_n (ss : sstate) : Z := match sr_get (ss_regs ss) 10 with SLit n => n | _ => 0 end.
Definition mz_chk (ss : sstate) (gs : list (nat * sv)) (k : nat) : bool :=
  match sr_get (ss_regs ss) 10 with SLit n => (0 <? n) && (n <=? 0x7fffffff) | _ => false end &&
  zero_check src0segs (ss_mem ss) (SLit REPL) 4 && maxa_chk (ss_mem ss).
Definition mz_site : asite := ASt mz_chk (fun ss => ss_mem ss) mz_n true.

Lemma maxa_img : forall k, (k < 8)%nat -> img_byte zsegs (MAXA + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0x7fffffff 8 k)).
Proof. intros k Hk. do 8 (destruct k as [|k]; [vm_compute; reflexivity|]). lia. Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

Lemma mz_site_ok : forall PC, as_ok API E0 mem0 md0 L0 A0 gb0 STK Z S_av_mallocz PC mz_site.
Proof.
intros PC E ss ms md L A gs k sp HI _ Hcpre _ _ Hns Hok.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & _).
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
cbn [mz_site as_chk as_mem as_n as_zero] in Hns, Hok |- *. unfold mz_chk in Hns. unfold mz_n in Hok |- *.
destruct (sr_get (ss_regs ss) 10) as [n| | | | | | | | | |] eqn:Hr10; try discriminate Hns.
repeat rewrite andb_true_iff in Hns. destruct Hns as (((Hn1 & Hn2) & Hz) & Hmx).
apply Z.ltb_lt in Hn1. apply Z.leb_le in Hn2.
exists n, (ms_mem ms).
assert (G10 : getr (ms_regs ms) 10%bv = Z_to_bv 64 n).
{ rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite Hr10. reflexivity. }
split.
{ intros i v Hnth Hi. destruct i as [|i]; [| destruct i; discriminate Hnth]. cbn in Hnth. injection Hnth as <-.
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). exact G10. }
split; [intros x []|].
split.
{ unfold NativeWorld.FnPc.FnMallocz.S_av_mallocz, NativeWorld.FnPc.FnMallocz.mz_pre. cbn [sc_pre h_A h_mem].
  split; [lia|]. split.
  - exists 0x7fffffff. split; [lia|]. split; [|lia].
    unfold NativeWorld.FnPc.FnForm2.h8, NativeWorld.FnPc.FnForm.fld8, word_mem. cbn [h_mem]. intros j Hj.
    unfold maxa_chk in Hmx. apply existsb_exists in Hmx as (r & Hin & Hr).
    destruct (r_base r) as [b|] eqn:Hb; [discriminate Hr|].
    apply existsb_exists in Hr as (c & Hc & Hcc). apply andb_true_iff in Hcc as [Hco Hcv]. apply Z.eqb_eq in Hco.
    destruct (c_val c) as [| | l |] eqn:Hcvv; try discriminate Hcv.
    apply Z.eqb_eq in Hcv. subst l.
    destruct (mem_ok_region zsegs E (ms_mem ms) (ss_mem ss) r HM Hin) as (_ & _ & _ & Hcs).
    rewrite Forall_forall in Hcs. specialize (Hcs c Hc). rewrite Hb in Hcs. cbn [base_val] in Hcs.
    destruct (Hcs (Z.of_nat j) ltac:(unfold c_len; rewrite Hcvv; cbn; lia)) as (b0 & Hb1 & Hb2).
    rewrite Hcvv in Hb1. cbn [cbyte] in Hb1. rewrite Hco in Hb1, Hb2.
    replace (0 + MAXA + Z.of_nat j) with (MAXA + Z.of_nat j) in Hb1, Hb2 by lia.
    rewrite (maxa_img j Hj) in Hb1. rewrite Hb2. exact (eq_sym Hb1).
  - split.
    { intros i Hi. pose proof (zero_check_sound src0segs E (ms_mem ms) (ss_mem ss) (SLit REPL) 4 HM Hz i ltac:(lia)) as Hb.
      cbn [sv_denot] in Hb. rewrite u64_id in Hb by (unfold REPL; lia). exact Hb. }
    split; [exact Hid | exact Hok]. }
split; [exact HM|].
split; [apply wdom_skel; reflexivity|].
split; [intros x _ _; unfold NativeWorld.FnPc.FnSiteG.vis_eq; split; [reflexivity | tauto]|].
split; [intros x _ Hx; exact Hx|].
split; [exact HMR|].
split.
{ intros h' r Hret. unfold NativeWorld.FnPc.FnMallocz.S_av_mallocz, NativeWorld.FnPc.FnMallocz.mz_ret in Hret. cbn [sc_ret h_A] in Hret.
  destruct Hret as (q & Hf & Hst & Hr & Hzr). exists q. split; [exact Hf|]. split; [exact Hst|]. split; [exact Hr|].
  intros _. exact Hzr. }
intros h' xpc [].
Qed.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
