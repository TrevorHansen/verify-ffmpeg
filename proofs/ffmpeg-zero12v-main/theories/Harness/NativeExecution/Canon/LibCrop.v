(* LibCrop: PROVED given callee contract: R3_crop_okP (premises S_cropP fmt desc at CR_ENTRY, HF, HDI); defines S_cropP.
   Content: soundness of DecCanonLibU.R3_crop (zero crop at the record's format and descriptor) from the generic
   zero-crop contract S_cropP fmt desc of av_frame_apply_cropping.
   Template of the canonical decode-rule set (ProofKit, FFmpeg/Composition/Canon), rendered into a decoder root by
   stage_canon.py as theories/Harness/NativeExecution/Canon/LibCrop.v (logical NativeWorld.Exp.Canon.LibCrop); the only
   substitutions are ZERO12V_fuzzer (binary tag) and ZERO12V (codec library tag).
   Stage D of revision 3 (runs/sets-rev3b, B068 link 2): source runs/sets-rev3/canon/src/lib/LibCrop.v.in, written by
   runs/sets-rev3/canon/scripts/edit_lib.py from the candidate runs/lib-rules2/templates/LibCrop.v.in (job lib-rules2;
   scratch modules of runs/cljr-control-root/theories/LibRules).  No Admitted / Axiom; assumptions: Rocq
   primitives, Classical_Prop.classic, FunctionalExtensionality.functional_extensionality_dep (the latter two
   only through the root allocator proofs). *)
(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* CCropRule411 (scratch runs/cljr-rules, 2026-11-22): CROP411, the format-7 crop rule of RULES_C, kernel-checked. *)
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
From NativeWorld.ZERO12V.Codec.Link Require Import SiteZero SiteAlloc PatFacts LinkLib.
From NativeWorld.Exp Require Import ZERO12VRulesBase ZERO12VRules.
Require NativeWorld.Lib.ZAllocator.
From NativeWorld.Exp Require Import DrvJCGDefs DrvJCGSound.
From NativeWorld.Exp.Canon Require Import RuleQ DecCanon.
From NativeWorld.Exp.Canon Require Import DecCanonLibU.
From NativeWorld.ZERO12V.Codec.Link Require Import Crop.
From NativeWorld.Exp Require Import CropEnt.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2SpecN.
From NativeWorld.ZERO12V.Codec.Link Require Import Crop.
Require NativeWorld.Exp.VnWire NativeWorld.Exp.PostK NativeWorld.Lib.Reusable.YN0d.
Local Notation TAPI rc := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).

(* ---- the zero-crop contract of av_frame_apply_cropping at format fmt and descriptor entry desc (three planes):
   CCrop411.crop_pre7 / S_crop7 with the literal 7 -> fmt and CR_DESC7 -> desc.  At fmt 7, desc CR_DESC7 it is
   S_crop7 by conversion.  Its proof at a format is a callee obligation (CLJR: CCrop411.crop7_holds). ---- *)
Section spec. Context {rc : RunCeil}.
Variables (fmt desc : Z).
Definition crop_preP (h : hstate) (a : CropArgs) : Prop :=
  let '(f, fl, d0, d1, d2, l0, l1, l2, w, ht, kv) := a in
  0 <= f /\ f + 376 < 2 ^ 64 /\ 0 <= fl < 2 ^ 64 /\
  1 <= d0 < 2 ^ 64 /\ 1 <= d1 < 2 ^ 64 /\ 1 <= d2 < 2 ^ 64 /\
  0 <= l0 < 2 ^ 32 /\ 0 <= l1 < 2 ^ 32 /\ 0 <= l2 < 2 ^ 32 /\ 1 <= w < 2 ^ 31 /\ 1 <= ht < 2 ^ 31 /\ 0 <= kv < 2 ^ 64 /\
  h8 h f d0 /\ h8 h (f + 8) d1 /\ h8 h (f + 16) d2 /\ h8 h (f + 24) 0 /\
  h4 h (f + 64) l0 /\ h4 h (f + 68) l1 /\ h4 h (f + 72) l2 /\
  h4 h (f + 104) w /\ h4 h (f + 108) ht /\ h4 h (f + 116) fmt /\
  h8 h (f + 344) 0 /\ h8 h (f + 352) 0 /\ h8 h (f + 360) 0 /\ h8 h (f + 368) 0 /\
  (forall x, crop_W f x -> writable_at zsegs (h_mem h) x /\ ~ owned B (h_L h) (h_A h) x) /\
  img_same h desc 112 /\ h8 h CR_K kv /\
  (f + 376 <= CR_K \/ CR_K + 8 <= f) /\ (f + 376 <= desc \/ desc + 112 <= f).
Definition S_cropP : scontract CropArgs :=
  SC 512 (fun a => let '(f, fl, _, _, _, _, _, _, _, _, _) := a in [f; fl])
     (fun _ a x => let '(f, _, _, _, _, _, _, _, _, _, _) := a in f <= x < f + 376)
     crop_preP
     (fun h a h' r => r = 0 /\ hsame (fun _ => False) h h')
     s_noexit.
End spec.

Variable cp : canon_p.
Hypothesis HF : 0 <= cp_fmt cp < 2 ^ 32.
Hypothesis HDI : forall i, 0 <= i < 112 -> in_img B (cp_desc cp + i).
Local Notation SCP := (S_cropP (cp_fmt cp) (cp_desc cp)) (only parsing).

(* ================= CROP411: the format-7 crop rule CRulesC.R3_crop411 is sound =================
   R3_crop411 (CRulesC) is Targa's CropRule.R3_crop with frame->format the literal 7 and the descriptor bytes at
   (cp_desc cp) = av_pix_fmt_descriptors[7].  Its soundness is the same_rule_ok instance over the format-7 contract
   CCrop411.S_crop7 (crop7_holds, over the engine runs CCropEnt411.Lcr7) with the precondition adapter crop411_pre
   (Targa's crop3_pre with 47 -> 7 and CR_DESC -> (cp_desc cp)); the proof text is Targa's CropRule / QOI's
   QoiCropRule (helpers copied, renamed with a 7 suffix). *)

(* copied: TargaShortClosed.img_chk_sound (for CDecRules.img_chk, the same definition) *)
Lemma img_chk_sound7 : forall E m rs a n, mem_ok zsegs E m rs -> img_chk rs a n = true ->
  forall i, 0 <= i < n -> exists b, seg_rom zsegs (Z_to_bv 64 (a + i)) = Some b /\ mbyte zsegs m (a + i) = Some b.
Proof.
intros E m rs a n (_ & Hok & _) H i Hi. unfold img_chk in H. apply existsb_exists in H as (r & Hr & H).
apply andb_prop in H as [Hb H]. apply existsb_exists in H as (c & Hc & H).
destruct (c_val c) as [| |l|] eqn:Hcv; try discriminate. apply andb_prop in H as [H1 H2].
apply Z.leb_le in H1. apply Z.leb_le in H2. apply obase_eqb_eq in Hb.
rewrite Forall_forall in Hok. destruct (Hok r Hr) as (_ & _ & _ & Hch). rewrite Forall_forall in Hch.
destruct (Hch c Hc (a + i - c_off c) ltac:(unfold c_len; rewrite Hcv; cbn [cv_len]; lia)) as (b & B1 & B2).
rewrite Hcv in B1. cbn [cbyte] in B1. unfold img_byte in B1. rewrite Hb in B1, B2. cbn [base_val] in B1, B2.
replace (0 + c_off c + (a + i - c_off c)) with (a + i) in B1, B2 by lia. exists b. split; assumption.
Qed.

(* ---------- helpers (CropRule.v): a readable cell holds some value ---------- *)
Ltac ofnc := repeat match goal with |- context [Z.of_nat ?n] => let c := eval vm_compute in (Z.of_nat n) in change (Z.of_nat n) with c end.
Ltac pow2c := repeat match goal with |- context [2 ^ ?e] => let c := eval vm_compute in (2 ^ e) in change (2 ^ e) with c end.
Lemma bytes_word8_7 : forall (m : word -> option byte) a, (forall i, 0 <= i < 8 -> exists b, mbyte zsegs m (a + i) = Some b) ->
  exists v, 0 <= v < 2 ^ 64 /\ fld8 m a v.
Proof.
intros m a H.
destruct (H 0 ltac:(lia)) as [b0 H0]. destruct (H 1 ltac:(lia)) as [b1 H1]. destruct (H 2 ltac:(lia)) as [b2 H2].
destruct (H 3 ltac:(lia)) as [b3 H3]. destruct (H 4 ltac:(lia)) as [b4 H4]. destruct (H 5 ltac:(lia)) as [b5 H5].
destruct (H 6 ltac:(lia)) as [b6 H6]. destruct (H 7 ltac:(lia)) as [b7 H7].
pose proof (bv_unsigned_in_range 8 b0) as R0. pose proof (bv_unsigned_in_range 8 b1) as R1. pose proof (bv_unsigned_in_range 8 b2) as R2.
pose proof (bv_unsigned_in_range 8 b3) as R3. pose proof (bv_unsigned_in_range 8 b4) as R4. pose proof (bv_unsigned_in_range 8 b5) as R5.
pose proof (bv_unsigned_in_range 8 b6) as R6. pose proof (bv_unsigned_in_range 8 b7) as R7.
change (bv_modulus 8) with 256 in *.
set (x0 := bv_unsigned b0) in *. set (x1 := bv_unsigned b1) in *. set (x2 := bv_unsigned b2) in *. set (x3 := bv_unsigned b3) in *.
set (x4 := bv_unsigned b4) in *. set (x5 := bv_unsigned b5) in *. set (x6 := bv_unsigned b6) in *. set (x7 := bv_unsigned b7) in *.
exists (x0 + 256 * x1 + 256 * 256 * x2 + 16777216 * x3 + 4294967296 * x4 + 1099511627776 * x5 + 281474976710656 * x6 + 72057594037927936 * x7).
split; [pow2c; lia|]. intros k Hk.
assert (BB : forall (b : byte) z, z = bv_unsigned b -> Z_to_bv 8 z = b) by (intros b z ->; apply Z_to_bv_bv_unsigned).
do 8 (destruct k as [|k]; [
  ofnc; first [rewrite H0 | rewrite H1 | rewrite H2 | rewrite H3 | rewrite H4 | rewrite H5 | rewrite H6 | rewrite H7]; f_equal; symmetry; apply BB;
  unfold le_byte; ofnc; rewrite Z.shiftr_div_pow2 by lia; pow2c; fold x0 x1 x2 x3 x4 x5 x6 x7; Z.div_mod_to_equations; lia |]).
lia.
Qed.
Lemma bytes_word4_7 : forall (m : word -> option byte) a, (forall i, 0 <= i < 4 -> exists b, mbyte zsegs m (a + i) = Some b) ->
  exists v, 0 <= v < 2 ^ 32 /\ fld4 m a v.
Proof.
intros m a H.
destruct (H 0 ltac:(lia)) as [b0 H0]. destruct (H 1 ltac:(lia)) as [b1 H1]. destruct (H 2 ltac:(lia)) as [b2 H2].
destruct (H 3 ltac:(lia)) as [b3 H3].
pose proof (bv_unsigned_in_range 8 b0) as R0. pose proof (bv_unsigned_in_range 8 b1) as R1. pose proof (bv_unsigned_in_range 8 b2) as R2.
pose proof (bv_unsigned_in_range 8 b3) as R3.
change (bv_modulus 8) with 256 in *.
set (x0 := bv_unsigned b0) in *. set (x1 := bv_unsigned b1) in *. set (x2 := bv_unsigned b2) in *. set (x3 := bv_unsigned b3) in *.
exists (x0 + 256 * x1 + 256 * 256 * x2 + 16777216 * x3).
split; [pow2c; lia|]. intros k Hk.
assert (BB : forall (b : byte) z, z = bv_unsigned b -> Z_to_bv 8 z = b) by (intros b z ->; apply Z_to_bv_bv_unsigned).
do 4 (destruct k as [|k]; [
  ofnc; first [rewrite H0 | rewrite H1 | rewrite H2 | rewrite H3]; f_equal; symmetry; apply BB;
  unfold le_byte; ofnc; rewrite Z.shiftr_div_pow2 by lia; pow2c; fold x0 x1 x2 x3; Z.div_mod_to_equations; lia |]).
lia.
Qed.
Lemma crk_readable7 : forall (m : word -> option byte) i, 0 <= i < 8 -> exists b, mbyte zsegs m (CR_K + i) = Some b.
Proof.
assert (C : forallb (fun k => match img_byte zsegs (CR_K + Z.of_nat k) with Some _ => true | None => false end) (seq 0 8) = true)
  by (vm_compute; reflexivity).
intros m i Hi. rewrite forallb_forall in C. specialize (C (Z.to_nat i) ltac:(apply in_seq; lia)). rewrite Z2Nat.id in C by lia.
unfold mbyte. destruct (m (Z_to_bv 64 (CR_K + i))) as [b|]; [exists b; reflexivity|].
unfold img_byte in C. destruct (seg_rom zsegs (Z_to_bv 64 (CR_K + i))) as [b|]; [exists b; reflexivity | discriminate C].
Qed.
Lemma crz_at_sound7 : forall E m rs b o n, mem_ok zsegs E m rs -> zero_at rs b o n = true ->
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
Lemma crz8_sound7 : forall E m rs b o, mem_ok zsegs E m rs -> zero8 rs b o = true -> fld8 m (base_val E b + o) 0.
Proof.
intros E m rs b o HM H k Hk.
assert (Z0 : Z_to_bv 8 (le_byte 0 8 k) = Z_to_bv 8 0) by (do 8 (destruct k as [|k]; [reflexivity|]); lia).
rewrite Z0. unfold zero8 in H. apply orb_prop in H as [H|H].
- exact (crz_at_sound7 E m rs b o 8 HM H (Z.of_nat k) ltac:(lia)).
- apply andb_prop in H as [H1 H2]. destruct (Z_lt_ge_dec (Z.of_nat k) 4) as [Lo|Hi].
  + exact (crz_at_sound7 E m rs b o 4 HM H1 (Z.of_nat k) ltac:(lia)).
  + pose proof (crz_at_sound7 E m rs b (o + 4) 4 HM H2 (Z.of_nat k - 4) ltac:(lia)) as Q.
    replace (base_val E b + (o + 4) + (Z.of_nat k - 4)) with (base_val E b + o + Z.of_nat k) in Q by lia. exact Q.
Qed.
Lemma U_lit7 : forall E z, 0 <= z < 2 ^ 64 -> U E (SLit z) = z.
Proof. intros E z Hz. unfold U. cbn [sv_denot]. rewrite unsigned_lit, zcanon_small by lia. reflexivity. Qed.
Lemma pos31_ok7 : forall E G v, facts_ok E G -> pos31 G v = true -> 1 <= U E v < 2 ^ 31.
Proof.
intros E G v HG H. unfold pos31 in H. apply orb_prop in H as [H|H].
- destruct v as [z| a o | | | | | | | | |]; try discriminate.
  + apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.ltb_lt in H2. rewrite U_lit7 by lia. lia.
  + destruct o; try discriminate. destruct (fact_of (f_atoms G) a) as [fa|] eqn:Hf; [|discriminate].
    apply andb_prop in H as [H1 H2]. apply Z.leb_le in H1. apply Z.ltb_lt in H2.
    destruct HG as (HGa & _). destruct (fact_of_sound E _ a fa HGa Hf) as (Hr & _).
    unfold U. rewrite Exp.FnBaseH.denot_off0. lia.
- apply andb_prop in H as [H1 H2]. pose proof (ltu31_ok E G v HG H1) as R.
  pose proof (dec_true_ok E G _ _ _ HG H2) as Hb. cbn [branch_taken] in Hb. apply negb_true_iff in Hb.
  unfold bv_ltu in Hb. apply Z.ltb_ge in Hb. fold (U E v) (U E (SLit 1)) in Hb. rewrite (U_lit7 E 1) in Hb by lia. lia.
Qed.
Lemma crk_img7 : forall i, 0 <= i < 8 -> in_img B (CR_K + i).
Proof. intros i Hi. apply NativeWorld.Lib.Reusable.YN0d.in_img1_img. hnf. unfold CR_K. lia. Qed.
(* copied: TargaRules2Sound.same_rule_ok7 ("literal result, nothing changes" rules from any contract that says so) *)
Section same. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Theorem same_rule_ok7 : forall Args (S : scontract Args) PC (G : glink Args) chk (z : Z) (step : nat),
  s_holds API S PC -> 0 <= sc_stk S ->
  pre_ok API Args S PC G (fun ss gs ra k =>
     r2_check (zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => Some (SLit z)))) ss gs ra k && true) ->
  (forall h a h' r, sc_pre S h a -> sc_ret S h a h' r -> Z_to_bv 64 r = Z_to_bv 64 z /\ hsame (fun _ => False) h h') ->
  mruleL_ok API [zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => Some (SLit z)))].
Proof.
intros Args S PC G chk z step SH STK0 Hpre Hret.
apply (mrule_of_outcomes API Args S PC G
  [(zrule (sc_stk S) PC step (ZS chk ss_mem (fun _ => Some (SLit z))),
    fun h (_ : Args) h' r => Z_to_bv 64 r = Z_to_bv 64 z /\ hsame (fun _ => False) h h')] SH).
- constructor; [|constructor]. intros k. cbn [fst zrule r2_k]. lia.
- exact Hpre.
- intros h a h' r Hp Hr. constructor. exact (Hret h a h' r Hp Hr).
- constructor; [|constructor]. exact (zrule_same_real API AX Args S PC G chk z step STK0).
Qed.
End same.
Section m. Context {rc : RunCeil}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation AXr := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx rc) (only parsing).
Let MR := aa_MR API.
Let LAWS := aa_laws API.

Lemma plane_ok7 : forall E L A m md G gs k rs bF o, facts_ok E G -> HeapInv E L A (gbx E gs) k -> MR L A m md ->
  mem_ok zsegs E m rs -> plane_chk G gs rs bF o = true -> exists d, 1 <= d < 2 ^ 64 /\ fld8 m (u E bF + o) d.
Proof.
intros E L A m md G gs k rs bF o HG HH HMR HM H. unfold plane_chk in H.
destruct (cval_at rs (Some bF) o 8) as [v|] eqn:C; [|discriminate].
destruct v as [| bd od | | | | | | | | |]; try discriminate.
destruct (in_blk_ok API E L A m md G gs k bd od od HG HH HMR H) as (p & s & _ & _ & Ho0 & Ho1 & Hl & Hh).
pose proof YM05.alloc_ceiling_val as ACV.
pose proof (cval8 E m rs _ _ _ HM C) as F. cbn [base_val] in F. fold (u E bF) in F.
assert (UV : U E (SOff bd od) = u E bd + od) by (unfold U; rewrite u_den; cbn [zden]; rewrite !(zc_small (u E bd + od)) by lia; reflexivity).
rewrite UV in F. exists (u E bd + od). split; [lia | exact F].
Qed.

Definition GtrueC7 : glink CropArgs := fun _ _ _ _ _ _ _ _ _ => True.
Lemma crop411_pre :
  pre_ok API CropArgs SCP CR_ENTRY GtrueC7
    (fun ss gs ra k => zcheck (sc_stk SCP) CR_ENTRY (N3_crop cp) ss gs ra (zsp ss) k && true).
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
assert (STK0 : 0 <= sc_stk SCP) by (cbn; lia).
destruct (@call_pre_intro_k (fp_of ms) rc B MR (sc_stk SCP) STK0 E ss ms L A md (zsp ss) HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
split.
{ unfold f_entry, f_at, cstate. cbn [s_fx s_regs s_mem s_md]. rewrite Hshape at 1. reflexivity. }
split.
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
cbn [zs_chk N3_crop] in Hns. unfold crop_chk3 in Hns. apply andb_prop in Hns as [_ Hns].
destruct (sr_get (ss_regs ss) 10) as [| bF oF | | | | | | | | | ] eqn:R10; try discriminate.
cbv zeta in Hns. repeat rewrite andb_true_iff in Hns.
destruct Hns as ((((((((((Hb & P0) & P1) & P2) & Z3) & Hwhf) & C0) & C1) & C2) & C3) & Himg).
destruct (cval_at (ss_mem ss) (Some bF) (oF + 104) 4) as [vw|] eqn:Cw; [|discriminate].
destruct (cval_at (ss_mem ss) (Some bF) (oF + 108) 4) as [vh|] eqn:Ch; [|discriminate].
destruct (cval_at (ss_mem ss) (Some bF) (oF + 116) 4) as [vf|] eqn:Cf; [|discriminate].
destruct vf as [zf| | | | | | | | | |]; try discriminate.
repeat rewrite andb_true_iff in Hwhf. destruct Hwhf as ((Hzf & Pw) & Ph). apply Z.eqb_eq in Hzf. subst zf.
pose proof YM05.alloc_ceiling_val as ACV.
destruct (in_blk_ok API E L A mem md _ gs k bF oF (oF + 376) HG HH HMR Hb) as (pf & sf & Hpf1 & Hpfa & Ho0 & Ho1 & Hcl & Hch).
set (f := bv_unsigned (getr regs 10%bv)). set (fl := bv_unsigned (getr regs 11%bv)).
assert (Ef : f = u E bF + oF).
{ unfold f, regs. rewrite (Hregs 10%bv). change (sr_get (ss_regs ss) 10%bv) with (sr_get (ss_regs ss) 10). rewrite R10.
  rewrite u_den. cbn [zden]. rewrite !(zc_small (u E bF + oF)) by lia. reflexivity. }
assert (PRES : forall x, f <= x < f + 376 -> present mem x /\ ~ owned B L A x).
{ intros x Hx. destruct (mr_blocks B MR LAWS L A mem md pf sf (x - u E bF) HMR Hpf1 ltac:(lia)) as (Q1 & _ & _ & Q2).
  rewrite Hpfa in Q1, Q2. replace (u E bF + (x - u E bF)) with x in Q1, Q2 by lia. split; assumption. }
assert (RD : forall x, f <= x < f + 376 -> exists b, mbyte zsegs mem x = Some b).
{ intros x Hx. destruct (proj1 (PRES x Hx)) as [b Hb']. exists b. unfold mbyte. rewrite Hb'. reflexivity. }
assert (NIMG : forall x, f <= x < f + 376 -> ~ in_img B x).
{ intros x Hx. pose proof (ax_blocks_img AXr L A mem md pf sf (x - u E bF) HMR Hpf1 ltac:(lia)) as Q.
  rewrite Hpfa in Q. replace (u E bF + (x - u E bF)) with x in Q by lia. exact Q. }
destruct (plane_ok7 E L A mem md _ gs k _ bF oF HG HH HMR HM P0) as (d0 & Rd0 & Fd0).
destruct (plane_ok7 E L A mem md _ gs k _ bF (oF + 8) HG HH HMR HM P1) as (d1 & Rd1 & Fd1).
destruct (plane_ok7 E L A mem md _ gs k _ bF (oF + 16) HG HH HMR HM P2) as (d2 & Rd2 & Fd2).
destruct (bytes_word4_7 mem (f + 64) ltac:(intros i Hi; apply RD; lia)) as (l0 & Rl0 & Fl0).
destruct (bytes_word4_7 mem (f + 68) ltac:(intros i Hi; apply RD; lia)) as (l1 & Rl1 & Fl1).
destruct (bytes_word4_7 mem (f + 72) ltac:(intros i Hi; apply RD; lia)) as (l2 & Rl2 & Fl2).
destruct (bytes_word8_7 mem CR_K (crk_readable7 mem)) as (kv & Rkv & Fkv).
pose proof (pos31_ok7 E _ _ HG Pw) as Rw. pose proof (pos31_ok7 E _ _ HG Ph) as Rh.
assert (ZF : forall o, zero8 (ss_mem ss) (Some bF) (oF + o) = true -> fld8 mem (f + o) 0).
{ intros o Hz. pose proof (crz8_sound7 E mem _ _ _ HM Hz) as F. cbn [base_val] in F. fold (u E bF) in F.
  replace (f + o) with (u E bF + (oF + o)) by lia. exact F. }
assert (C4 : forall o v, cval_at (ss_mem ss) (Some bF) (oF + o) 4 = Some v -> U E v < 2 ^ 32 -> fld4 mem (f + o) (U E v)).
{ intros o v Hc Hv. pose proof (cval4 E mem _ _ _ _ HM Hc Hv) as F. cbn [base_val] in F. fold (u E bF) in F.
  replace (f + o) with (u E bF + (oF + o)) by lia. exact F. }
exists (f, fl, d0, d1, d2, l0, l1, l2, U E vw, U E vh, kv). split; [exact I|]. split.
2:{ intros h' x []. }
unfold cstate. split; [split; [exact Hfrm | split; [|exact Hcpre]]|split].
- intros i v Hn Hi. cbn [sc_a S_cropP] in Hn.
  destruct i as [|[|i]]; cbn [nth_error] in Hn; try (destruct i; discriminate); injection Hn as <-; cbn [s_regs].
  + replace (Z_to_bv 5 (10 + Z.of_nat 0)) with (10%bv : reg) by (apply bv_eq; reflexivity). symmetry. apply Z_to_bv_bv_unsigned.
  + replace (Z_to_bv 5 (10 + Z.of_nat 1)) with (11%bv : reg) by (apply bv_eq; reflexivity). symmetry. apply Z_to_bv_bv_unsigned.
- intros x Hx Hs0. cbn [sc_fp S_cropP hs s_L s_A s_mem s_md s_regs] in Hx. unfold scratch_k in Hs0. cbn [s_regs] in Hs0.
  unfold spZ in Hs0. fold regs in Hs0. cbn [sc_stk S_cropP] in Hs0, Hsplo.
  destruct Hs0 as [Hs0|Hs0]; [lia|].
  exact (NIMG x Hx (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs0))).
- cbn [sc_pre S_cropP crop_preP hs s_L s_A s_mem s_md]. unfold h8, h4. cbn [h_mem h_L h_A].
  pose proof (bv_unsigned_in_range 64 (getr regs 11%bv)) as Rfl. change (bv_modulus 64) with (2 ^ 64) in Rfl. fold fl in Rfl.
  split; [lia|]. split; [lia|]. split; [exact Rfl|].
  split; [exact Rd0|]. split; [exact Rd1|]. split; [exact Rd2|]. split; [exact Rl0|]. split; [exact Rl1|]. split; [exact Rl2|].
  split; [exact Rw|]. split; [exact Rh|]. split; [exact Rkv|].
  split; [replace f with (u E bF + oF) by lia; exact Fd0|].
  split; [replace (f + 8) with (u E bF + (oF + 8)) by lia; exact Fd1|].
  split; [replace (f + 16) with (u E bF + (oF + 16)) by lia; exact Fd2|].
  split; [exact (ZF 24 Z3)|].
  split; [exact Fl0|]. split; [exact Fl1|]. split; [exact Fl2|].
  split; [exact (C4 104 vw Cw ltac:(lia))|]. split; [exact (C4 108 vh Ch ltac:(lia))|].
  split; [pose proof (C4 116 (SLit (cp_fmt cp)) Cf ltac:(rewrite U_lit7 by lia; lia)) as F; rewrite U_lit7 in F by lia; exact F|].
  split; [exact (ZF 344 C0)|]. split; [exact (ZF 352 C1)|]. split; [exact (ZF 360 C2)|]. split; [exact (ZF 368 C3)|].
  split.
  { intros x Hx. unfold crop_W in Hx. destruct (PRES x ltac:(lia)) as [Q1 Q2]. split; [apply (present_writable B); exact Q1 | exact Q2]. }
  split.
  { intros i Hi. cbn [h_mem]. destruct (img_chk_sound7 E mem _ _ _ HM Himg i Hi) as (bb & R & M). unfold img_byte. rewrite R. exact M. }
  split; [exact Fkv|].
  split.
  + destruct (Z_le_gt_dec (f + 376) CR_K) as [|G1]; [left; assumption|].
    destruct (Z_le_gt_dec (CR_K + 8) f) as [|G2]; [right; assumption|]. exfalso.
    apply (NIMG (Z.max f CR_K) ltac:(lia)). replace (Z.max f CR_K) with (CR_K + (Z.max f CR_K - CR_K)) by lia. apply crk_img7. lia.
  + destruct (Z_le_gt_dec (f + 376) (cp_desc cp)) as [|G1]; [left; assumption|].
    destruct (Z_le_gt_dec ((cp_desc cp) + 112) f) as [|G2]; [right; assumption|]. exfalso.
    apply (NIMG (Z.max f (cp_desc cp)) ltac:(lia)). replace (Z.max f (cp_desc cp)) with ((cp_desc cp) + (Z.max f (cp_desc cp) - (cp_desc cp))) by lia. apply HDI. lia.
Qed.

(* ---------- THE RULE IS SOUND (no premise) ---------- *)
Hypothesis HCROP : s_holds API SCP CR_ENTRY.
Theorem R3_crop_okP : mruleL_ok API [R3_crop cp].
Proof.
exact (same_rule_ok7 API AXr CropArgs SCP CR_ENTRY GtrueC7 (crop_chk3 cp) 0 0%nat HCROP
         ltac:(cbn; lia) crop411_pre
         (fun h a h' r _ Hr => conj (f_equal (Z_to_bv 64) (proj1 Hr)) (proj2 Hr))).
Qed.
End m.
End NativeWorldImage.
