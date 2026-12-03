(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/Structure/Open/Aura2RangeClasses.v by the installed
   retarget_decoder_next.py --add (tag Aura2=ZERO12V; literal decisions runs/zero12v-pipe3/port/a2-z12-decisions2.json) and
   runs/zero12v-pipe3/scripts/fix_names.py (AURA2 rule-table modules -> Codec.Rule.Z12Check / Z12Inst; a2_ -> z12_).  Run
   names 'zero12v-skel*', 'zero12v-walks*', 'zero12v-entry*' in the comments below are AURA2's runs (aura2-...), renamed by
   the tag pass; AURA2 job / certificate names in comments describe AURA2's data, not ZERO12V's. *)
(* ZERO12VRangeClasses: header copied from the CLJR-ported RangeHarnessK (runs/zero12v-skel). *)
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

From NativeWorld.Exp Require Import DrvJCDefs.
From Exp Require SmallMapBudget.
From NativeWorld.Exp Require Import DrvJCSound DrvJCGDefs.
From NativeWorld.Exp Require Import DrvJCGSound.
From NativeWorld.Exp Require Import DrvJCGSoundQ DrvJCHead DrvJCX DrvJCXT GhostRen.

From NativeWorld.Exp Require Import DrvU.
From NativeWorld.ZERO12V.Codec Require Import ZERO12VDrvUC.
From NativeWorld.ZERO12V.Codec.Link Require Dec4Room.
Require NativeWorld.ZERO12V.Codec.Rule.Z12Check NativeWorld.ZERO12V.Codec.Rule.Z12Check NativeWorld.Exp.Canon.DecCanonLibU.
Local Notation TAPI rc := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
From Skel Require Import SkCut.
From NativeWorld.VSkel Require Import VsBridgeA.
Local Notation GoodV := (@VsBridgeA.GoodV native_image_ctx) (only parsing).
From NativeWorld.VSkel Require Import VsBridge ZERO12VPieceC.
Local Notation ILB := (@VsBridge.ILB native_image_ctx) (only parsing).
From NativeWorld.VSkel Require Import ZERO12VSkelU.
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
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt DrvPEntOk LeafEnt LeafDefs.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound DrvPEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW DrvLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKLeaf.
From Exp Require Bal7a.
From Exp Require Import ResB.
From NativeWorld.Exp Require Import VnEnt VnEntOk.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer Require Statements.
From NativeWorld.Lib.Reusable Require Import YL1a YL1c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib Require Import ZShape.
From NativeWorld.Lib Require Import ZComplete ZAllocator ZNet.
From NativeWorld.Exp Require Import VnWire LeafEnt.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import CfgDefs DrvJ2Defs DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From Exp Require Import ResA ReaAllocRealloc ReaAllocReallocOK ReaRes RnBig1 Bal2 Bal3 Bal4a Bal5c Bal6b Bal7a Bal7b Bal7i Bal7j DrvBRes.
From NativeWorld.Exp Require Import DrvBDefs.
From Skel Require Import SkCut.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge.
From NativeWorld.Exp Require Import DrvJ2Ent DrvJ2EntOk DrvJ2LDefs DrvJCDefs DrvJCSound.
From NativeWorld.Exp Require Import DrvJCGDefs.

From NativeWorld.Exp Require Import VnEnt VnEntOk VnLRLeaf DrvKLeaf ZERO12VEntJ ZERO12VHI ZERO12VNetStart VnWire DrvJ2EntOk DrvJ2LDefs.
From NativeWorld.ZERO12V.Composition Require Import ZERO12VTop ZERO12VClasses.
Require Import NativeWorld.VSkel.ZERO12VCutGraphK.
Local Notation l_bytes4 := (@NativeWorld.Exp.LeafEnt.l_bytes4 native_image_ctx) (only parsing).
Local Notation l_chunk_cval := (@NativeWorld.Exp.LeafEnt.l_chunk_cval native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Import ListNotations. Open Scope Z_scope.
From NativeWorld.VSkel Require Import ZERO12VHarnessFacts.
Require Import NativeWorld.VSkel.Open.RangeHarnessK.
(* ZERO12V-SKEL SCRATCH (runs/zero12v-skel, job zero12v-skel, 2026-11-27; PLAYBOOK rule 9).
   ZERO12VRangeClasses: CLJR's RangeClassesK.cljr_contract_from_range_entriesK at ZERO12V's world (proof verbatim but for
   names), with the walk interface of OpenInterfaces made explicit: the stop lists xsE (entry) and xsH (heads) are
   parameters (CLJR fixed CK_XSE / open_body_xs), the entry certificates are checked at tracked limit 30 (ZERO12V's entry
   jobs: MG 30) and the head certificates at a parameter Mh <= 48 with its room fact (45: z12_xheld.py, as CLJR's ck_Mg;
   30: the small body), table Z12Check.RULES_Z12X, grow list
   GROW_CANON p_a.  Hypotheses of the theorem: the length / class side conditions, the class conditions in the entry
   environment, and the walk verdict facts (first entry, later entry, heads) with their side conditions. *)
Local Notation grows := (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON NativeWorld.ZERO12V.Codec.Rule.Z12Check.p_z12).
Definition walk_headA := (sstate * nat * list (nat * sv))%type.
Definition first_startR (lo hi : Z) (cs : list acond) : sstate := retain_conds (p_entryJ V_RELRO lo hi (SLit 0) (SOff 43 0)) cs.
Definition later_startR (lo hi : Z) (cs : list acond) : sstate := retain_conds (p_entryJ V_RELRO lo hi (SLit L_C) (SLit 0)) cs.
Definition walk_okA {fx : FPState} (xs : list Z) (Mg : nat) :=
  driveC_ok true leafJ 64 128 (2^28+64) xs 8 NativeWorld.ZERO12V.Codec.Rule.Z12Check.RULES_Z12X Mg.
Definition entry_onKA (xsE : list Z) (HS : list walk_headA) (c : certC) (st : sstate) : Prop :=
  forall fx, walk_okA (fx:=fx) xsE 30 (map tj HS) c st NativeWorld.Exp.DrvGen.K0 [] = true.
Definition heads_onKA (xsH : list Z) (Mh : nat) (HS : list walk_headA) : Prop :=
  forall i P k g, nth_error HS i = Some (P,k,g) -> (KLR<=k)%nat /\
  exists c, (forall fx, walk_okA (fx:=fx) xsH Mh [] c P k g = true) /\ sideCG grows Mh c g.
Theorem zero12v_contract_from_range_entriesK : forall (Q:Z->list byte->Prop) lo hi cs HS cf cl xsE xsH (Mh:nat),
 (Mh <= 48)%nat -> room (SmallMapBudget.bnd_small (2+Mh) 8000 (2^28+8192) 6) (2^28+64) ->
 (forall n pl, n=Z.of_nat (length pl) -> n<2^28 -> Q n pl -> lo<=n<=hi /\ ((lo=0 /\ hi=1024 /\ n=1024) \/ (1025<=lo /\ hi<=2^28))) ->
 (forall regs fregs v40 v41 v43 pl p, Q (Z.of_nat (length pl)) pl -> conditions_hold (l_envJ regs fregs v40 v41 v43 pl p) cs) ->
 entry_onKA xsE HS cf (first_startR lo hi cs) -> entry_onKA xsE HS cl (later_startR lo hi cs) ->
 sideCG grows 30 cf [] -> sideCG grows 30 cl [] -> heads_onKA xsH Mh HS ->
 zero12v_contract_nl_onQ RIa BdA Q.
Proof.
intros Q lo hi cs HS cf cl xsE xsH Mh HMh ROOMH R Cond VF VL SF SL Heads.
intros rc fx L A regs mem md p n pl b K HQ [[HP HI] HRIA] Hfrm HK.
assert (Hlen:n=Z.of_nat (length pl)) by (destruct HP as [_ [Hlen _]];exact Hlen).
assert (Hroom : n<2^28).
{ destruct HP as [_ [_ [_ [_ [HR _]]]]]. exact HR. }
destruct (R n pl Hlen Hroom HQ) as [Hn Hrng].
pose proof (pre_anull_of_netV rc fx L A regs mem md p n pl b HP HRIA) as HPa.
assert (HR : forall a, p_hrV a -> mbyte zsegs mem a = seg_rom zsegs (Z_to_bv 64 a)).
{ destruct HP as [HP0 _]. destruct HP0 as (_ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & _ & Hro).
  intros a Ha. exact (Hro a (or_intror Ha)). }
change (@LIBK (net_shape BdA) pl (m_fs md) K) with (K (LL 0 (m_fs md) [])).
assert (RESF : forall A0, RK 8000 ((2 ^ 28 + 8192)) 2 A0 0 -> res_ok A0 (@lib_delta (net_shape BdA) n b))
  by (intros A0 H; exact (RIa_res rc A0 H)).
assert (HK' : vnull_K_okK (LS:=net_shape BdA) ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) 8000 ((2 ^ 28 + 8192)) 2 L A regs mem md p n b K).
{ intros l c' (fx' & L' & A' & regs' & mem' & md' & Hc & Hf' & Hpost & G1 & G2 & Hcnt & HRK').
  apply HK. exists fx', L', A', regs', mem', md'.
  split; [exact Hc|]. split; [exact Hf'|].
  split; [split; [split; [exact Hpost | right; split; [exact G1 | exact G2]] | exact HRK'] | exact Hcnt]. }
assert (VH : forall i P Kh G, nth_error HS i = Some (P,Kh,G) -> (KLR<=Kh)%nat /\ exists c,
 walk_okA (fx:=fx) xsH Mh [] c P Kh G = true /\ sideCG grows Mh c G).
{ intros i P Kh G H. destruct (Heads i P Kh G H) as [K0 [c [V S]]]. split;[exact K0|]. exists c. split;[exact (V fx)|exact S]. }
destruct (l_bytes4 mem AX_reset_cpu_flags_default_cpu_flags (fun k Hk => proj2 (rw_check_sound B 4 AX_reset_cpu_flags_default_cpu_flags ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (AX_reset_cpu_flags_default_cpu_flags + Z.of_nat k) ltac:(lia)))) as (v40 & R40 & B40).
destruct (l_bytes4 mem AX_cpu_flags (fun k Hk => proj2 (rw_check_sound B 4 AX_cpu_flags ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
  mem (AX_cpu_flags + Z.of_nat k) ltac:(lia)))) as (v41 & R41 & B41).
destruct HI as [Hc0 | (HcC & Hl0)].
- (* the first call: c = NULL *)
  destruct (l_bytes4 mem AX_av_log_level (fun k Hk => proj2 (rw_check_sound B 4 AX_av_log_level ltac:(vm_compute; reflexivity) ltac:(lia) ltac:(lia)
    mem (AX_av_log_level + Z.of_nat k) ltac:(lia)))) as (v43 & R43 & B43).
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk AX_c (CVal 8 (SLit 0))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR 0 Hc0)).
  assert (Hl : chunk_ok zsegs (l_envJ regs fp_regs v40 v41 v43 pl p) mem 0 (mkChunk AX_av_log_level (CVal 4 (SOff 43 0))))
    by exact (l_chunk_cval (l_envJ regs fp_regs v40 v41 v43 pl p) mem AX_av_log_level 4 (SOff 43 0) v43
                ltac:(rewrite l_denot_off0; reflexivity) ltac:(lia) B43).
  eapply (zero12v_harness_piece_rangeK (LS:=net_shape BdA) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
  xsE xsH cs Mh L A regs mem md p n pl b BdA (SLit 0) (SOff 43 0) v40 v41 v43 lo hi K HP HPa HRIA RESF Hfrm Hn Hrng).
  + apply Cond. rewrite <- Hlen; exact HQ.
  + exact HR.
  + exact R40.
  + exact R41.
  + exact B40.
  + exact B41.
  + exact Hc.
  + exact Hl.
  + exact vnull_hw4_in_hw.
  + exact HMh.
  + exact ROOMH.
  + exact (VF fx).
  + exact SF.
  + exact VH.
  + exact HK'.
- (* a later call: c = the decoder, av_log_level = 0 *)
  assert (B43 : forall k, (k < 4)%nat -> mbyte zsegs mem (AX_av_log_level + Z.of_nat k) = Some (Z_to_bv 8 (le_byte 0 4 k))).
  { intros k Hk. pose proof (Hl0 (Z.of_nat k) ltac:(lia)) as X. rewrite X.
    destruct k as [|[|[|[|k]]]]; try lia; reflexivity. }
  assert (Hc : forall E, chunk_ok zsegs E mem 0 (mkChunk AX_c (CVal 8 (SLit L_C))))
    by (intros E; exact (word_mem_chunk_ok B E mem L_CADDR L_C HcC)).
  assert (Hl : chunk_ok zsegs (l_envJ regs fp_regs v40 v41 0 pl p) mem 0 (mkChunk AX_av_log_level (CVal 4 (SLit 0))))
    by exact (l_chunk_cval (l_envJ regs fp_regs v40 v41 0 pl p) mem AX_av_log_level 4 (SLit 0) 0 eq_refl ltac:(lia) B43).
  eapply (zero12v_harness_piece_rangeK (LS:=net_shape BdA) vnull_AX ((@NativeWorld.Exp.VnWire.vnull_PMRA native_image_ctx) rc) ((@NativeWorld.Exp.VnWire.vnull_TABS native_image_ctx) rc fx) ((@NativeWorld.Exp.VnWire.vnull_RN native_image_ctx) rc)
  xsE xsH cs Mh L A regs mem md p n pl b BdA (SLit L_C) (SLit 0) v40 v41 0 lo hi K HP HPa HRIA RESF Hfrm Hn Hrng).
  + apply Cond. rewrite <- Hlen; exact HQ.
  + exact HR.
  + exact R40.
  + exact R41.
  + exact B40.
  + exact B41.
  + exact Hc.
  + exact Hl.
  + exact vnull_hw4_in_hw.
  + exact HMh.
  + exact ROOMH.
  + exact (VL fx).
  + exact SL.
  + exact VH.
  + exact HK'.
Qed.
End NativeWorldImage.
Print Assumptions zero12v_contract_from_range_entriesK.
