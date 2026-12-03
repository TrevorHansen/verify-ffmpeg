(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* The decode failure outcomes 2 and 3 in site form, realised from the y216-level failure case GbSpec3.tfail3 (2026-11-17). *)
From Exp Require Import SmallMapBudget.
Require NativeWorld.Exp.DrvJCDefs.
Require NativeWorld.Exp.DrvJ2Sound.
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
Require NativeWorld.Exp.DrvFSite2.
Require NativeWorld.Exp.DrvFSound.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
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
Require NativeWorld.Exp.DrvWSite.
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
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
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation FNULL_ok := (@NativeWorld.Exp.DrvPost.FNULL_ok native_image_ctx) (only parsing).
Local Notation FREE_POST_ok := (@NativeWorld.Exp.DrvPost.FREE_POST_ok native_image_ctx) (only parsing).
Local Notation G10 := (@NativeWorld.Exp.ReaY01.G10 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HI1 := (@NativeWorld.Lib.Reusable.YN06.HI1 native_image_ctx) (only parsing).
Local Notation HL1 := (@NativeWorld.Lib.Reusable.YN0n.HL1 native_image_ctx) (only parsing).
Local Notation HP1 := (@NativeWorld.Lib.Reusable.YN0x.HP1 native_image_ctx) (only parsing).
Local Notation HP2 := (@NativeWorld.Lib.Reusable.YN0x.HP2 native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Ha0 := (@NativeWorld.Exp.ReaW09.Ha0 native_image_ctx) (only parsing).
Local Notation Hbs := (@NativeWorld.Exp.ReaY02.Hbs native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hlen := (@NativeWorld.Exp.ReaY02.Hlen native_image_ctx) (only parsing).
Local Notation Hmd := (@NativeWorld.Exp.ReaY02.Hmd native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation Inv2_factsU := (@NativeWorld.Exp.DrvWSound.Inv2_factsU native_image_ctx) (only parsing).
Local Notation Inv2_gotoP := (@NativeWorld.Exp.DrvPSound.Inv2_gotoP native_image_ctx) (only parsing).
Local Notation Inv2_k := (@NativeWorld.Exp.DrvWSound.Inv2_k native_image_ctx) (only parsing).
Local Notation Inv2_reord := (@NativeWorld.Exp.DrvWSound.Inv2_reord native_image_ctx) (only parsing).
Local Notation InvL := (@NativeWorld.Exp.DrvLRSound.InvL native_image_ctx) (only parsing).
Local Notation InvL_coal := (@NativeWorld.Exp.DrvLRSound.InvL_coal native_image_ctx) (only parsing).
Local Notation Inv_add_cond := (@NativeWorld.Exp.DrvSound.Inv_add_cond native_image_ctx) (only parsing).
Local Notation Inv_shrink := (@NativeWorld.Exp.Drv6S4.Inv_shrink native_image_ctx) (only parsing).
Local Notation MC0_sitef := (@NativeWorld.Exp.DrvPSite.MC0_sitef native_image_ctx) (only parsing).
Local Notation MCP_sitef := (@NativeWorld.Exp.DrvPPay.MCP_sitef native_image_ctx) (only parsing).
Local Notation MSV_sitef := (@NativeWorld.Exp.DrvPSite.MSV_sitef native_image_ctx) (only parsing).
Local Notation PM6_SOME_ok := (@NativeWorld.Exp.Drv6S2.PM6_SOME_ok native_image_ctx) (only parsing).
Local Notation PayloadInv := (@NativeWorld.Exp.DrvPPay.PayloadInv native_image_ctx) (only parsing).
Local Notation REA6_ok := (@NativeWorld.Exp.Drv6S2.REA6_ok native_image_ctx) (only parsing).
Local Notation block_sep_check_mono := (@NativeWorld.Exp.Drv6S1.block_sep_check_mono native_image_ctx) (only parsing).
Local Notation bv_eqb_eq := (@NativeWorld.Lib.Reusable.YN3h.bv_eqb_eq native_image_ctx) (only parsing).
Local Notation driveJ_ok := (@NativeWorld.Exp.DrvJ2Defs.driveJ_ok native_image_ctx) (only parsing).
Local Notation free_check := (@NativeWorld.Exp.DrvDefs.free_check native_image_ctx) (only parsing).
Local Notation free_check_mono := (@NativeWorld.Exp.Drv6S1.free_check_mono native_image_ctx) (only parsing).
Local Notation free_hints := (@NativeWorld.Exp.DrvDefs.free_hints native_image_ctx) (only parsing).
Local Notation free_hints_spec := (@NativeWorld.Exp.DrvSound.free_hints_spec native_image_ctx) (only parsing).
Local Notation free_sitef := (@NativeWorld.Exp.LeafSite.free_sitef native_image_ctx) (only parsing).
Local Notation in_wrange_writable := (@NativeWorld.Exp.LeafRel.in_wrange_writable native_image_ctx) (only parsing).
Local Notation node_runJ := (@NativeWorld.Exp.DrvJ2Cfg.node_runJ native_image_ctx) (only parsing).
Local Notation node_runL := (@NativeWorld.Exp.DrvLRSound.node_runL native_image_ctx) (only parsing).
Local Notation pay_agree := (@NativeWorld.Exp.DrvPSound.pay_agree native_image_ctx) (only parsing).
Local Notation pay_env := (@NativeWorld.Exp.DrvPPay.pay_env native_image_ctx) (only parsing).
Local Notation pay_free := (@NativeWorld.Exp.DrvPPay.pay_free native_image_ctx) (only parsing).
Local Notation pay_new := (@NativeWorld.Exp.DrvPPay.pay_new native_image_ctx) (only parsing).
Local Notation pay_wfr := (@NativeWorld.Exp.DrvPPay.pay_wfr native_image_ctx) (only parsing).
Local Notation pm6_check := (@NativeWorld.Exp.Drv6Defs.pm6_check native_image_ctx) (only parsing).
Local Notation pmV_hints := (@NativeWorld.Exp.DrvWDefs.pmV_hints native_image_ctx) (only parsing).
Local Notation pm_hints := (@NativeWorld.Exp.DrvDefs.pm_hints native_image_ctx) (only parsing).
Local Notation pm_hints_spec := (@NativeWorld.Exp.DrvSound.pm_hints_spec native_image_ctx) (only parsing).
Local Notation pm_hints_spec2 := (@NativeWorld.Exp.LeafRel.pm_hints_spec2 native_image_ctx) (only parsing).
Local Notation pm_hints_tabs := (@NativeWorld.Exp.DrvPost.pm_hints_tabs native_image_ctx) (only parsing).
Local Notation pm_site04_allf := (@NativeWorld.Exp.DrvFSite1.pm_site04_allf native_image_ctx) (only parsing).
Local Notation rel_envL := (@NativeWorld.Exp.DrvLRRel.rel_envL native_image_ctx) (only parsing).
Local Notation rel_freeL := (@NativeWorld.Exp.DrvLRRel.rel_freeL native_image_ctx) (only parsing).
Local Notation rel_gotoL := (@NativeWorld.Exp.DrvLRRel.rel_gotoL native_image_ctx) (only parsing).
Local Notation rel_pmL := (@NativeWorld.Exp.DrvLRRel.rel_pmL native_image_ctx) (only parsing).
Local Notation rel_rnL := (@NativeWorld.Exp.DrvLRRel.rel_rnL native_image_ctx) (only parsing).
Local Notation rel_wfrL := (@NativeWorld.Exp.DrvLRRel.rel_wfrL native_image_ctx) (only parsing).
Local Notation rel_wrL := (@NativeWorld.Exp.DrvLRRel.rel_wrL native_image_ctx) (only parsing).
Local Notation rn6_check := (@NativeWorld.Exp.Drv6Defs.rn6_check native_image_ctx) (only parsing).
Local Notation rnV_hints := (@NativeWorld.Exp.DrvWDefs.rnV_hints native_image_ctx) (only parsing).
Local Notation rn_hints := (@NativeWorld.Exp.DrvRDefs.rn_hints native_image_ctx) (only parsing).
Local Notation rn_hints_spec := (@NativeWorld.Exp.DrvRSound.rn_hints_spec native_image_ctx) (only parsing).
Local Notation rn_hints_spec2 := (@NativeWorld.Exp.DrvFSound.rn_hints_spec2 native_image_ctx) (only parsing).
Local Notation runJ := (@NativeWorld.Exp.DrvJ2Defs.runJ native_image_ctx) (only parsing).
Local Notation run_stopsU := (@NativeWorld.Exp.DrvUDefs.run_stopsU native_image_ctx) (only parsing).
Local Notation scan_preP := (@NativeWorld.Exp.DrvPDefs.scan_preP native_image_ctx) (only parsing).
Local Notation scan_stepL := (@NativeWorld.Exp.DrvLRSound.scan_stepL native_image_ctx) (only parsing).
Local Notation site_check_k_mono := (@NativeWorld.Exp.Drv6S1.site_check_k_mono native_image_ctx) (only parsing).
Local Notation site_check_ks_mono := (@NativeWorld.Exp.Drv6S1.site_check_ks_mono native_image_ctx) (only parsing).
Local Notation site_check_ks_sound := (@NativeWorld.Exp.PmSiteB.site_check_ks_sound native_image_ctx) (only parsing).
Local Notation src0segs := (@NativeWorld.YH00.src0segs native_image_ctx) (only parsing).
Local Notation sv_denot_agree := (@NativeWorld.Lib.Reusable.YN1y.sv_denot_agree native_image_ctx) (only parsing).
Local Notation wr_checkb_mono := (@NativeWorld.Exp.Drv6S1.wr_checkb_mono native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Modified by Trevor Hansen, 2026-11: copied from DrvJ2Sound.v (the ANULL run dir's tmp/t) for VNULL's kit, in VNULL's namespace. *)
(* DrvJ2Sound: soundness of DrvJ2Defs.driveJ_ok (driveP_ok with the config view of the >1024 entry, DrvJ2Defs.runJ),
   with DrvLRSound's frame invariant InvL and driveB's per-state allocator invariant RK, as DrvKSound.driveK_sound:
   the proof is driveK_sound's with node_runL replaced by DrvJ2Cfg.node_runJ in the generic cases (the view's
   insertion and drop keep InvL; IL_ins needs the entry env's data streams to satisfy cfg_ed, hypothesis CFG0).
   The leaf continuation, the targets' continuations, certLR_ok and certB_live are DrvKSound's. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL02.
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
From NativeWorld.Exp Require Import DrvWDefs DrvWLin DrvWSite DrvWSound DrvPDefs DrvPSound DrvLRRel DrvLRDefs.
From NativeWorld.Exp Require DrvFSound DrvFSite2.
From NativeWorld.Exp Require Import DrvLRSound.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvJCDefs DrvJCSound.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
Require Exp.FnBaseH.
From LinuxProcessSemantics.Riscv Require Import Decode DecodeC Sem Fpu.
From NativeWorld.Exp Require Import DrvLRSoundW.
From Exp Require Import ZdenBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec GbSpec3.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbHarness.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import GbFuzz2.
From NativeWorld.ZERO12V.Codec.Link Require Import SiteZero PatFacts LinkLib.
Require NativeWorld.Exp.ZERO12VRulesBase NativeWorld.Exp.ZERO12VRules.
Require OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YN03.
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation gbx := NativeWorld.Exp.Drv6S1.gbx (only parsing).

(* ================= the decode failure outcomes 2 and 3 (ff_get_buffer refused) =================
   Return pattern: a0 the literal code; alloc_pixels (8 bytes) and avctx->sw_pix_fmt (+140, 4 bytes) forgotten; the
   frame's FRAME_W2 fields rewritten with get_frame_defaults' values (zero chunks, literals, extended_data = the
   frame pointer); the callee's stack area cut out; ghost list unchanged. *)
Definition dchunk (o n v : Z) : chunk := mkChunk o (if v =? 0 then CZero n else CVal (Z.to_N n) (SLit v)).
Definition frame_cells (bF : nat) (oF : Z) : list pcell :=
  map (fun t => let '(o, n, v) := t in
         (Some bF, oF + o, n, [if o =? 96 then mkChunk (oF + o) (CVal 8 (SOff bF oF)) else dchunk (oF + o) n v]))
      (frame_defaults 0).
Definition fail_cells (ss : sstate) : list pcell :=
  match sr_get (ss_regs ss) 10, sr_get (ss_regs ss) 11 with
  | SOff bc oc, SOff bF oF => (None, ALLOC_PIXELS, 8, []) :: (Some bc, oc + 140, 4, []) :: frame_cells bF oF
  | _, _ => []
  end.
Definition fail_pat (ss : sstate) : option smem := pats (ss_mem ss) (fail_cells ss).
Definition fail_chk (ss : sstate) (gs : list (nat * sv)) (k : nat) : bool :=
  match sr_get (ss_regs ss) 10, sr_get (ss_regs ss) 11 with
  | SOff bc oc, SOff bF oF =>
    in_blk_chk (ss_facts ss) gs bc oc (oc + 144) && in_blk_chk (ss_facts ss) gs bF oF (oF + 424) &&
    forallb pcell_wf (fail_cells ss) && match fail_pat ss with Some _ => true | None => false end
  | _, _ => false
  end.
Definition N_tfail2 (code : Z) : zsite :=
  ZS fail_chk (fun ss => match fail_pat ss with Some p => p | None => ss_mem ss end) (fun _ => Some (SLit code)).

Lemma fld_dchunk : forall E h base off n v a, a = base + off -> fld h n a v ->
  v = 0 \/ (n = 4 /\ 0 <= v < 2 ^ 32) \/ (n = 8 /\ 0 <= v < 2 ^ 64) ->
  chunk_ok zsegs E (h_mem h) base (dchunk off n v).
Proof.
intros E h base off n v a -> F Hv i Hi. unfold dchunk in *. destruct (v =? 0) eqn:Hz.
- apply Z.eqb_eq in Hz. subst v. unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *.
  exists (Z_to_bv 8 0). split; [reflexivity|].
  replace (base + off + i) with (base + off + Z.of_nat (Z.to_nat i)) by lia. rewrite (F (Z.to_nat i) ltac:(lia)).
  rewrite OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable.YN03.le_byte_0. reflexivity.
- apply Z.eqb_neq in Hz. destruct Hv as [Hv|[(-> & Hv)|(-> & Hv)]]; [contradiction| |].
  + unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *. change (Z.of_N (Z.to_N 4)) with 4 in Hi.
    exists (Z_to_bv 8 (le_byte v 4 (Z.to_nat i))). split.
    * cbn [cbyte sv_denot]. rewrite byte4 by lia. reflexivity.
    * replace (base + off + i) with (base + off + Z.of_nat (Z.to_nat i)) by lia. apply F. change (Z.to_nat 4) with 4%nat. lia.
  + unfold c_len in Hi. cbn [c_val cv_len c_off] in Hi |- *. change (Z.of_N (Z.to_N 8)) with 8 in Hi.
    exists (Z_to_bv 8 (le_byte v 8 (Z.to_nat i))). split.
    * cbn [cbyte sv_denot]. rewrite byte8 by lia. rewrite Z2Nat.id by lia. reflexivity.
    * replace (base + off + i) with (base + off + Z.of_nat (Z.to_nat i)) by lia. apply F. change (Z.to_nat 8) with 8%nat. lia.
Qed.
Lemma fw2_def : forall o n, In (o, n) FRAME_W2 -> exists v, In (o, n, v) (frame_defaults 0).
Proof.
intros o n H. unfold FRAME_W2, GbHarness.FRAME_W in H. cbn [app] in H.
repeat (destruct H as [H|H]; [injection H as <- <-; eexists; unfold frame_defaults; cbn [In]; tauto|]). destruct H.
Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Section fail.
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Variable cf : Args -> Z * Z.
Variable G : glink Args.
(* the ghost link names avctx and the frame *)
Hypothesis GCF : forall E ss ms md L A gs k a, G E ss ms md L A gs k a ->
  cf a = (bv_unsigned (getr (ms_regs ms) 10%bv), bv_unsigned (getr (ms_regs ms) 11%bv)).

Theorem R_tfail2_real : forall (code : Z) (step : nat), 0 <= sc_stk S ->
  out_real API Args S G (zrule (sc_stk S) PC step (N_tfail2 code)) (fun h a h' r => tfail3 code (cf a) h h' r).
Proof.
intros code step STK0. apply (zrule_out_real API AX Args S PC G _ step _ STK0).
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HIW Hpc Hsp2 Hsp Hns HG Hfpre.
pose proof HIW as (((HS & HSA & HMR & HW & HB & HH) & Hid) & _).
pose proof HS as (_ & _ & _ & _ & _ & _ & Hregs & HM & HGf).
set (mem := ms_mem ms) in *.
cbn [zs_chk zs_mem zs_res N_tfail2] in Hns |- *. unfold fail_chk in Hns. unfold fail_pat, fail_cells in *.
destruct (sr_get (ss_regs ss) 10) as [| bc oc | | | | | | | | |] eqn:R10; try discriminate.
destruct (sr_get (ss_regs ss) 11) as [| bF oF | | | | | | | | |] eqn:R11; try discriminate.
repeat rewrite andb_true_iff in Hns. destruct Hns as (((Hbc & HbF) & Hwf) & Hp).
set (cells := (None, ALLOC_PIXELS, 8, []) :: (Some bc, oc + 140, 4, []) :: frame_cells bF oF) in *.
destruct (pats (ss_mem ss) cells) as [pat|] eqn:Hpat; [|discriminate]. clear Hp.
pose proof YM05.alloc_ceiling_val as ACV.
destruct (in_blk_ok API E L A mem md _ gs k bc oc (oc + 144) HGf HH HMR Hbc) as (pc & sc & Hpc1 & Hpca & Hoc0 & Hoc1 & Hcl & Hch).
destruct (in_blk_ok API E L A mem md _ gs k bF oF (oF + 424) HGf HH HMR HbF) as (pf & sf & Hpf1 & Hpfa & HoF0 & HoF1 & Hfl & Hfh).
pose proof (GCF _ _ _ _ _ _ _ _ _ HG) as Hcf.
set (c := bv_unsigned (getr (ms_regs ms) 10%bv)) in *. set (f := bv_unsigned (getr (ms_regs ms) 11%bv)) in *.
assert (Ec : c = u E bc + oc).
{ unfold c. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite R10.
  rewrite u_den. cbn [zden]. rewrite !(zc_small (u E bc + oc)) by lia. reflexivity. }
assert (Ef : f = u E bF + oF).
{ unfold f. rewrite (Hregs 11%bv). change (sr_get (ss_regs ss) 11%bv) with (sr_get (ss_regs ss) 11). rewrite R11.
  rewrite u_den. cbn [zden]. rewrite !(zc_small (u E bF + oF)) by lia. reflexivity. }
assert (BF : base_val E (Some bF) = u E bF) by reflexivity.
assert (BC : base_val E (Some bc) = u E bc) by reflexivity.
(* the footprint is inside the cells *)
assert (FPc : forall x, GBfp_e2 (c, f) x -> in_cells E cells x).
{ intros x [(o & n & Hin & Hx)|[Hx|Hx]].
  - destruct (fw2_def o n Hin) as (v & Hv).
    eexists (Some bF), (oF + o), n, _. split.
    + right. right. unfold frame_cells. exact (in_map _ _ _ Hv).
    + rewrite BF. lia.
  - exists (Some bc), (oc + 140), 4, []. split; [right; left; reflexivity | rewrite BC; lia].
  - exists None, ALLOC_PIXELS, 8, []. split; [left; reflexivity | cbn [base_val]; lia]. }
split.
{ (* skeleton *) 
  assert (HMx : mem_ok zsegs E mem (ss_mem ss)) by exact HM.
  unfold pats in Hpat. destruct (pforgets (ss_mem ss) cells) as [r1|] eqn:Hf1; [|discriminate].
  destruct (pforgets_ok E mem cells _ _ HMx Hf1) as (HM1 & Sk1 & _).
  assert (Sk2 : forall cs rs rs', padds rs cs = Some rs' -> skeleton rs' = skeleton rs).
  { induction cs as [|[[[b0 o0] n0] new0] t IH]; intros rs rs' Hq; cbn [padds] in Hq; [injection Hq as <-; reflexivity|].
    destruct (pwrite rs b0 o0 n0 new0) as [rs1|] eqn:Hw0; [|discriminate]. rewrite (IH _ _ Hq). exact (pwrite_skel _ _ _ _ _ _ Hw0). }
  apply wdom_skel. rewrite (Sk2 _ _ _ Hpat). exact Sk1. }
intros h' r Hcase. rewrite Hcf in Hcase. destruct Hcase as (Hr & ((HL & HA & Hmd & HMm) & Hwm) & Hdef).
cbn [h_L h_A h_md h_mem snd] in HL, HA, Hmd, HMm, Hwm, Hdef.
split; [exact HL|]. split; [exact HA|]. split; [exact Hmd|]. split; [exact Hr|].
exists (h_mem h').
assert (Hchunks : Forall (fun cl : pcell => let '(b, _, _, new) := cl in Forall (chunk_ok zsegs E (h_mem h') (base_val E b)) new) cells).
{ unfold cells. constructor; [constructor|]. constructor; [constructor|].
  unfold frame_cells. unfold frame_defaults in Hdef |- *. cbn [map] in Hdef |- *.
  repeat (apply Forall_cons_iff in Hdef as [?D Hdef]).
  repeat (constructor; [constructor; [|constructor]|]); try exact (Forall_nil _);
    cbn [Z.eqb Pos.eqb]; rewrite BF;
    first
    [ (* extended_data = the frame pointer *)
      match goal with Dx : fldL h' 8 (f + 96) f |- _ =>
        destruct Dx as (_ & _ & _ & Fx); intros i Hi; unfold c_len in Hi; cbn [c_val cv_len c_off] in Hi |- *;
        exists (Z_to_bv 8 (le_byte f 8 (Z.to_nat i))); split;
        [ cbn [cbyte]; assert (Hden : sv_denot E (SOff bF oF) = Z_to_bv 64 f)
            by (apply bv_eq; rewrite Z_to_bv_unsigned; fold (U E (SOff bF oF)); unfold U; rewrite u_den; cbn [zden];
                rewrite !(zc_small (u E bF + oF)) by lia; rewrite bv_wrap_small by (unfold bv_modulus; cbn; lia); lia);
          rewrite Hden, byte8 by lia; rewrite Z2Nat.id by lia; reflexivity
        | replace (u E bF + (oF + 96) + i) with (f + 96 + Z.of_nat (Z.to_nat i)) by lia; apply Fx; change (Z.to_nat 8) with 8%nat; lia ] end
    | match goal with |- chunk_ok _ _ _ _ (dchunk (oF + ?o) ?n ?v) =>
        match goal with Dx : fldL h' n (f + o) v |- _ =>
          destruct Dx as (_ & _ & _ & Fx); apply (fld_dchunk E h' (u E bF) (oF + o) n v (f + o) ltac:(lia) Fx); cbn; lia end end ]. }
destruct (pats_ok E mem (h_mem h') (ss_mem ss) cells pat HM Hpat Hwf) as (HM1 & Sk & Wr).
- intros x Hx Hn. exact (proj1 (HMm x Hx (fun Q => Hn (FPc x Q)))).
- exact Hwm.
- exact Hchunks.
- split; [exact HM1|]. split; [|split].
  + intros x Hx Hnw. assert (Hn : ~ GBfp_e2 (c, f) x) by (intros Q; exact (Hnw (Wr x (FPc x Q)))).
    destruct (HMm x Hx Hn) as [M1 M2]. split; [exact M1 | exact M2].
  + exact Hwm.
  + intros x _ _. split; [reflexivity | tauto].
Qed.
End fail.
End m.
End NativeWorldImage.
