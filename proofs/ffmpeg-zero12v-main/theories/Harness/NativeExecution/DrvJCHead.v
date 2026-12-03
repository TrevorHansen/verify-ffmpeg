Require NativeWorld.Exp.DrvJCSound.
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
(* Written by Trevor Hansen, 2026-11, for ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer (import block as DrvJCSound.v).
   DrvJCHead: the loop head without the unary measure bound (driveJCB_ok) and its soundness; see below. *)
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
From NativeWorld.Exp Require Import DrvJCDefs DrvJCSound.
(* Added 2026-11-19 (reports/2026-11-19_checker_binary_design, change A; a complete 13,503-node loop-body
   verdict under this head was checked before adoption, see that report's VALIDATION.md).  The loop head without the unary bound.
   driveJCB_ok is DrvJCDefs.driveJC_ok except at a ROOT CCLoop node, where the conjunct meas_bndU (ss_facts ss0) m mb
   is dropped (the body is checked by the unchanged driveJC_ok).  driveJCB_sound has driveJC_sound's statement: the
   loop case of driveJC_sound is an induction on a bound r of rank E m, and r := rank E m starts it, so the bound
   proves nothing the theorem states.  driveJC_imp_B: every certificate the old checker accepts, the new one accepts,
   so existing verdicts carry over without re-checking.  New loop-piece verdicts state CCLoop m 0 body. *)
Section d. Context {fx : FPState}.
Variable runf : nat -> (sstate -> bool) -> sstate -> sstate * run_status.
Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Variable thr thrc : Z.
Variable N : Z.
Variable xs : list Z.
Variable d : nat.
Variable rules : list (list srule2).
Variable Mg : nat.
Local Notation DJ := (driveJC_ok runf leaf_chk thr thrc N xs d rules Mg).
(* the head of a loop piece: driveJC_ok's CCLoop case without meas_bndU *)
Definition loopJC_ok (ts : list targetU) (m : meas) (body : certC) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : bool :=
  let ss := coalesce_ss ss0 in
  let '(s1, st) := runf 1 (fun _ => false) ss in
  Nat.ltb 0 d && fz_lt (meas_atoms m) k &&
  wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) && anch_eqb (ss_facts ss) (ss_facts s1) &&
  match st with
  | RS_running => DJ (TLU ss0 k gs m :: ts) body s1 k gs
  | _ => false
  end.
Definition driveJCB_ok (ts : list targetU) (c : certC) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : bool :=
match c with
| CCLoop m _ body => loopJC_ok ts m body ss0 k gs
| _ => DJ ts c ss0 k gs
end.
Lemma driveJC_imp_B : forall ts c ss0 k gs, DJ ts c ss0 k gs = true -> driveJCB_ok ts c ss0 k gs = true.
Proof.
intros ts c ss0 k gs H. destruct c; try exact H.
cbn [driveJC_ok] in H. cbn [driveJCB_ok]. unfold loopJC_ok.
destruct (runf 1 (fun _ => false) (coalesce_ss ss0)) as [s1 st].
apply andb_prop in H as [H Hb]. apply andb_prop in H as [H Han]. apply andb_prop in H as [H Hwr].
apply andb_prop in H as [H Hml]. apply andb_prop in H as [Hd0 _].
rewrite Hd0, Hml, Hwr, Han. exact Hb.
Qed.
End d.

Section m. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.
Variable lin : bool.
Variable thr thrc N : Z.
Variable xs : list Z.
Variable d : nat.
Variables (hmax Lm sb : Z) (Ub Mg : nat).
Hypothesis HLm : 2 ^ 20 <= Lm.
Hypothesis HLN : page_round (N + IB + UNIT) <= Lm.
Hypothesis Hsb : 0 <= sb.
Hypothesis Hsbh : hmax < 101 * (2 ^ (sb + 1) - 2 - sb).
Hypothesis Hhmax : Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax.
Hypothesis ROOMK : room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N.
Local Notation RKs A gs := (RK hmax Lm Ub A (length gs)).
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.
Variable T : TSet.
Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Local Notation IL := (InvL API E0 mem0 md0 L0 A0 gb0 STK).
Local Notation node_runK := (node_runL API AX lin E0 mem0 md0 L0 A0 gb0 STK T).
Hypothesis CFG0 : cfg_ed (ed E0).
Local Notation InvLcoalK := (InvL_coal API E0 mem0 md0 L0 A0 gb0 STK).
Hypothesis LEAFK : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> IL E ss ms md L A (gbx E gs) k ->
  RKs A gs -> realizes zsegs (mkCfg ms md) T.
Variable rules : list (list srule2).
Hypothesis RULES : Forall (mruleL_ok API) rules.
Local Notation tcompK := (NativeWorld.Exp.DrvJ2Sound.tcompK API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T).
Local Notation tsemK := (NativeWorld.Exp.DrvJ2Sound.tsemK API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T).
Local Notation tsemK_agree := (NativeWorld.Exp.DrvJ2Sound.tsemK_agree API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T).
Local Notation SOUND := (driveJC_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhmax ROOMK
    E0 mem0 md0 L0 A0 gb0 STK T leaf_chk CFG0 LEAFK rules RULES).

Theorem driveJCB_sound : forall c ts Ef ss0 k gs E ms md L A,
driveJCB_ok (run_stopsU lin) leaf_chk thr thrc N xs d rules Mg ts c ss0 k gs = true -> certLRC_ok c = true ->
IL E ss0 ms md L A (gbx E gs) k ->
fagree (tfzU ts) Ef E -> fz_lt (tfzU ts) k = true ->
(certBC_live (length gs) c <= Mg)%nat -> RKs A gs -> tsemK ts Ef ->
realizes zsegs (mkCfg ms md) T.
Proof.
intros c ts Ef ss0 k gs E ms md L A Hd Hcl HI0 Hfa Hfl Hm HR HT.
destruct c as [| | | | | | | | | | | m mb body | | |];
  try exact (SOUND _ ts Ef ss0 k gs E ms md L A Hd Hcl HI0 Hfa Hfl Hm HR HT).
pose proof (fun ts Ef ss0 k gs E ms md L A => SOUND body ts Ef ss0 k gs E ms md L A) as IHb.
cbn [driveJCB_ok certBC_live certLRC_ok] in Hd, Hm, Hcl. unfold loopJC_ok in Hd.
revert Hd. destruct (run_stopsU lin 1 (fun _ => false) (coalesce_ss ss0)) as [s1 st] eqn:Hrun. intros Hd.
apply andb_prop in Hd as [Hd Hb]. apply andb_prop in Hd as [Hd Han]. apply andb_prop in Hd as [Hd Hwr0].
apply andb_prop in Hd as [Hd0 Hml]. apply Nat.ltb_lt in Hd0.
destruct st as [| |why]; [| discriminate Hb | discriminate Hb].
assert (Hfl' : fz_lt (tfzU (TLU ss0 k gs m :: ts)) k = true) by exact (fz_lt_app _ _ k Hml Hfl).
assert (HkA : (KLR <= k)%nat) by (destruct HI0 as (_ & _ & _ & Hk' & _); exact Hk').
assert (CL : forall r E1 ms1 md1 L1 A1, IL E1 ss0 ms1 md1 L1 A1 (gbx E1 gs) k -> fagree (tfzU ts) Ef E1 ->
  (rank E1 m <= r)%nat -> RKs A1 gs -> realizes zsegs (mkCfg ms1 md1) T).
{ induction r as [|r IHr]; intros E1 ms1 md1 L1 A1 HI1 Hfa1 Hr1 HR1;
  pose proof (InvLcoalK E1 ss0 ms1 md1 L1 A1 _ k HI1) as HI1c;
  pose proof (wr_checkb_mono _ _ (gbL_le E1 _ gs (Inv2_factsU API _ _ _ _ _ _ _ _ (proj1 (proj1 HI1c)))) _ _ _ Hwr0) as Hwr;
  apply (node_runK 1 (fun _ => false) E1 _ ms1 md1 L1 A1 _ k s1 RS_running HI1c Hwr Han Hrun ltac:(discriminate));
  intros ms2 HI2.
  - apply (IHb (TLU ss0 k gs m :: ts) E1 s1 k gs E1 ms2 md1 L1 A1 Hb Hcl HI2 (fagree_refl _ _) Hfl' Hm HR1).
    split; [| exact (tsemK_agree ts Ef E1 HT Hfa1)].
    cbn [tcompK]. split; [exact HkA|]. intros E' ms' md' L' A' _ _ Hrk _. lia.
  - apply (IHb (TLU ss0 k gs m :: ts) E1 s1 k gs E1 ms2 md1 L1 A1 Hb Hcl HI2 (fagree_refl _ _) Hfl' Hm HR1).
    split; [| exact (tsemK_agree ts Ef E1 HT Hfa1)].
    cbn [tcompK]. split; [exact HkA|]. intros E' ms' md' L' A' HI' Hfa' Hrk HR'.
    exact (IHr E' ms' md' L' A' HI' (fagree_trans _ _ E1 _ Hfa1 Hfa') ltac:(lia) HR'). }
exact (CL (rank E m) E ms md L A HI0 Hfa (le_n _) HR).
Qed.
End m.
Print Assumptions driveJCB_sound.
Print Assumptions driveJC_imp_B.

End NativeWorldImage.
