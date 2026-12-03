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
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnBase.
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
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hbs := (@NativeWorld.Exp.ReaY02.Hbs native_image_ctx) (only parsing).
Local Notation Hctx := (@NativeWorld.Lib.Reusable.YN1s.Hctx native_image_ctx) (only parsing).
Local Notation Herr := (@NativeWorld.Exp.ReaW0d.Herr native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation av_freep_holds := (@NativeWorld.FnPc.FnAvFreep.av_freep_holds native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation fn_ret := (@NativeWorld.FnPc.FnBase.fn_ret native_image_ctx) (only parsing).
Local Notation freep_pre := (@NativeWorld.FnPc.FnAvFreep.freep_pre native_image_ctx) (only parsing).
Local Notation rel_envL := (@NativeWorld.Exp.DrvLRRel.rel_envL native_image_ctx) (only parsing).
Local Notation rel_frameL := (@NativeWorld.Exp.DrvLRRel.rel_frameL native_image_ctx) (only parsing).
Local Notation wr8_sound := (@NativeWorld.FnPc.FnBase.wr8_sound native_image_ctx) (only parsing).
Local Notation wr_checkb := (@NativeWorld.Exp.DrvDefs.wr_checkb native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation wr_region_okb := (@NativeWorld.Exp.DrvDefs.wr_region_okb native_image_ctx) (only parsing).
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
(* FnSite: the call rule for av_freep's contract at a call site of the harness-level proof (the new soundness lemma
   of the prototype).  The harness-level invariant is the drivers' InvLW (DrvLRSoundW: the symbolic state's st_okF,
   the allocator invariant, the ghost heap, the frame relative to the harness entry).
   freepN_site: at a symbolic state at av_freep's entry whose a0 points at eight zero bytes inside a write range
   (freepN_check, a computation), the CONTRACT av_freep_holds gives: every continuation that is realized from the
   states of the return pattern freepN_state (pc = ra, the 16 caller-saved registers fresh atoms, memory pattern and
   ghost heap unchanged) is realized here.  Nothing of av_freep's code is used: only its contract.
   The proof follows the drivers' own cases: node_runLW (the frame: DrvMR / rel_frameL), MC0_sitef (the registers:
   st_ok_splice_havoc), with the contract's post in place of a run. *)

(* memory seen through mbyte / writable_at only *)
Lemma mbyte_wrap : forall (m : word -> option byte) a, mbyte zsegs m a = mbyte zsegs m (bv_unsigned (Z_to_bv 64 a)).
Proof. intros m a. unfold mbyte. rewrite Z_to_bv_bv_unsigned. reflexivity. Qed.
Lemma writable_wrap : forall (m : word -> option byte) a, writable_at zsegs m a <-> writable_at zsegs m (bv_unsigned (Z_to_bv 64 a)).
Proof. intros m a. unfold writable_at. rewrite Z_to_bv_bv_unsigned. reflexivity. Qed.
Lemma mem_ok_ext : forall E (m m' : word -> option byte) rs,
  (forall a, mbyte zsegs m' a = mbyte zsegs m a) -> (forall a, writable_at zsegs m a -> writable_at zsegs m' a) ->
  mem_ok zsegs E m rs -> mem_ok zsegs E m' rs.
Proof.
intros E m m' rs Hb Hw (Hwf & Hok & Hpd). split; [exact Hwf|]. split; [|exact Hpd].
rewrite Forall_forall in Hok |- *. intros r Hin. destruct (Hok r Hin) as (H1 & H2 & H3 & H4).
split; [exact H1|]. split; [exact H2|]. split; [intros o Ho; exact (Hw _ (H3 o Ho))|].
rewrite Forall_forall in H4 |- *. intros c Hc i Hi. destruct (H4 c Hc i Hi) as (b & Hb1 & Hb2).
exists b. split; [exact Hb1|]. rewrite Hb. exact Hb2.
Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

(* DrvMR.MR_RUN_ok's first half as a lemma: a write range that wr_checkb accepts is not allocator-owned *)
Lemma wr_not_owned : forall E G gb k L A m md rs, HeapInv E L A gb k -> MR L A m md ->
  facts_ok E G -> stack_anchored E G -> wr_checkb G DKEEP gb rs = true ->
  forall a, in_wrange E rs a -> ~ owned B L A a.
Proof.
intros E G gb k L A m md rs HH HMR HG HSA Hck.
unfold NativeWorld.Exp.DrvDefs.wr_checkb in Hck. apply andb_prop in Hck as [Hck Hall]. apply andb_prop in Hck as [Hkc Herr].
set (keep := DKEEP) in *.
assert (CL : forall a, in_wrange E rs a ->
  alloc_ceiling <= a \/ in_ivl keep a = true \/ (errno_addr B <= a < errno_addr B + 4) \/
  (exists p sz, In (p, sz) (user_blocks A) /\ ptr_addr L p <= a < ptr_addr L p + sz)).
{ intros a (r & Hin & Ha). pose proof (forallb_In _ _ r Hall Hin) as Hr0. unfold NativeWorld.Exp.DrvDefs.wr_region_okb in Hr0.
  apply orb_prop in Hr0 as [Hr|Hr].
  - unfold wr_region_ok in Hr.
    apply orb_prop in Hr as [Hr|Hr]; [apply Z.leb_le in Hr; lia|].
    destruct (r_base r) as [n|] eqn:Hb; cbn [base_val] in Ha.
    + destruct (anch_lo G n) as [K|] eqn:HK; [|discriminate]. apply Z.leb_le in Hr.
      pose proof (stack_anchored_sound E G n K HSA HK). left. lia.
    + apply orb_prop in Hr as [Hr|Hr].
      * right; left. eapply sub_ivl_sound; [exact Hr | lia].
      * right; right; left. pose proof (sub_ivl_sound _ _ _ a Hr ltac:(lia)) as Hx.
        destruct (in_ivl_In _ a Hx) as (q & [<-|[]] & Hq). cbn [fst snd] in Hq. exact Hq.
  - destruct (r_base r) as [n|] eqn:Hb; [|discriminate]. cbn [base_val] in Ha.
    destruct (blk_size gb n) as [sz|] eqn:Hbs; [|discriminate].
    apply andb_prop in Hr as [H1 H2]. apply Z.leb_le in H1. apply Z.leb_le in H2.
    destruct HH as (HH1 & _). destruct (HH1 n sz (blk_size_In _ _ _ Hbs)) as (_ & _ & p & Hp & Hpa).
    right; right; right. exists p, sz. split; [exact Hp | lia]. }
intros a Hw Ho. destruct (CL a Hw) as [H|[H|[H|(p & sz & Hp & Ha)]]].
- pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR Ho). lia.
- destruct (keep_check_nohw_sound B keep a Hkc H) as (Himg & _ & Hst & Hctx & _).
  destruct Ho as [Ho|Ho]; [| exact (Hst Ho)]. apply Hctx. exact (ax_img AX L A m md a HMR Himg Ho).
- destruct (errno_check_sound B a Herr H) as (Himg & Hst & Hctx).
  destruct Ho as [Ho|Ho]; [| exact (Hst Ho)]. apply Hctx. exact (ax_img AX L A m md a HMR Himg Ho).
- destruct (mr_blocks B MR LAWS L A m md p sz (a - ptr_addr L p) HMR Hp ltac:(lia)) as (_ & _ & _ & Hno).
  apply Hno. replace (ptr_addr L p + (a - ptr_addr L p)) with a by lia. exact Ho.
Qed.

Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
Variable AVFP : Z.
Hypothesis FREEP : av_freep_holds API AVFP.

(* the site check (a computation on the symbolic state) and the return pattern *)
Definition freepN_check (ss : sstate) (gs : list (nat * sv)) (ra : Z) (k : nat) : bool :=
  (ss_pc ss =? AVFP) && match ss_resv ss with None => true | Some _ => false end &&
  sv_eqb (sr_get (ss_regs ss) 1) (SLit ra) && bv_eqb (v_jalr (Z_to_bv 64 ra) 0) (Z_to_bv 64 ra) &&
  ss_atoms_lt k ss && regs_atoms_lt k (ss_fregs ss) && forallb (fun p => sv_atoms_lt k (snd p)) gs &&
  wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) &&
  match sr_get (ss_regs ss) 10 with
  | SOff n o => zero_check zsegs (ss_mem ss) (SOff n o) 8 && wr8 (ss_mem ss) (Some n) o
  | _ => false
  end.
Definition freepN_state (ss : sstate) (ra : Z) (k : nat) : sstate :=
  mkSST ra (sr_sets (ss_regs ss) (junk_upd k caller_saved)) (ss_fregs ss) (ss_mem ss) None (ss_facts ss).

Theorem freepN_site : forall E ss ms md L A gs k ra T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  freepN_check ss gs ra k = true ->
  (forall E' ms', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (freepN_state ss ra k) ms' md L A (gbx E' gs) (k + KSTEP) ->
     realizes zsegs (mkCfg ms' md) T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E ss ms md L A gs k ra T HI Hck HK.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
unfold freepN_check in Hck. repeat rewrite andb_true_iff in Hck.
destruct Hck as ((((((((Hpc & Hrv) & Hra) & Hjr) & Hat) & Hfat) & Hga) & Hwr0) & Ha0).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra. apply bv_eqb_eq in Hjr.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
destruct (sr_get (ss_regs ss) 10) as [| n o | | | | | | | | |] eqn:Hr10; try discriminate Ha0.
apply andb_prop in Ha0 as [Hzero Hw8].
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
pose proof (zero_check_sound zsegs E mem (ss_mem ss) (SOff n o) 8 HM Hzero) as Hz.
assert (Hdp : bv_unsigned (sv_denot E (SOff n o)) = p).
{ cbn [sv_denot]. unfold p. cbn [base_val]. apply u64_id. unfold p in Hp0, Hp8. cbn [base_val] in Hp0, Hp8. lia. }
rewrite Hdp in Hz.
assert (Hpre : (@NativeWorld.FnPc.FnAvFreep.freep_pre native_image_ctx) rc API (fp_of ms) L A regs mem md p (Z_to_bv 64 0)).
{ split; [exact Hfrm|]. split; [exact G10|]. split; [exact Hp0|]. split; [exact Hp8|].
  split; [intros i Hi; exact (proj1 (Hw i Hi))|].
  split; [intros i Hi; exact (wr_not_owned E _ _ k L A mem md _ HH HMR HG HSA Hwr _ (proj2 (Hw i Hi)))|].
  split.
  { intros j Hj. rewrite (Hz (Z.of_nat j)) by lia. do 8 (destruct j as [|j]; [reflexivity|]). lia. }
  split; [exact HMR|]. split; [rewrite G1; exact Hjr|]. left. reflexivity. }
rewrite Hshape. fold regs mem.
apply (SR_realizes zsegs _ _ T (FREEP (fp_of ms) L A regs mem md p (Z_to_bv 64 0) Hpre)).
intros c' (fx' & L' & A' & regs' & mem' & md' & -> & (Hfk & Hfz) & HMR' & Hpres & Hbr).
destruct Hbr as [(_ & -> & -> & -> & Hfr & Hz') | (pq & nq & regs1 & mem1 & tr & Hin & Hqa & _)].
2:{ exfalso. destruct (mr_blocks_range B MR LAWS L A mem md pq nq HMR Hin) as (Hlo & _).
    change (bv_unsigned (Z_to_bv 64 0)) with 0 in Hqa. lia. }
unfold NativeWorld.FnPc.FnBase.fn_ret. rewrite G1.
set (E' := havoc E k (map (getr regs') caller_saved)).
assert (HA : env_agree k E E') by apply env_agree_havoc.
(* memory as seen: unchanged *)
assert (Hmb : forall a, mbyte zsegs mem' a = mbyte zsegs mem a).
{ intros a. rewrite (mbyte_wrap mem' a), (mbyte_wrap mem a). set (x := Z_to_bv 64 a).
  destruct (Z_le_dec p (bv_unsigned x)) as [H1|H1]; [destruct (Z_lt_dec (bv_unsigned x) (p + 8)) as [H2|H2]|].
  - replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia.
    rewrite (proj1 (Hz' (bv_unsigned x - p) ltac:(lia))), (Hz (bv_unsigned x - p) ltac:(lia)). reflexivity.
  - unfold mbyte. rewrite Z_to_bv_bv_unsigned, (Hfr x ltac:(lia)). reflexivity.
  - unfold mbyte. rewrite Z_to_bv_bv_unsigned, (Hfr x ltac:(lia)). reflexivity. }
assert (Hmw : forall a, writable_at zsegs mem a -> writable_at zsegs mem' a).
{ intros a Ha. apply writable_wrap. apply writable_wrap in Ha. set (x := Z_to_bv 64 a) in *.
  destruct (Z_le_dec p (bv_unsigned x)) as [H1|H1]; [destruct (Z_lt_dec (bv_unsigned x) (p + 8)) as [H2|H2]|].
  - replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia. exact (proj2 (Hz' (bv_unsigned x - p) ltac:(lia))).
  - unfold writable_at, wview in Ha |- *. rewrite Z_to_bv_bv_unsigned in Ha |- *. rewrite (Hfr x ltac:(lia)). exact Ha.
  - unfold writable_at, wview in Ha |- *. rewrite Z_to_bv_bv_unsigned in Ha |- *. rewrite (Hfr x ltac:(lia)). exact Ha. }
pose proof (mem_ok_ext E mem mem' (ss_mem ss) Hmb Hmw HM) as HM'.
assert (Hframe : frame_of E (ss_mem ss) mem mem').
{ intros x Hx. apply Hfr. intros Hin. apply Hx.
  replace (bv_unsigned x) with (p + (bv_unsigned x - p)) by lia. exact (proj2 (Hw (bv_unsigned x - p) ltac:(lia))). }
(* the registers: callee-saved kept, the 16 caller-saved registers fresh atoms *)
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl. rewrite Hshape in HSl. fold regs mem in HSl.
pose proof (@st_ok_splice_havoc (fp_of ms) zsegs k E ss regs regs' _ ra mem mem' (ss_mem ss) [] caller_saved HSl Hat
  ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(reflexivity) (ss_atoms_lt_mem k ss Hat)) as HSP.
assert (Hsame : forall r, reg_in r (map fst (@nil (reg * sv)) ++ caller_saved) = false -> getr regs' r = getr regs r).
{ intros r Hr. destruct (reg_cases r) as (j & Hj & ->).
  do 32 (destruct j as [|j]; [first
    [ exfalso; vm_compute in Hr; discriminate Hr
    | lazymatch goal with |- getr _ (Z_to_bv 5 (Z.of_nat ?m)) = _ =>
        let z := eval vm_compute in (Z.of_nat m) in exact (Hpres z ltac:(unfold callee_saved; lia)) end
    | reflexivity ] |]). lia. }
specialize (HSP Hsame (Forall_nil _) HM'). fold E' in HSP. cbn [app] in HSP.
destruct HSP as (_ & _ & _ & _ & _ & _ & Hregs' & HM2 & HG2).
cbn [ms_regs ms_mem mkst] in Hregs', HM2.
apply (HK E' (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) HA).
pose proof (rel_frameL API AX E0 mem0 md0 L0 A0 gb0 STK 1 E (ss_mem ss) (ss_mem ss) mem mem' md L A (gbx E gs) k
  HRel HMR HH Hframe eq_refl HM') as HRel1.
pose proof (rel_envL API AX E0 mem0 md0 L0 A0 gb0 STK 1 E E' (ss_mem ss) mem' md L A (gbx E gs) k (k + KSTEP)
  HRel1 HMR' HH HA (Nat.le_add_r k KSTEP) (ss_atoms_lt_mem k ss Hat)) as HRel2.
rewrite (gbx_agree k E E' gs HA Hga).
split; [split; [|exact Hid]|].
- split.
  { unfold st_okF, freepN_state; cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts ms_fregs ms_pc_val ms_svc_pending ms_resv
      ms_fcsr ms_rom ms_regs ms_mem mkst resv_denot].
    split.
    { intros r. rewrite Hfz. exact (fregs_ok_agree k E E' _ _ HA Hfat (st_okF_fregs_ok zsegs E ss ms HS) r). }
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfk|].
    split; [reflexivity|]. split; [exact Hregs'|]. split; [exact HM2 | exact HG2]. }
  split; [exact (stack_anchored_agree_ss k E E' ss HA Hat HSA)|]. split; [exact HMR'|].
  split; [exact HW|]. split; [exact HB|].
  exact (NativeWorld.Exp.Drv5Lem.HeapInv_agree E E' L A (gbx E gs) k (k + KSTEP) HH HA ltac:(lia)).
- split; [exact HRel2|]. split; [exact (savok_agreeW E0 E E' k HSV HA HKL)|]. split; [lia|]. exact HCN.
Qed.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
