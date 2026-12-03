(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/Structure/Aura2HarnessFacts.v by the installed
   retarget_decoder_next.py --add (tag Aura2=ZERO12V; literal decisions runs/zero12v-pipe3/port/a2-z12-decisions2.json) and
   runs/zero12v-pipe3/scripts/fix_names.py (AURA2 rule-table modules -> Codec.Rule.Z12Check / Z12Inst; a2_ -> z12_).  Run
   names 'zero12v-skel*', 'zero12v-walks*', 'zero12v-entry*' in the comments below are AURA2's runs (aura2-...), renamed by
   the tag pass; AURA2 job / certificate names in comments describe AURA2's data, not ZERO12V's. *)
(* ZERO12VDrvUC (2026-11-22, runs/zero12v-huge): the bridge from the closed ZERO12V rule table to the walks.  Header from DrvUCljr. *)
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
From NativeWorld.VSkel Require Import ZERO12VCutGraph.
Local Notation l_bytes4 := (@NativeWorld.Exp.LeafEnt.l_bytes4 native_image_ctx) (only parsing).
Local Notation l_chunk_cval := (@NativeWorld.Exp.LeafEnt.l_chunk_cval native_image_ctx) (only parsing).
Local Notation leafP_K := (@NativeWorld.Exp.DrvKLeaf.leafP_K native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation vnull_AX := (@NativeWorld.Exp.VnWire.vnull_AX native_image_ctx) (only parsing).
Import ListNotations. Open Scope Z_scope.
Lemma vnull_hw4_in_hw : forall a, hw4 a -> exists q, In q (ms_hw src0_msyms) /\ fst q <= a < snd q.
Proof.
intros a Ha. unfold hw4 in Ha.
destruct Ha as [Ha|[Ha|[Ha|Ha]]];
  [exists (nth 0 (ms_hw src0_msyms) (0, 0)) | exists (nth 1 (ms_hw src0_msyms) (0, 0))
  | exists (nth 2 (ms_hw src0_msyms) (0, 0)) | exists (nth 3 (ms_hw src0_msyms) (0, 0))];
  (split; [apply nth_In; vm_compute; repeat constructor | exact Ha]).
Qed.
Lemma room_BdA_a : room (rb_iter 4 BdA) RES_N.
Proof.
unfold BdA, rb_iter, rb_step, room, Bal7a.bnd, brkb, MAXD, shcap, page_round, hmN, LmN, RES_N, MG_LIVE, MG_SLOTS, MG_REQ, MMAX, PGSZ, IB, UNIT,
  METAS_PER_AREA; cbn; lia.
Qed.
Lemma pre_anull_of_netV : forall (rc : RunCeil) (fx : FPState) L A regs mem md p n pl b,
  lib_pre_x (LS:=net_shape BdA) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) LIB_STACK EMPTY L A regs mem md RA_LIB p n pl b ->
  RIa rc A ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) src0_msyms ((@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx) rc) LIB_STACK EMPTY L A regs mem md RA_LIB p n pl BdA.
Proof.
intros rc fx L A regs mem md p n pl b [HP0 [Hlen [HD [_ [_ R]]]]] HRI.
split; [exact HP0|]. split; [exact Hlen|]. split; [exact HD|]. split; [exact (RIa_res rc A HRI)|].
split; [exact room_BdA_a | exact R].
Qed.


Definition retain_conds (s:sstate) (cs:list acond) := fold_left add_cond cs s.
Fixpoint conditions_hold (E:env) (cs:list acond) : Prop := match cs with []=>True|c::t=>acond_ok E c /\ conditions_hold E t end.
Section c. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Lemma zero12v_inv_add_cond : forall E ss ms md L A gb k c,
  Inv API E ss ms md L A gb k -> acond_ok E c -> Inv API E (add_cond ss c) ms md L A gb k.
Proof.
intros E ss ms md L A gb k [cc ca cb] (HS & HA & HR) Hc.
split; [apply st_okF_add_cond; assumption|]. split; [exact HA | exact HR].
Qed.
Lemma zero12v_inv_retain_conds : forall cs E ss ms md L A gb k,
  Inv API E ss ms md L A gb k -> conditions_hold E cs -> Inv API E (retain_conds ss cs) ms md L A gb k.
Proof.
induction cs as [|c cs IH]; intros E ss ms md L A gb k HI HC; [exact HI|].
destruct HC as [Hc HC]. cbn [retain_conds fold_left]. apply IH; [apply zero12v_inv_add_cond|]; assumption.
Qed.
Lemma ss_mem_retain_conds : forall cs s, ss_mem (retain_conds s cs) = ss_mem s.
Proof. unfold retain_conds. induction cs as [|c cs IH]; intros s; [reflexivity|]. cbn [fold_left]. rewrite IH. reflexivity. Qed.
End c.

Section c. Context {fx : FPState} {rc : RunCeil}. Variable API : AllocAPI B.
Lemma InvL_retain_conds : forall cs E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k,
  InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k -> conditions_hold E cs ->
  InvL API E0 mem0 md0 L0 A0 gb0 STK E (retain_conds ss cs) ms md L A gb k.
Proof.
intros cs E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gb k (((HI & Hid) & HPay) & HRel & Hrest) HC.
split; [split; [split; [exact (zero12v_inv_retain_conds API cs E ss ms md L A gb k HI HC) | exact Hid] | exact HPay]|].
split; [rewrite ss_mem_retain_conds; exact HRel | exact Hrest].
Qed.
End c.

Lemma cfg_ed_at_1024 : forall regs fregs v40 v41 v43 pl p,
  Z.of_nat (length pl)=1024 -> cfg_ed (ed (l_envJ regs fregs v40 v41 v43 pl p)).
Proof.
intros regs fregs v40 v41 v43 pl p H. unfold cfg_ed. change (ed _ 0%nat) with pl.
change (ed (l_envJ regs fregs v40 v41 v43 pl p) 1%nat) with (skipn (length pl - 1024) pl).
split; [lia|]. intros i Hi. rewrite nth_error_skipn. f_equal. lia.
Qed.
Lemma cfg_ed_small_impossible : forall regs fregs v40 v41 v43 pl p, Z.of_nat (length pl)<1024 ->
 ~ cfg_ed (ed (l_envJ regs fregs v40 v41 v43 pl p)).
Proof. intros regs fregs v40 v41 v43 pl p H [L _]. change (1024<=Z.of_nat (length pl)) in L. lia. Qed.
Lemma payload_empty_impossible : forall regs fregs v40 v41 v43 p L A mem,
 ~ PayloadInv (l_envJ regs fregs v40 v41 v43 [] p) L A mem [].
Proof. intros. intros [H [L0 _]]. change (0 = bv_unsigned (ew (l_envJ regs fregs v40 v41 v43 [] p) A_PN)) in L0. lia. Qed.
End NativeWorldImage.
