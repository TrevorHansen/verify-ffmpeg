(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* zero12v-pipe3 SCRATCH (B155 link 3; PLAYBOOK rule 9): ported from runs/aura2-walks2-root/theories/Harness/Structure/Aura2CutGraph.v by the installed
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
Lemma zero12v_walk_numeric :
  2 ^ 20 <= (2 ^ 28 + 8192) /\ page_round ((2^28+64) + IB + UNIT) <= (2 ^ 28 + 8192) /\ 0 <= 6 /\ 8000 < 101 * (2 ^ (6 + 1) - 2 - 6) /\
  Z.of_nat (64 * (S (2 + 30%nat) + 48) + 130) <= 8000 /\ room (SmallMapBudget.bnd_small (2 + 30%nat) 8000 ((2 ^ 28 + 8192)) 6) (2^28+64).
Proof. vm_compute; repeat split; congruence. Qed.

Lemma in_firstn_nth : forall {X : Type} (l : list X) (i : nat) (d x : X), In x (firstn i l) ->
  exists j, (j < i)%nat /\ (j < length l)%nat /\ nth j l d = x.
Proof.
intros X l i d x H. apply (In_nth _ _ d) in H as (j & Hj & Hx).
rewrite firstn_length in Hj. exists j. split; [lia|]. split; [lia|].
rewrite <- Hx. rewrite nth_firstn. destruct (Nat.ltb j i) eqn:E; [reflexivity | apply Nat.ltb_ge in E; lia].
Qed.

Section b. Context {fx : FPState} {rc : RunCeil}.
Local Notation API := (TAPI rc) (only parsing).
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.
Variable lin : bool. Variables thr thrc N : Z. Variable xs xs1 : list Z. Variables d Mg : nat.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z. Variable T : TSet. Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Hypothesis HMg : (Mg <= 48)%nat.
Hypothesis HLN : page_round (N + IB + UNIT) <= 2^28+8192.
Hypothesis ROOMK : room (SmallMapBudget.bnd_small (2+Mg) 8000 (2^28+8192) 6) N.
Hypothesis CFG0 : cfg_ed (ed E0).
Hypothesis LEAFK : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> ILB API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  RKsB 8000 (2^28+8192) 2 A gs -> realizes zsegs (mkCfg ms md) T.
Local Notation table := NativeWorld.ZERO12V.Codec.Rule.Z12Check.RULES_Z12X.
Local Notation grows := (NativeWorld.Exp.Canon.DecCanonLibU.GROW_CANON NativeWorld.ZERO12V.Codec.Rule.Z12Check.p_z12).
Let IL := ILB API E0 mem0 md0 L0 A0 gb0 STK.
Let RKs := RKsB 8000 (2^28+8192) 2.
Theorem zero12v_cut_graph : forall (HS : list (sstate * nat * list (nat * sv))) (start : sstate) (ki : nat) cpre w0,
  sym_at IL RKs (ed E0) start ki [] w0 ->
  driveC_ok lin leaf_chk thr thrc N xs d table Mg (map tj HS) cpre start ki [] = true -> sideCG grows Mg cpre [] ->
  (forall i P Kh G, nth_error HS i = Some (P,Kh,G) -> (KLR <= Kh)%nat /\ exists c,
    driveC_ok lin leaf_chk thr thrc N xs1 d table Mg (map tj (firstn i HS)) c P Kh G = true /\ sideCG grows Mg c G) ->
  GoodV T w0.
Proof.
intros HS start ki cpre w0 Hstart Vpre Spre VH. set (hd0 := (start,O,[] : list (nat * sv))).
set (m := length HS).
set (at_ := fun (bb : nat) (w : Wd) => if Nat.eqb bb m then w = w0 else
  let '(P, Kh, G) := nth bb HS hd0 in sym_at IL RKs (ed E0) P Kh G w).
set (ends := fun (bb bb' : nat) => (bb' < bb)%nat).
set (mu := fun (bb : nat) (w : Wd) => bb).
set (PE := piece_of_driveU AX PMRA TABS RN lin thr thrc N xs d Mg E0 mem0 md0 L0 A0 gb0 STK T leaf_chk HMg HLN ROOMK CFG0 LEAFK nat at_ nat lt mu).
set (PL := piece_of_driveU AX PMRA TABS RN lin thr thrc N xs1 d Mg E0 mem0 md0 L0 A0 gb0 STK T leaf_chk HMg HLN ROOMK CFG0 LEAFK nat at_ nat lt mu).
assert (TGT : forall (bound : nat) (l : list (sstate * nat * list (nat * sv))),
  (forall x, In x l -> exists j, (j < bound)%nat /\ (j < m)%nat /\ nth j HS hd0 = x) ->
  (bound <= m)%nat ->
  forall w, Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
      forall w', sym_at IL RKs (ed E0) J' k' g' w' -> exists b', ends bound b' /\ at_ b' w' /\ lt (mu b' w') (mu bound w)) l).
{ intros bound l Hlst Hb w. apply Forall_forall. intros [[J' k'] g'] Hin.
  destruct (Hlst _ Hin) as (j & Hj & Hjm & Hnth).
  assert (Hk : (KLR <= k')%nat).
  { assert (Hne : nth_error HS j = Some (J', k', g')) by (rewrite <- Hnth; apply nth_error_nth'; exact Hjm).
    exact (proj1 (VH j J' k' g' Hne)). }
  split; [exact Hk|]. intros w' Hw'. exists j. split; [exact Hj|]. split; [|exact Hj].
  unfold at_. destruct (Nat.eqb j m) eqn:E; [apply Nat.eqb_eq in E; lia|]. rewrite Hnth. exact Hw'. }
assert (HPc : forall bb, Piece Wd (GoodV T) nat at_ nat lt mu bb (ends bb)).
{ intros bb. destruct (Nat.eqb bb m) eqn:Ebb.
  - apply Nat.eqb_eq in Ebb.
    apply (PE bb (ends bb) (ed E0) cpre HS _ _ _ Vpre Spre).
    + intros w Hw. unfold at_ in Hw. rewrite Ebb, Nat.eqb_refl in Hw. subst w.
      exact Hstart.
    + intros w _. subst bb. apply (TGT m HS); [|lia].
      intros x Hx. apply (In_nth _ _ hd0) in Hx as (j & Hj & Hx). exists j. split; [exact Hj|]. split; [exact Hj | exact Hx].
  - destruct (Nat.lt_ge_cases bb m) as [Hlt|Hge].
    + destruct (nth bb HS hd0) as [[P Kh] G] eqn:Hn0.
      assert (Hne : nth_error HS bb = Some (P, Kh, G)) by (rewrite <- Hn0; apply nth_error_nth'; exact Hlt).
      destruct (VH bb P Kh G Hne) as (HkP & c & Vc & Sc).
      apply (PL bb (ends bb) (ed E0) c (firstn bb HS) P Kh G Vc Sc).
      * intros w Hw. unfold at_ in Hw. rewrite Ebb, Hn0 in Hw. exact Hw.
      * intros w _. apply (TGT bb (firstn bb HS)); [|lia].
        intros x Hx. destruct (in_firstn_nth HS bb hd0 x Hx) as (j & Hj & Hjm & Hnth). exists j. auto.
    + intros w Hw. exfalso. unfold at_ in Hw. rewrite Ebb in Hw.
      rewrite nth_overflow in Hw by lia. unfold hd0 in Hw.
      destruct Hw as (E & ms & md & _ & _ & _ & _ & HKk). unfold KLR in HKk. lia. }
exact (cut_sound Wd (GoodV T) nat at_ nat lt lt_wf mu ends HPc m w0 ltac:(unfold at_; rewrite Nat.eqb_refl; reflexivity)).
Qed.
End b.
End NativeWorldImage.
