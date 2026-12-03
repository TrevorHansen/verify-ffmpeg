(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* The multi-allocation site lemma: a call that adds a list of blocks (2026-11-17). *)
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
Require NativeWorld.ZERO12V.Codec.Lang.CallKit.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvJCDefs DrvJCSound.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
Require Exp.FnBaseH.
Require stdpp.list.
Require NativeWorld.Lib.Reusable.YN0i.
From NativeWorld.Exp Require Import DrvLRSoundW DrvJCGDefs DrvJCGSound.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Link Require Import SiteZero SiteHeap.
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation gblkL_ok := (@NativeWorld.Exp.DrvLRRel.gblkL_ok native_image_ctx) (only parsing).
Local Notation newblk_okL := (@NativeWorld.Exp.DrvLRRel.newblk_okL native_image_ctx) (only parsing).
Local Notation keptL := NativeWorld.Exp.DrvLRRel.keptL (only parsing).
Local Notation pay_not_wr := (@NativeWorld.Exp.DrvPPay.pay_not_wr native_image_ctx) (only parsing).
Local Notation pblk_disj := (@NativeWorld.Exp.DrvPPay.pblk_disj native_image_ctx) (only parsing).

(* ================= the multi-allocation site =================
   A call that leaves every block live at the call in place and ADDS a list of blocks (the success outcome of
   decode_frame adds ten).  The rule's return pattern is SiteZero.zstate (pattern memory with the callee's stack
   cut out, atoms below k + KSTEP) refined by the adapter with terms over NEW atoms k + KSTEP .. (block addresses,
   sizes, fresh field values): new chunks, new block regions, new facts.  The ghost list grows by a_new. *)
Record asite := AS {
  a_z : zsite;                                             (* the call part: check, pattern memory, result *)
  a_new : sstate -> nat -> list (nat * sv);                (* new ghost entries (atom, size term) *)
  a_fin : sstate -> nat -> smem -> smem;                   (* the post-call memory refined over the new atoms *)
  a_facts : sstate -> nat -> facts;                        (* the facts with the new atoms' *)
  a_step : nat;                                            (* number of new atoms *)
  a_req : sstate -> option Z }.                            (* the allocation request bound RK is asked for *)
Definition arstate (stk : Z) (N : asite) (ss : sstate) (ra sp : Z) (k : nat) : sstate :=
  let s0 := zstate stk (a_z N) ss ra sp k in
  mkSST (ss_pc s0) (ss_regs s0) (ss_fregs s0) (a_fin N ss k (ss_mem s0)) None (a_facts N ss k).
Definition acheck (stk PC : Z) (N : asite) (ss : sstate) (gs : list (nat * sv)) (ra sp : Z) (k : nat) : bool :=
  zcheck stk PC (a_z N) ss gs ra sp k && regs_atoms_lt (k + KSTEP) (ss_regs (zstate stk (a_z N) ss ra sp k)) &&
  regs_atoms_lt (k + KSTEP) (ss_fregs ss) && gs_atoms_lt (k + KSTEP) gs.
Definition arule (stk PC : Z) (N : asite) : srule2 :=
  MkRule2 PC (fun ss gs ra k => acheck stk PC N ss gs ra (zsp ss) k)
             (fun ss ra k => arstate stk N ss ra (zsp ss) k)
             (fun ss k gs => a_new N ss k ++ gs) (fun k => (k + KSTEP + a_step N)%nat) (a_req N).

Lemma gbx_app_s : forall E (l1 l2 : list (nat * sv)), gbx E (l1 ++ l2) = gbx E l1 ++ gbx E l2.
Proof. intros. unfold gbx. apply map_app. Qed.
Lemma nodup_app_s : forall {X : Type} (l1 l2 : list X), NoDup l1 -> NoDup l2 ->
  (forall x, In x l1 -> In x l2 -> False) -> NoDup (l1 ++ l2).
Proof.
intros X l1 l2 H1. induction H1 as [|x l Hx Hl IH]; intros H2 Hd; cbn [app]; [exact H2|].
constructor.
- intros H. apply list_elem_of_In in H. apply in_app_iff in H as [H|H];
    [apply Hx; apply list_elem_of_In; exact H | exact (Hd x (or_introl eq_refl) H)].
- apply (IH H2). intros y Hy1 Hy2. exact (Hd y (or_intror Hy1) Hy2).
Qed.

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.

Section rel.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

(* the relation to the harness entry when ghost entries are added (same memory, same allocator state) *)
Lemma rel_addL : forall E E2 rs rs2 m md L A gb nb k k2,
  RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E rs m md L A gb k -> MR L A m md -> HeapInv E L A gb k ->
  env_agree k E E2 -> (k <= k2)%nat ->
  (forall a s, In (a, s) nb -> exists p, In (p, s) (user_blocks A) /\ ptr_addr L p = bv_unsigned (ew E2 a) /\
                                         ~ keptL E0 L0 A0 gb0 p) ->
  (forall a, in_wrange E2 rs2 a -> in_wrange E rs a \/ gblkL E gb a \/ gblkL E2 nb a) ->
  RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E2 rs2 m md L A (nb ++ gb) k2.
Proof.
intros E E2 rs rs2 m md L A gb nb k k2 HR HMR (HH1 & _ & _) HA Hkk Hnb Hw.
pose proof HR as (HM0 & HST & Hsp0 & Hk & HE & HMD & HEB & HGB & HP & HB & HS & HWR).
pose proof (fun a => gblkL_ok API AX E0 mem0 md0 L0 A0 gb0 STK 1 E rs m md L A gb k a HR HMR) as GOK.
split; [exact HM0|]. split; [exact HST|]. split; [exact Hsp0|]. split; [lia|].
split.
{ destruct HE as [HE1 HE2]. destruct HA as [HA1 HA2]. split; [| congruence].
  intros n Hn. rewrite (HA1 n ltac:(lia)). exact (HE1 n Hn). }
split; [exact HMD|]. split; [exact HEB|].
split.
{ intros a s Hin. apply in_app_iff in Hin as [Hin|Hin]; [exact (Hnb a s Hin)|].
  destruct (HGB a s Hin) as (p & Hp & Hpa & Hpk). exists p. split; [exact Hp|]. split; [|exact Hpk].
  rewrite (proj1 HA a (proj1 (HH1 a s Hin))). exact Hpa. }
split; [exact HP|]. split; [exact HB|]. split; [exact HS|].
intros a Ha. destruct (Hw a Ha) as [X|[X|X]]; [exact (HWR a X) | |].
- destruct (GOK a X) as (G1 & G2 & _). exact (conj G1 G2).
- destruct X as (a0 & s & Hin & Hx). destruct (Hnb a0 s Hin) as (p & Hp & Hpa & Hpk).
  apply (newblk_okL API AX E0 L0 A0 gb0 STK L A m md p s a HMR Hp Hpk).
  + intros q0 sz0 Hq0 Hok. exact (HEB q0 sz0 Hq0 Hok).
  + rewrite Hpa. exact Hx.
Qed.

(* the extension step: from the invariant at the post-call pattern (atoms below k1) to the invariant at the refined
   pattern over an extended environment *)
Lemma aext : forall E1 E2 S1 fin G2 ms' md' L' A' gb1 nbx k1 k2 (extra : nat),
  Inv2 API E1 S1 ms' md' L' A' gb1 k1 ->
  RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E1 (ss_mem S1) (ms_mem ms') md' L' A' gb1 k1 ->
  savok E0 E1 -> (KLR <= k1)%nat ->
  (length (user_blocks A') <= length (user_blocks A0) + length gb1 + extra)%nat -> length nbx = extra ->
  env_agree k1 E1 E2 -> (k1 <= k2)%nat ->
  regs_atoms_lt k1 (ss_regs S1) = true -> regs_atoms_lt k1 (ss_fregs S1) = true -> ss_resv S1 = None ->
  mem_ok zsegs E2 (ms_mem ms') fin -> facts_ok E2 G2 -> stack_anchored E2 G2 ->
  (forall a s, In (a, s) nbx -> (k1 <= a < k2)%nat /\ 0 < s /\
     exists p, In (p, s) (user_blocks A') /\ ptr_addr L' p = bv_unsigned (ew E2 a) /\ ~ keptL E0 L0 A0 gb0 p) ->
  NoDup (map fst nbx) ->
  (forall a1 s1 a2 s2, In (a1, s1) nbx -> In (a2, s2) nbx -> a1 <> a2 -> bv_unsigned (ew E2 a1) <> bv_unsigned (ew E2 a2)) ->
  (forall a s a' s', In (a, s) nbx -> In (a', s') gb1 -> bv_unsigned (ew E2 a) <> bv_unsigned (ew E1 a')) ->
  (forall x, in_wrange E2 fin x -> in_wrange E1 (ss_mem S1) x \/ gblkL E1 gb1 x \/ gblkL E2 nbx x) ->
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E2 (mkSST (ss_pc S1) (ss_regs S1) (ss_fregs S1) fin None G2) ms' md' L' A' (nbx ++ gb1) k2.
Proof.
intros E1 E2 S1 fin G2 ms' md' L' A' gb1 nbx k1 k2 extra ((HS & HSA & HMR & HW & HB & HH) & Hid) HRel HSV HKL HCN Hlen
  HA Hkk Hrl Hfl Hrv HM2 HG2 HSA2 Hnew Hnd Hdn Hdo Hwr.
pose proof HH as (HH1 & HND & HDA).
pose proof HS as (Hfr & Hpc & Hsvc & Hrs & Hfrm & Hrom & Hregs & _ & _).
split; [split; [|exact Hid]|].
- split.
  { unfold st_okF. cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts].
    split; [exact (fregs_ok_agree k1 E1 E2 _ _ HA Hfl Hfr)|]. split; [exact Hpc|]. split; [exact Hsvc|].
    split; [rewrite Hrv in Hrs; exact Hrs|]. split; [exact Hfrm|]. split; [exact Hrom|].
    split; [exact (regs_ok_agree k1 E1 E2 _ _ HA Hrl Hregs)|]. split; [exact HM2 | exact HG2]. }
  split; [exact HSA2|]. split; [exact HMR|]. split; [exact HW|]. split; [exact HB|].
  split; [|split].
  + intros a s Hin. apply in_app_iff in Hin as [Hin|Hin].
    * destruct (Hnew a s Hin) as (Ha & Hs & p & Hp & Hpa & _). split; [lia|]. split; [exact Hs|]. exists p. auto.
    * destruct (HH1 a s Hin) as (Ha & Hs & p & Hp & Hpa). split; [lia|]. split; [exact Hs|]. exists p. split; [exact Hp|].
      rewrite (proj1 HA a Ha). exact Hpa.
  + rewrite map_app. apply (nodup_app_s _ _ Hnd HND).
    intros x Hx1 Hx2.
    apply in_map_iff in Hx1 as ([a1 s1] & E1' & Hi1). apply in_map_iff in Hx2 as ([a2 s2] & E2' & Hi2).
    cbn [fst] in E1', E2'. subst. destruct (Hnew _ _ Hi1) as (Ha & _). destruct (HH1 _ _ Hi2) as (Hb & _). lia.
  + intros a1 s1 a2 s2 Hi1 Hi2 Hne. apply in_app_iff in Hi1 as [Hi1|Hi1]; apply in_app_iff in Hi2 as [Hi2|Hi2].
    * exact (Hdn a1 s1 a2 s2 Hi1 Hi2 Hne).
    * rewrite (proj1 HA a2 (proj1 (HH1 a2 s2 Hi2))). exact (Hdo a1 s1 a2 s2 Hi1 Hi2).
    * rewrite (proj1 HA a1 (proj1 (HH1 a1 s1 Hi1))). intros X. exact (Hdo a2 s2 a1 s1 Hi2 Hi1 (eq_sym X)).
    * destruct (HH1 a1 s1 Hi1) as (Ha1 & _). destruct (HH1 a2 s2 Hi2) as (Ha2 & _).
      rewrite (proj1 HA a1 Ha1), (proj1 HA a2 Ha2). exact (HDA a1 s1 a2 s2 Hi1 Hi2 Hne).
- split.
  { cbn [ss_mem ms_mem]. apply (rel_addL E1 E2 (ss_mem S1) fin (ms_mem ms') md' L' A' gb1 nbx k1 k2 HRel HMR HH HA Hkk).
    - intros a s Hin. destruct (Hnew a s Hin) as (_ & _ & p & Hp & Hpa & Hpk). exists p. auto.
    - exact Hwr. }
  split; [exact (savok_agreeW E0 E1 E2 k1 HSV HA HKL)|]. split; [lia|].
  rewrite length_app. lia.
Qed.
End rel.

Section comb.
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Variable G : glink Args.

(* per-outcome realisation with the growth bound *)
Definition out_realG (g : nat) (R : srule2) (case : hstate -> Args -> hstate -> Z -> Prop) : Prop :=
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s',
  InvL API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k -> (A_PN < k)%nat ->
  r2_check R ss gs ra k = true -> req_ok (r2_req R ss) N ->
  rctx hmax Lm sb Ub Mg N -> RK hmax Lm Ub A (length gs) -> (length gs + g <= Mg)%nat ->
  G E ss ms md L A gs k a ->
  fc_pre (to_fc API S) (cstate ms md L A) a ->
  ret_std API (cstate ms md L A) s' ->
  (forall x, scratch_k B (sc_stk S) (ms_regs ms) x -> writable_at zsegs (s_mem s') x) ->
  forall h', off_scratch (cstate ms md L A) (sc_stk S) h' s' ->
  case (HS L A (ms_mem ms) md) a h' (bv_unsigned (getr (s_regs s') 10%bv)) ->
  exists E', env_agree k E E' /\
    InvL API E0 mem0 md0 L0 A0 gb0 STK E' (r2_state R ss ra k)
      (@mkst (s_fx s') (s_regs s') (Z_to_bv 64 ra) (s_mem s') (seg_rom zsegs)) (s_md s') (s_L s') (s_A s')
      (gbx E' (r2_gs R ss k gs)) (r2_k R k) /\
    RK hmax Lm Ub (s_A s') (length (r2_gs R ss k gs)).
Lemma out_real_G : forall g R case, out_real API Args S G R case -> out_realG g R case.
Proof.
intros g R case H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk Hc Hq Hr HR Hl.
exact (H E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk Hc Hq Hr HR ltac:(lia)).
Qed.

Theorem mrule_of_outcomesG : forall (g : nat) (cases : list (srule2 * (hstate -> Args -> hstate -> Z -> Prop))),
  s_holds API S PC ->
  Forall (fun c => forall k, (k <= r2_k (fst c) k)%nat) cases ->
  pre_ok API Args S PC G (fun ss gs ra k => forallb (fun c => r2_check (fst c) ss gs ra k) cases) ->
  (forall h a h' r, sc_pre S h a -> sc_ret S h a h' r -> Exists (fun c => snd c h a h' r) cases) ->
  Forall (fun c => out_realG g (fst c) (snd c)) cases ->
  mruleL_okG API g (map fst cases).
Proof.
intros g cases SH Hmono Hpre Hcov Hout. split.
{ rewrite Forall_map. exact Hmono. }
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hk Hchk Hrc HR Hlen HK.
rewrite Forall_map in Hchk, HK. rewrite Forall_forall in Hchk, HK, Hout.
assert (Hall : forallb (fun c => r2_check (fst c) ss gs ra k) cases = true).
{ apply forallb_forall. intros c Hc. exact (proj1 (Hchk c Hc)). }
destruct (Hpre E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra HI Hk Hall) as (Hcfg & Hra & a & HG & Hfpre & Hnox).
rewrite Hcfg.
apply (fc_holds_use (to_fc API S) PC (cstate ms md L A) a T SH Hfpre).
2:{ intros s' xpc Hx. exfalso. cbn [to_fc fc_exit] in Hx. destruct Hx as (_ & h' & _ & Hx).
    exact (Hnox h' xpc Hx). }
intros s' Hret. cbn [to_fc fc_ret] in Hret. destruct Hret as (Hstd & Hscrw & h' & Hoffs & Hsret).
pose proof Hfpre as (_ & _ & Hsp). cbn [to_fc fc_pre] in Hsp.
pose proof (Hcov _ a h' _ Hsp Hsret) as Hex. apply Exists_exists in Hex as (c & Hc & Hcase).
destruct (Hout c Hc E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg N a s' HI Hk
  (proj1 (Hchk c Hc)) (proj2 (Hchk c Hc)) Hrc HR Hlen HG Hfpre Hstd Hscrw h' Hoffs Hcase) as (E' & HA & HI' & HR').
unfold f_at. cbn [cstate s_regs]. rewrite Hra.
exact (HK c Hc E' _ _ _ _ HA HI' HR').
Qed.

(* ---------- the adapter of an allocating outcome ---------- *)
Definition as_ok (N : asite) (case : hstate -> Args -> hstate -> Z -> Prop) : Prop :=
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  ss_pc ss = PC ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  zs_chk (a_z N) ss gs k = true ->
  G E ss ms md L A gs k a -> fc_pre (to_fc API S) (cstate ms md L A) a ->
  wdom (zs_mem (a_z N) ss) (ss_mem ss) /\
  forall h' r, case (HS L A (ms_mem ms) md) a h' r ->
    match zs_res (a_z N) ss with Some v => Z_to_bv 64 r = sv_denot E v | None => True end /\
    st_init_done (h_A h') = true /\
    (forall p sz, In (p, sz) (user_blocks A) -> In (p, sz) (user_blocks (h_A h'))) /\
    (length (user_blocks (h_A h')) <= length (user_blocks A) + length (a_new N ss k))%nat /\
    (* THE RESOURCE CLAUSE (from the contract's allocation chain: RoomChain.RK_mchain) *)
    (forall hmax Lm sb Ub Mg Nr g, rctx hmax Lm sb Ub Mg Nr -> req_ok (a_req N ss) Nr -> RK hmax Lm Ub A g ->
       (g + length (a_new N ss k) <= Mg)%nat -> RK hmax Lm Ub (h_A h') (g + length (a_new N ss k))) /\
    exists mem1 : word -> option byte,
      mem_ok zsegs E mem1 (zs_mem (a_z N) ss) /\
      (forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E (ss_mem ss) x -> vis_eq (ms_mem ms) mem1 x) /\
      (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs (ms_mem ms) x -> writable_at zsegs mem1 x) /\
      MR L A mem1 md /\
      NativeWorld.ZERO12V.Codec.Lang.CallKit.hframe_nl (fun _ => False) (fun _ => False) (HS L A mem1 md) h' /\
      (* THE EXTENSION: over any environment E1 that fits the post-call pattern P1 in the returned memory, the new
         atoms' values can be chosen so that the refined pattern, the new facts and the new blocks hold *)
      forall (E1 : env) (mem' : word -> option byte),
        let P1 := map snd (z_l1 (sc_stk S) (a_z N) ss sp) in
        env_agree k E E1 -> mem_ok zsegs E1 mem' P1 -> facts_ok E1 (ss_facts ss) -> stack_anchored E1 (ss_facts ss) ->
        MR (h_L h') (h_A h') mem' (h_md h') ->
        (forall x, 0 <= x < 2 ^ 64 -> ~ scratch_k B (sc_stk S) (ms_regs ms) x ->
           mbyte zsegs (h_mem h') x = mbyte zsegs mem' x) ->
        exists E2, env_agree (k + KSTEP) E1 E2 /\
          mem_ok zsegs E2 mem' (a_fin N ss k P1) /\ facts_ok E2 (a_facts N ss k) /\ stack_anchored E2 (a_facts N ss k) /\
          (forall a0 s0, In (a0, s0) (gbx E2 (a_new N ss k)) -> (k + KSTEP <= a0 < k + KSTEP + a_step N)%nat /\ 0 < s0 /\
             exists p, In (p, s0) (user_blocks (h_A h')) /\ ptr_addr (h_L h') p = bv_unsigned (ew E2 a0) /\
                       ~ In p (map fst (user_blocks A))) /\
          NoDup (map fst (gbx E2 (a_new N ss k))) /\
          (forall a1 s1 a2 s2, In (a1, s1) (gbx E2 (a_new N ss k)) -> In (a2, s2) (gbx E2 (a_new N ss k)) -> a1 <> a2 ->
             bv_unsigned (ew E2 a1) <> bv_unsigned (ew E2 a2)) /\
          (forall x, in_wrange E2 (a_fin N ss k P1) x -> in_wrange E1 P1 x \/ gblkL E2 (gbx E2 (a_new N ss k)) x).

Theorem asite_out_realG : forall (N : asite) (g : nat) case,
  0 <= sc_stk S -> (forall ss k, (length (a_new N ss k) <= g)%nat) -> as_ok N case ->
  out_realG g (arule (sc_stk S) PC N) case.
Proof.
intros N g case STK0 Hg NOK E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra hmax Lm sb Ub Mg Nr a
  [fx' L' A' regs' mem' md'] HI Hk Hck Hreq Hrc HR Hlen HG Hfpre Hstd Hscrw h' Hoffs Hcase.
cbn [arule r2_check r2_state r2_gs r2_k r2_req] in *. cbn [s_fx s_L s_A s_regs s_mem s_md] in *.
set (stk := sc_stk S) in *. set (sp := zsp ss) in *.
unfold acheck in Hck. repeat rewrite andb_true_iff in Hck. destruct Hck as (((Hck & Hrl1) & Hfl1) & Hga1).
pose proof HI as ((HI2 & HP) & HRL & HSV & HKL & HCN).
assert (HIW : InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k) by exact (conj HI2 (conj HRL (conj HSV (conj HKL HCN)))).
pose proof HI2 as ((HS0 & HSA & HMR & HW & HB & HH) & Hid).
pose proof HH as (HH1 & HND & HDA).
pose proof Hck as Hc. unfold zcheck in Hc. repeat rewrite andb_true_iff in Hc.
destruct Hc as (((((((((((((Hpc & Hrv) & _) & Hcpk) & _) & _) & Hga) & _) & _) & _) & _) & _) & Hwrc) & Hns).
apply Z.eqb_eq in Hpc.
pose proof (st_okF_to_legacy zsegs E ss ms HS0) as HSl.
destruct (@call_pre_intro_k (fp_of ms) rc B MR stk STK0 E ss ms L A md sp HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
assert (Hsp2 : sr_get (ss_regs ss) 2 = SOff 0 sp).
{ pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as ((((((Hc & _) & _) & _) & _) & _) & _). exact (sv_eqb_eq _ _ Hc). }
destruct (NOK E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k sp a HIW Hpc Hsp2 Hsp Hns HG Hfpre) as (Hdom & Hretv).
destruct Hstd as (Hfp & Hpres & HMR'). cbn [cstate s_fx s_L s_A s_regs s_mem s_md] in Hfp, Hpres, HMR'.
destruct h' as [hL hA hm hmd].
destruct Hoffs as (HhL & HhA & Hhmd & Hoff). cbn [cstate s_fx s_L s_A s_regs s_mem s_md h_L h_A h_md h_mem] in HhL, HhA, Hhmd, Hoff.
subst hL hA hmd.
destruct (Hretv _ _ Hcase) as (Hres & Hid' & Hkp & Hcnt & HRK & mem1 & HM1 & Hv1 & Hw1 & HMR1 & Hhf & HEXT).
cbn [h_A h_L h_md h_mem] in Hid', Hkp, Hcnt, HRK, HEXT.
destruct Hhf as (HW' & HB' & Hstab & Hvm & Hfrm & Hbkh). cbn [h_L h_A h_md h_mem] in HW', HB', Hstab, Hvm, Hfrm, Hbkh.
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
assert (NS1 : forall x, x < alloc_ceiling -> ~ in_img B x -> ~ scratch_k B stk (ms_regs ms) x).
{ intros x Hx Hni Hs0. unfold scratch_k in Hs0. unfold spZ in Hs0.
  destruct Hs0 as [Hs0|Hs0]; [lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs0)))]. }
assert (Hkeep : forall p sz, In (p, sz) (user_blocks A) -> In (p, sz) (user_blocks A') /\ ptr_addr L' p = ptr_addr L p).
{ intros p sz Hp. split; [exact (Hkp p sz Hp) | exact (Hstab p sz Hp (Hkp p sz Hp))]. }
assert (Hbk : forall p sz i, In (p, sz) (user_blocks A) -> 0 <= i < sz ->
  mbyte zsegs mem' (ptr_addr L p + i) = mbyte zsegs mem1 (ptr_addr L p + i)).
{ intros p sz i Hp Hi. rewrite <- (Hbkh p sz i Hp (Hkp p sz Hp) Hi (fun F => F)).
  destruct (mr_blocks B MR LAWS L A mem1 md p sz i HMR1 Hp Hi) as (_ & Hlo & Hhi & _).
  pose proof (ax_blocks_img AX L A mem1 md p sz i HMR1 Hp Hi) as Hni.
  symmetry. exact (proj1 (Hoff (ptr_addr L p + i) ltac:(lia) (NS1 (ptr_addr L p + i) ltac:(lia) Hni))). }
set (new := a_new N ss k) in *.
destruct (hret_core API AX E0 mem0 md0 L0 A0 gb0 STK (length new) stk PC (a_z N) 0 E ss ms md L A gs k ra sp mem1 fx' regs' mem' L' A' md' STK0
  HIW Hck HM1 Hdom Hv1 Hw1 HMR1 Hfp Hpres HMR' HW' HB' Hid' Hvm Hkeep Hcnt Hbk)
  as (E1 & HA1 & HI1 & HR1 & HSV1 & HKL1 & HCN1 & Hgx1 & HMP1 & HGF1).
- intros x Hx No1 No2 Nsc. destruct (Hfrm x Hx No1 No2 (fun F => F) (fun F => F)) as [P1 P2].
  assert (Hr : 0 <= x < 2 ^ 64).
  { destruct Hx as [Hx|Hx]; [lia|]. pose proof (NativeWorld.Lib.Reusable.YN0i.src0_img_range x Hx) as Hir. lia. }
  destruct (Hoff x Hr Nsc) as [Q1 Q2]. unfold vis_eq. split; [exact (eq_trans (eq_sym Q1) P1) | rewrite P2; exact Q2].
- exact Hscrw.
- destruct (zs_res (a_z N) ss) as [v|]; [|exact I]. rewrite <- Hres. rewrite Z_to_bv_bv_unsigned. reflexivity.
- rewrite Nat.add_0_r in HI1, HR1, HKL1.
  pose proof HI1 as ((HS1 & HSA1 & _) & _).
  destruct (HEXT E1 mem' HA1 HMP1 HGF1 HSA1 HMR') as (E2 & HA2 & HM2 & HG2 & HSA2 & Hnew & Hnd & Hdn & Hwr).
  { intros x Hx Hn. exact (proj1 (Hoff x Hx Hn)). }
  assert (HA2k : env_agree k E1 E2) by (split; [intros n Hn; apply (proj1 HA2); lia | exact (proj2 HA2)]).
  assert (HA : env_agree k E E2) by (split; [intros n Hn; rewrite (proj1 HA2k n Hn); exact (proj1 HA1 n Hn) | rewrite (proj2 HA2k); exact (proj2 HA1)]).
  assert (Hgx2 : gbx E2 gs = gbx E gs).
  { rewrite (gbx_agree (k + KSTEP) E1 E2 gs HA2 Hga1). exact Hgx1. }
  pose proof HRL as (_ & _ & _ & _ & _ & _ & HEBc & _).
  assert (Hnk : forall p, ~ In p (map fst (user_blocks A)) -> ~ NativeWorld.Exp.DrvLRRel.keptL E0 L0 A0 gb0 p).
  { intros p Hp ((sz & Hq) & Hok). apply Hp. apply in_map_iff. exists (p, sz). split; [reflexivity | exact (proj1 (HEBc p sz Hq Hok))]. }
  (* a new block's address differs from the address of any block live at the call *)
  assert (Hsep : forall a0 s0 q sq, In (a0, s0) (gbx E2 new) -> In (q, sq) (user_blocks A) -> 0 < sq ->
     bv_unsigned (ew E2 a0) <> ptr_addr L q).
  { intros a0 s0 q sq Hin Hq Hsq Heq. destruct (Hnew a0 s0 Hin) as (_ & Hs0 & p & Hp & Hpa & Hpn).
    destruct (Hkeep q sq Hq) as (Hq' & Hqa').
    assert (Hne : p <> q) by (intros ->; apply Hpn; apply in_map_iff; exists (q, sq); split; [reflexivity | exact Hq]).
    apply (pblk_disj API L' A' mem' md' p s0 q sq (ptr_addr L' p) HMR' Hp Hq' Hne); [lia|]. rewrite Hpa, Heq, Hqa'. lia. }
  exists E2. split; [exact HA|].
  cbn [arstate]. unfold new. rewrite gbx_app_s, Hgx2. fold new.
  assert (HIW2 : InvLW API E0 mem0 md0 L0 A0 gb0 STK E2
     (mkSST (ss_pc (zstate stk (a_z N) ss ra sp k)) (ss_regs (zstate stk (a_z N) ss ra sp k)) (ss_fregs (zstate stk (a_z N) ss ra sp k))
        (a_fin N ss k (ss_mem (zstate stk (a_z N) ss ra sp k))) None (a_facts N ss k))
     (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) md' L' A' (gbx E2 new ++ gbx E gs) (k + KSTEP + a_step N)).
  { rewrite <- Hgx1.
    apply (aext E0 mem0 md0 L0 A0 gb0 STK E1 E2 (zstate stk (a_z N) ss ra sp k) _ (a_facts N ss k) _ md' L' A' (gbx E1 gs) (gbx E2 new)
      (k + KSTEP) (k + KSTEP + a_step N) (length new) HI1 HR1 HSV1 HKL1 HCN1 (length_gbx E2 new) HA2 ltac:(lia) Hrl1 Hfl1 eq_refl HM2 HG2 HSA2).
    - intros a0 s0 Hin. destruct (Hnew a0 s0 Hin) as (Ha0 & Hs0 & p & Hp & Hpa & Hpn).
      split; [exact Ha0|]. split; [exact Hs0|]. exists p. split; [exact Hp|]. split; [exact Hpa | exact (Hnk p Hpn)].
    - exact Hnd.
    - exact Hdn.
    - intros a0 s0 a' s' Hin Hin'. rewrite Hgx1 in Hin'. destruct (HH1 a' s' Hin') as (Ha' & Hs' & q & Hq & Hqa).
      rewrite (proj1 HA1 a' Ha'), <- Hqa. exact (Hsep a0 s0 q s' Hin Hq Hs').
    - intros x Hx. destruct (Hwr x Hx) as [X|X]; [left; exact X | right; right; exact X]. }
  split.
  + destruct HIW2 as (HI2' & HRL' & HSV' & HKL' & HCN').
    split; [split; [exact HI2'|] | exact (conj HRL' (conj HSV' (conj HKL' HCN')))].
    cbn [ms_mem mkst].
    pose proof (Inv2_factsU API _ _ _ _ _ _ _ _ HI2) as HGc.
    assert (Hwr0 : wr_checkb (ss_facts ss) DKEEP (gbx E gs) (ss_mem ss) = true)
      by exact (wr_checkb_mono _ _ (gbL_le E _ gs HGc) _ _ _ Hwrc).
    pose proof HP as (H0 & H1 & (q & Hq & Hqa) & H3 & H4).
    destruct (Hkeep q _ Hq) as (Hq' & Hqa').
    assert (E10 : ew E2 A_PIN = ew E A_PIN) by (apply (proj1 HA); unfold A_PIN, A_PN in *; lia).
    assert (E11 : ew E2 A_PN = ew E A_PN) by (apply (proj1 HA); exact Hk).
    unfold PayloadInv. rewrite E10, E11, (proj2 HA).
    split; [exact H0|]. split; [exact H1|]. split; [exists q; split; [exact Hq'|]; rewrite Hqa'; exact Hqa|].
    split.
    * intros i Hi. rewrite <- Hqa. rewrite (Hbk q _ i Hq Hi). rewrite Hqa.
      destruct (mr_blocks B MR LAWS L A (ms_mem ms) md q _ i HMR Hq Hi) as (_ & Hlo & Hhi & _).
      rewrite (proj1 (Hv1 (bv_unsigned (ew E A_PIN) + i) ltac:(lia) (pay_not_wr API AX E ss ms md L A (gbx E gs) k (proj1 HI2) HP Hwr0 i Hi))).
      exact (H3 i Hi).
    * intros a0 s0 Hin. apply in_app_iff in Hin as [Hin|Hin].
      -- rewrite <- Hqa. exact (Hsep a0 s0 q _ Hin Hq H0).
      -- rewrite (proj1 HA a0 (proj1 (HH1 a0 s0 Hin))). exact (H4 a0 s0 Hin).
  + rewrite length_app. fold new.
    replace (length new + length gs)%nat with (length gs + length new)%nat by lia.
    apply (HRK hmax Lm sb Ub Mg Nr (length gs) Hrc Hreq HR). pose proof (Hg ss k). fold new in H. lia.
Qed.
End comb.
End m.
End NativeWorldImage.
