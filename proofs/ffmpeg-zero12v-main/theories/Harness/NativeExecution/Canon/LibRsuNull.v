(* LibRsuNull: PROVED given callee contract: R3_rsu_null_ok (premise S_rsu_null at RU_ENTRY).
   Content: soundness of DecCanonLibU's null-pointer arm of av_refstruct_unref (R3_rsu_null) at any record.
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/LibRsuNull.v (logical NativeWorld.Exp.Canon.LibRsuNull); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).
   Stage D of revision 3 (runs/sets-rev3b, B068 link 2): source runs/sets-rev3/canon/src/lib/LibRsuNull.v.in, written by
   runs/sets-rev3/canon/scripts/edit_lib.py from the candidate runs/lib-rules2/templates/LibRsuNull.v.in (job lib-rules2;
   scratch modules of runs/cljr-control-root/theories/LibRules).  No Admitted / Axiom; assumptions: Rocq
   primitives, Classical_Prop.classic, FunctionalExtensionality.functional_extensionality_dep (the latter two
   only through the root allocator proofs). *)
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* QOI port (2026-11-20, scratch) of the Targa root's Codec/Link/RsuNullRule.v: av_refstruct_unref's NULL case as a
   call rule, closed.  Preamble: Link/RuleQ.v's (the ported harness import list).  Decoder-neutral definitions the Targa
   module took from decoder modules are copied here: N_rsu_null / R2_rsu_null (TargaRules2) and same_void_rule_ok
   (TargaRules2Sound, proof verbatim); in_blk_chk / in_blk_ok come from LinkLib (the QOI copy of TargaShortRule's
   items); codec_ERRNO_LOW (TargaCodecFacts) is restated here as rsu_ERRNO_LOW from Exp.PostK.errno_low (QoiCodec's
   codec_ERRNO_LOW proof). *)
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
From Stdlib Require Import Classical_Prop.
From NativeWorld.Exp Require Import DrvJCDefs DrvJCSound DrvJCGDefs DrvJCGSound.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
Require Exp.FnBaseH.
From LinuxProcessSemantics.Riscv Require Import Decode DecodeC Sem Fpu.
From NativeWorld.Exp Require Import DrvLRSoundW.
From Exp Require Import ZdenBase.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang Conseq.
From NativeWorld.Exp.Canon Require Import RuleQ.
From NativeWorld.ZERO12V.Codec.Link Require Import SiteZero SiteAlloc.
Require NativeWorld.Lib.ZAllocator.
Require NativeWorld.Exp.VnWire.
Require NativeWorld.Exp.PostK.
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation pblk_disj := (@NativeWorld.Exp.DrvPPay.pblk_disj native_image_ctx) (only parsing).
Local Notation gbx := NativeWorld.Exp.Drv6S1.gbx (only parsing).
Require NativeWorld.Exp.DrvFRel.
From NativeWorld.ZERO12V.Codec.Lang Require Import LibBase.
From NativeWorld.ZERO12V.Codec.Link Require Import LinkLib RsuNull.
From NativeWorld.Exp Require Import LibRulesEnt ZERO12VRulesBase ZERO12VRules.

(* ---- from the Targa root's TargaRules2 (decoder-neutral): the first NULL-case rule ---- *)
Definition N_rsu_null : zsite :=
  ZS (fun ss gs k => match sv_ptr (sr_get (ss_regs ss) 10) with
                     | Some (bo, oo) => zero8 (ss_mem ss) bo oo | None => false end) ss_mem (fun _ => None).
Definition R2_rsu_null : srule2 := zrule RSU_STK RSU_PC 0 N_rsu_null.

(* ---- from the Targa root's TargaRules2Sound (decoder-neutral, proof verbatim) ---- *)
Section sv. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Theorem same_void_rule_ok : forall Args (S : scontract Args) PC (G : glink Args) chk (step : nat),
  s_holds API S PC -> 0 <= sc_stk S ->
  pre_ok API Args S PC G (fun ss gs ra k =>
     r2_check (zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => None))) ss gs ra k && true) ->
  (forall h a h' r, sc_pre S h a -> sc_ret S h a h' r -> hsame (fun _ => False) h h') ->
  mruleL_ok API [zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => None))].
Proof.
intros Args S PC G chk step SH STK0 Hpre Hret.
apply (mrule_of_outcomes API Args S PC G
  [(zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => None)), fun h (_ : Args) h' (_ : Z) => hsame (fun _ => False) h h')] SH).
- constructor; [|constructor]. intros k. cbn [fst zrule r2_k]. lia.
- exact Hpre.
- intros h a h' r Hp Hr. constructor. exact (Hret h a h' r Hp Hr).
- constructor; [|constructor]. exact (zrule_same_void_real API AX Args S PC G chk step STK0).
Qed.
End sv.

(* ---- TargaCodecFacts.codec_ERRNO_LOW, for this image (QoiCodec.codec_ERRNO_LOW's proof) ---- *)
Lemma rsu_ERRNO_LOW {rc : RunCeil} : 0 <= errno_addr B /\ errno_addr B + 4 <= alloc_ceiling.
Proof. pose proof (@NativeWorld.Exp.PostK.errno_low native_image_ctx) as EL. pose proof YM05.alloc_ceiling_val as ACV. lia. Qed.

(* ================= av_refstruct_unref, the NULL case =================
   TargaRules2.R2_rsu_null checks only that the 8 bytes at a0 are zero in the symbolic memory.  That does not make the
   rule sound: the function saves ra, s0, s1 in the 32 bytes below sp BEFORE it reads the cell, so a zero cell in the
   dead stack area below sp (a legal chunk of a call state) is overwritten first.  R3_rsu_null adds the conjunct that
   the cell lies in a live ghost block (which is where the harness's cells are: &frame->private_ref and the
   FrameDecodeData fields).  The return state, counter and ghost list are R2_rsu_null's. *)
Definition N3_rsu_null : zsite :=
  ZS (fun ss gs k => match sr_get (ss_regs ss) 10 with
                     | SOff bo oo => in_blk_chk (ss_facts ss) gs bo oo (oo + 8) && zero8 (ss_mem ss) (Some bo) oo
                     | _ => false end) ss_mem (fun _ => None).
Definition R3_rsu_null : srule2 := zrule RSU_STK RSU_PC 0 N3_rsu_null.
Lemma R3_rsu_null_R2 : forall ss gs ra k, r2_check R3_rsu_null ss gs ra k = true ->
  r2_check R2_rsu_null ss gs ra k = true /\ r2_state R3_rsu_null ss ra k = r2_state R2_rsu_null ss ra k /\
  r2_k R3_rsu_null k = r2_k R2_rsu_null k /\ r2_gs R3_rsu_null ss k gs = r2_gs R2_rsu_null ss k gs.
Proof.
intros ss gs ra k H. split; [|split; [reflexivity | split; reflexivity]].
cbn [R3_rsu_null R2_rsu_null zrule r2_check] in *. unfold zcheck in *. cbn [zs_mem zs_res zs_chk N3_rsu_null N_rsu_null z_l1] in *.
apply andb_prop in H as [H1 H2]. unfold z_l1 in *. cbn [zs_mem N3_rsu_null N_rsu_null] in *. rewrite H1. cbn [andb].
destruct (sr_get (ss_regs ss) 10) as [| bo oo | | | | | | | | |]; try discriminate.
apply andb_prop in H2 as [_ H2]. cbn [sv_ptr]. exact H2.
Qed.

Lemma zero_at_sound : forall E m rs b o n, mem_ok zsegs E m rs -> zero_at rs b o n = true ->
  forall i, 0 <= i < n -> mbyte zsegs m (base_val E b + o + i) = Some (Z_to_bv 8 0).
Proof.
intros E m rs b o n (_ & Hok & _) H i Hi. unfold zero_at in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H). apply obase_eqb_eq in Hb.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch. rewrite Hb in Hch.
destruct (c_val c) as [w v|l| |] eqn:Hcv; try discriminate.
- destruct v as [z| | | | | | | | | |]; try discriminate. destruct z; try discriminate.
  apply andb_prop in H as [H1 H2]. apply Z.eqb_eq in H1. apply Z.eqb_eq in H2.
  destruct (Hch c Hc i ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte sv_denot] in B1. rewrite H1 in B2. rewrite B2, <- B1.
  unfold byte_of_word. rewrite Z_to_bv_unsigned. change (bv_wrap 64 0) with 0. rewrite Z.shiftr_0_l. reflexivity.
- apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.leb_le in H2.
  destruct (Hch c Hc (o + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (bb & B1 & B2).
  rewrite Hcv in B1. cbn [cbyte] in B1. injection B1 as <-.
  replace (base_val E b + c_off c + (o + i - c_off c)) with (base_val E b + o + i) in B2 by lia. exact B2.
Qed.
Lemma zero8_sound : forall E m rs b o, mem_ok zsegs E m rs -> zero8 rs b o = true -> fld8 m (base_val E b + o) 0.
Proof.
intros E m rs b o HM H k Hk.
assert (Z0 : Z_to_bv 8 (le_byte 0 8 k) = Z_to_bv 8 0) by (do 8 (destruct k as [|k]; [reflexivity|]); lia).
rewrite Z0. unfold zero8 in H. apply orb_prop in H as [H|H].
- exact (zero_at_sound E m rs b o 8 HM H (Z.of_nat k) ltac:(lia)).
- apply andb_prop in H as [H1 H2]. destruct (Z_lt_ge_dec (Z.of_nat k) 4) as [Lo|Hi].
  + exact (zero_at_sound E m rs b o 4 HM H1 (Z.of_nat k) ltac:(lia)).
  + pose proof (zero_at_sound E m rs b (o + 4) 4 HM H2 (Z.of_nat k - 4) ltac:(lia)) as Q.
    replace (base_val E b + (o + 4) + (Z.of_nat k - 4)) with (base_val E b + o + Z.of_nat k) in Q by lia. exact Q.
Qed.

Section m. Context {rc : RunCeil}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).
Let MR := aa_MR API.
Let LAWS := aa_laws API.

Hypothesis HRSU0 : s_holds (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) S_rsu_null RU_ENTRY.
Definition GtrueZ : glink Z := fun _ _ _ _ _ _ _ _ _ => True.
Lemma rsu3_pre :
  pre_ok API Z S_rsu_null RU_ENTRY GtrueZ
    (fun ss gs ra k => zcheck (sc_stk S_rsu_null) RU_ENTRY N3_rsu_null ss gs ra (zsp ss) k && true).
Proof.
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra HI Hk Hck.
rewrite andb_true_r in Hck.
destruct HI as ((HI2 & HP) & HRL & HSV & HKL & HCN).
pose proof HI2 as ((HS & HSA & HMR & HW & HB & HH) & Hid).
pose proof Hck as Hc. unfold zcheck in Hc. repeat rewrite andb_true_iff in Hc.
destruct Hc as (((((((((((((Hpc & Hrv) & Hra) & Hcpk) & _) & _) & _) & _) & _) & _) & _) & _) & _) & Hns).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
pose proof (st_okF_mkst zsegs E ss ms HS Hrv') as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl.
assert (STK0 : 0 <= sc_stk S_rsu_null) by (cbn; unfold RU_STK; lia).
destruct (@call_pre_intro_k (fp_of ms) rc B MR (sc_stk S_rsu_null) STK0 E ss ms L A md (zsp ss) HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
split.
{ unfold f_entry, f_at, cstate. cbn [s_fx s_regs s_mem s_md]. rewrite Hshape at 1. reflexivity. }
split.
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
cbn [zs_chk N3_rsu_null] in Hns.
destruct (sr_get (ss_regs ss) 10) as [| bo oo | | | | | | | | | ] eqn:R10; try discriminate.
apply andb_prop in Hns as [Hb Hz].
pose proof YM05.alloc_ceiling_val as ACV.
destruct (in_blk_ok API E L A mem md _ gs k bo oo (oo + 8) HG HH HMR Hb) as (pc & sc & Hpc1 & Hpca & Ho0 & Ho1 & Hcl & Hch).
set (a := bv_unsigned (getr regs 10%bv)).
assert (Ea : a = u E bo + oo).
{ unfold a, regs. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite R10.
  rewrite u_den. cbn [zden]. rewrite !(zc_small (u E bo + oo)) by lia. reflexivity. }
exists a. split; [exact I|]. split.
2:{ intros h' x []. }
unfold cstate. split; [split; [exact Hfrm | split; [|exact Hcpre]]|split].
- intros i v Hn Hi. cbn [sc_a S_rsu_null] in Hn.
  destruct i as [|i]; cbn [nth_error] in Hn; [|destruct i; discriminate]. injection Hn as <-. cbn [s_regs].
  replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). symmetry. apply Z_to_bv_bv_unsigned.
- intros x Hx Hs0. cbn [sc_fp S_rsu_null hs s_L s_A s_mem s_md s_regs] in Hx. unfold scratch_k in Hs0. cbn [s_regs] in Hs0.
  unfold spZ in Hs0. fold regs in Hs0. cbn [sc_stk S_rsu_null] in Hs0, Hsplo. unfold RU_STK in Hs0, Hsplo.
  destruct Hs0 as [Hs0|Hs0]; [lia|].
  apply (ax_blocks_img AXr L A mem md pc sc (x - u E bo) HMR Hpc1 ltac:(lia)).
  rewrite Hpca. replace (u E bo + (x - u E bo)) with x by lia. exact (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs0)).
- cbn [sc_pre S_rsu_null hs s_L s_A s_mem s_md]. unfold h8. cbn [h_mem].
  split; [lia|]. split; [lia|].
  pose proof (zero8_sound E mem _ _ _ HM Hz) as F. cbn [base_val] in F. fold (u E bo) in F.
  replace a with (u E bo + oo) by lia. exact F.
Qed.

(* ---------- THE RULE IS SOUND (no premise) ---------- *)
Theorem R3_rsu_null_ok : mruleL_ok API [R3_rsu_null].
Proof.
exact (same_void_rule_ok API AXr Z S_rsu_null RU_ENTRY GtrueZ _ 0%nat HRSU0
         ltac:(cbn; unfold RU_STK; lia) rsu3_pre (fun h a h' r _ Hr => Hr)).
Qed.
End m.
End NativeWorldImage.
