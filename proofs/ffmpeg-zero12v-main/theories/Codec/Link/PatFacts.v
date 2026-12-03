(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Symbolic-memory patterns of call outcomes: cells forgotten and rewritten, with one soundness theorem (2026-11-17). *)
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
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
(* ================= symbolic-memory patterns of call outcomes =================
   A call outcome changes memory in a set of CELLS (base, offset, length).  The pattern of the outcome is the call
   state's pattern with every chunk overlapping a cell dropped and, for the cells whose new contents are known, new
   chunks put in.  pats_ok: if the returned memory agrees with the call memory outside the cells and the new chunks
   describe it, the pattern fits the returned memory.  All operations keep the regions' skeleton. *)
Definition in_cell (o n : Z) (c : chunk) : bool := (o <=? c_off c) && (c_off c + c_len c <=? o + n) && (0 <=? c_len c).
Definition cell_out (o n : Z) (c : chunk) : bool := (c_off c + c_len c <=? o) || (o + n <=? c_off c).
Definition rhas (b : option nat) (o n : Z) (r : YP09.region) : bool :=
  obase_eqb (r_base r) b && (r_wlo r <=? o) && (o + n <=? r_whi r) && (r_lo r <=? o) && (o + n <=? r_hi r).
Definition rput (o n : Z) (new : list chunk) (r : YP09.region) : YP09.region :=
  YP09.mkRegion (r_base r) (r_lo r) (r_hi r) (r_wlo r) (r_whi r) (new ++ List.filter (cell_out o n) (r_chunks r)).
Fixpoint pwrite (rs : smem) (b : option nat) (o n : Z) (new : list chunk) : option smem :=
  match rs with
  | [] => None
  | r :: t => if rhas b o n r then Some (rput o n new r :: t)
              else match pwrite t b o n new with Some t' => Some (r :: t') | None => None end
  end.
Definition pcell : Type := (option nat * Z * Z * list chunk)%type.
Fixpoint pforgets (rs : smem) (cells : list pcell) : option smem :=
  match cells with
  | [] => Some rs
  | (b, o, n, _) :: t => match pwrite rs b o n [] with Some rs1 => pforgets rs1 t | None => None end
  end.
Fixpoint padds (rs : smem) (cells : list pcell) : option smem :=
  match cells with
  | [] => Some rs
  | (b, o, n, new) :: t => match pwrite rs b o n new with Some rs1 => padds rs1 t | None => None end
  end.
Definition pats (rs : smem) (cells : list pcell) : option smem :=
  match pforgets rs cells with Some r1 => padds r1 cells | None => None end.
Definition pcell_wf (c : pcell) : bool := let '(_, o, n, new) := c in (0 <=? n) && forallb (in_cell o n) new.

Definition uncov (E : env) (rs : smem) (lo hi : Z) : Prop :=
  forall r c k, In r rs -> In c (r_chunks r) -> 0 <= k < c_len c -> ~ (lo <= base_val E (r_base r) + c_off c + k < hi).

Lemma pwrite_spec : forall rs b o n new rs', pwrite rs b o n new = Some rs' ->
  exists l1 r l2, rs = l1 ++ r :: l2 /\ rhas b o n r = true /\ rs' = l1 ++ rput o n new r :: l2.
Proof.
induction rs as [|r t IH]; intros b o n new rs' H; cbn [pwrite] in H; [discriminate|].
destruct (rhas b o n r) eqn:Hh.
- injection H as <-. exists [], r, t. repeat split. exact Hh.
- destruct (pwrite t b o n new) as [t'|] eqn:Ht; [|discriminate]. injection H as <-.
  destruct (IH b o n new t' Ht) as (l1 & r0 & l2 & -> & Hr & ->). exists (r :: l1), r0, l2. repeat split. exact Hr.
Qed.
Lemma rhas_facts : forall b o n r, rhas b o n r = true ->
  r_base r = b /\ r_wlo r <= o /\ o + n <= r_whi r /\ r_lo r <= o /\ o + n <= r_hi r.
Proof.
intros b o n r H. unfold rhas in H. repeat rewrite andb_true_iff in H. destruct H as ((((H1 & H2) & H3) & H4) & H5).
apply obase_eqb_eq in H1. apply Z.leb_le in H2. apply Z.leb_le in H3. apply Z.leb_le in H4. apply Z.leb_le in H5. auto.
Qed.
Lemma pwrite_skel : forall rs b o n new rs', pwrite rs b o n new = Some rs' -> skeleton rs' = skeleton rs.
Proof.
intros rs b o n new rs' H. destruct (pwrite_spec _ _ _ _ _ _ H) as (l1 & r & l2 & -> & _ & ->).
unfold skeleton. rewrite !map_app. reflexivity.
Qed.
Lemma pwrite_wr : forall E rs b o n new rs' x, pwrite rs b o n new = Some rs' ->
  base_val E b + o <= x < base_val E b + o + n -> in_wrange E rs x.
Proof.
intros E rs b o n new rs' x H Hx. destruct (pwrite_spec _ _ _ _ _ _ H) as (l1 & r & l2 & -> & Hr & _).
destruct (rhas_facts _ _ _ _ Hr) as (Hb & H1 & H2 & _). exists r. split; [apply in_or_app; right; left; reflexivity|].
rewrite Hb. lia.
Qed.
(* the general step: same memory; the new chunks lie in the cell and hold in the memory *)
Lemma pwrite_ok : forall E m rs b o n new rs',
  mem_ok zsegs E m rs -> pwrite rs b o n new = Some rs' ->
  forallb (in_cell o n) new = true -> Forall (chunk_ok zsegs E m (base_val E b)) new ->
  mem_ok zsegs E m rs'.
Proof.
intros E m rs b o n new rs' (Hwf & Hok & Hpd) H Hin Hnew.
destruct (pwrite_spec _ _ _ _ _ _ H) as (l1 & r & l2 & -> & Hr & ->).
destruct (rhas_facts _ _ _ _ Hr) as (Hb & H1 & H2 & H3 & H4).
rewrite regions_wf_app in Hwf. apply andb_prop in Hwf as [W1 W2]. cbn [regions_wf] in W2. apply andb_prop in W2 as [Wr W2].
apply Forall_app in Hok as [O1 O2]. apply Forall_cons_iff in O2 as [Or O2'].
unfold region_wf in Wr. repeat rewrite andb_true_iff in Wr. destruct Wr as ((Wa & Wb) & Wc).
split; [|split].
- rewrite regions_wf_app, W1. cbn [regions_wf andb]. rewrite W2, andb_true_r.
  unfold region_wf, rput. cbn [r_lo r_hi r_wlo r_whi r_chunks]. rewrite Wa, Wb. cbn [andb].
  rewrite forallb_app. apply andb_true_iff. split.
  + apply forallb_forall. intros c Hc. pose proof (proj1 (forallb_forall _ _) Hin c Hc) as Hi. unfold in_cell in Hi.
    repeat rewrite andb_true_iff in Hi. destruct Hi as ((I1 & I2) & I3). apply Z.leb_le in I1. apply Z.leb_le in I2.
    unfold chunk_inside. cbn [r_lo r_hi]. rewrite I3, andb_true_r. apply andb_true_iff. split; apply Z.leb_le; lia.
  + apply forallb_forall. intros c Hc. apply filter_In in Hc as [Hc _].
    exact (proj1 (forallb_forall _ _) Wc c Hc).
- apply Forall_app. split; [exact O1|]. constructor; [|exact O2'].
  destruct Or as (R1 & R2 & R3 & R4). unfold region_ok, rput. cbn [r_base r_lo r_hi r_wlo r_whi r_chunks].
  split; [exact R1|]. split; [exact R2|]. split; [exact R3|].
  apply Forall_app. split; [rewrite Hb; exact Hnew|].
  rewrite Forall_forall in R4 |- *. intros c Hc. apply filter_In in Hc as [Hc _]. exact (R4 c Hc).
- eapply pairwise_disjoint_extents; [|exact Hpd]. rewrite !map_app. reflexivity.
Qed.
(* forgetting a cell: afterwards no chunk covers it *)
Lemma pforget_uncov : forall E m rs b o n rs',
  mem_ok zsegs E m rs -> pwrite rs b o n [] = Some rs' ->
  uncov E rs' (base_val E b + o) (base_val E b + o + n) /\ (forall lo hi, uncov E rs lo hi -> uncov E rs' lo hi).
Proof.
intros E m rs b o n rs' (Hwf & Hok & Hpd) H.
destruct (pwrite_spec _ _ _ _ _ _ H) as (l1 & r & l2 & -> & Hr & ->).
destruct (rhas_facts _ _ _ _ Hr) as (Hb & H1 & H2 & H3 & H4).
pose proof (pairwise_disjoint_split E l1 r l2 Hpd) as Hdis. rewrite Forall_forall in Hdis.
split.
- intros x c k Hx Hc Hk Hcov. apply in_app_iff in Hx as [Hx|[Hx|Hx]].
  + assert (Hx' : In x (l1 ++ l2)) by (apply in_or_app; left; exact Hx).
    pose proof (regions_wf_In _ x Hwf ltac:(apply in_or_app; left; exact Hx)) as Wx.
    apply region_wf_facts in Wx as (_ & _ & Wc). pose proof (proj1 (forallb_forall _ _) Wc c Hc) as Hci. apply chunk_inside_facts in Hci.
    pose proof (Hdis x Hx') as D. unfold extent_disjoint in D. rewrite Hb in D. lia.
  + subst x. unfold rput in Hc. cbn [r_chunks app] in Hc. apply filter_In in Hc as [_ Hco].
    unfold cell_out in Hco. cbn [r_base rput] in Hcov. rewrite Hb in Hcov.
    apply orb_prop in Hco as [Hco|Hco]; apply Z.leb_le in Hco; lia.
  + assert (Hx' : In x (l1 ++ l2)) by (apply in_or_app; right; exact Hx).
    pose proof (regions_wf_In _ x Hwf ltac:(apply in_or_app; right; right; exact Hx)) as Wx.
    apply region_wf_facts in Wx as (_ & _ & Wc). pose proof (proj1 (forallb_forall _ _) Wc c Hc) as Hci. apply chunk_inside_facts in Hci.
    pose proof (Hdis x Hx') as D. unfold extent_disjoint in D. rewrite Hb in D. lia.
- intros lo hi U x c k Hx Hc Hk. apply in_app_iff in Hx as [Hx|[Hx|Hx]].
  + exact (U x c k ltac:(apply in_or_app; left; exact Hx) Hc Hk).
  + subst x. unfold rput in Hc. cbn [r_chunks app] in Hc. apply filter_In in Hc as [Hc _]. cbn [r_base rput].
    exact (U r c k ltac:(apply in_or_app; right; left; reflexivity) Hc Hk).
  + exact (U x c k ltac:(apply in_or_app; right; right; exact Hx) Hc Hk).
Qed.
(* the frame: a memory that agrees on every byte a chunk describes, and keeps writability, fits the same pattern *)
Lemma mem_ok_frame : forall E (m m1 : word -> option byte) rs,
  mem_ok zsegs E m rs ->
  (forall r c k, In r rs -> In c (r_chunks r) -> 0 <= k < c_len c ->
     0 <= base_val E (r_base r) + c_off c + k < 2 ^ 64 ->
     mbyte zsegs m1 (base_val E (r_base r) + c_off c + k) = mbyte zsegs m (base_val E (r_base r) + c_off c + k)) ->
  (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs m x -> writable_at zsegs m1 x) ->
  mem_ok zsegs E m1 rs.
Proof.
intros E m m1 rs (Hwf & Hok & Hpd) Hb Hw. split; [exact Hwf|]. split; [|exact Hpd].
rewrite Forall_forall in Hok |- *. intros r Hr. destruct (Hok r Hr) as (R1 & R2 & R3 & R4).
pose proof (regions_wf_In _ r Hwf Hr) as Wr. apply region_wf_facts in Wr as (W1 & W2 & Wc).
split; [exact R1|]. split; [exact R2|]. split.
- intros o Ho. apply Hw; [|exact (R3 o Ho)]. destruct W2 as [W2|W2]; lia.
- rewrite Forall_forall in R4 |- *. intros c Hc k Hk. destruct (R4 c Hc k Hk) as (bb & B1 & B2).
  pose proof (proj1 (forallb_forall _ _) Wc c Hc) as Hci. apply chunk_inside_facts in Hci.
  exists bb. split; [exact B1|]. rewrite (Hb r c k Hr Hc Hk ltac:(lia)). exact B2.
Qed.

Definition in_cells (E : env) (cells : list pcell) (x : Z) : Prop :=
  exists b o n new, In (b, o, n, new) cells /\ base_val E b + o <= x < base_val E b + o + n.

Lemma pforgets_ok : forall E m cells rs rs', mem_ok zsegs E m rs -> pforgets rs cells = Some rs' ->
  mem_ok zsegs E m rs' /\ skeleton rs' = skeleton rs /\
  (forall b o n new, In (b, o, n, new) cells -> uncov E rs' (base_val E b + o) (base_val E b + o + n)) /\
  (forall lo hi, uncov E rs lo hi -> uncov E rs' lo hi) /\
  (forall x, in_cells E cells x -> in_wrange E rs x).
Proof.
intros E m cells. induction cells as [|[[[b o] n] new] t IH]; intros rs rs' HM H; cbn [pforgets] in H.
- injection H as <-. split; [exact HM|]. split; [reflexivity|]. split; [intros ? ? ? ? []|]. split; [auto|].
  intros x (? & ? & ? & ? & [] & _).
- destruct (pwrite rs b o n []) as [rs1|] eqn:Hp; [|discriminate].
  pose proof (pwrite_ok E m rs b o n [] rs1 HM Hp eq_refl (Forall_nil _)) as HM1.
  destruct (pforget_uncov E m rs b o n rs1 HM Hp) as (U1 & U2).
  destruct (IH rs1 rs' HM1 H) as (HM' & Sk & Uc & Um & Wr).
  split; [exact HM'|]. split; [rewrite Sk; exact (pwrite_skel _ _ _ _ _ _ Hp)|]. split; [|split].
  + intros b0 o0 n0 new0 [Heq|Hin]; [injection Heq as <- <- <- <-; exact (Um _ _ U1) | exact (Uc b0 o0 n0 new0 Hin)].
  + intros lo hi U. exact (Um lo hi (U2 lo hi U)).
  + intros x (b0 & o0 & n0 & new0 & [Heq|Hin] & Hx).
    * injection Heq as <- <- <- <-. exact (pwrite_wr E rs b o n [] rs1 x Hp Hx).
    * pose proof (Wr x (ex_intro _ b0 (ex_intro _ o0 (ex_intro _ n0 (ex_intro _ new0 (conj Hin Hx)))))) as W.
      apply (in_wrange_skeleton E rs1 rs x); [exact (pwrite_skel _ _ _ _ _ _ Hp) | exact W].
Qed.
Lemma padds_ok : forall E m cells rs rs', mem_ok zsegs E m rs -> padds rs cells = Some rs' ->
  forallb pcell_wf cells = true ->
  Forall (fun c : pcell => let '(b, _, _, new) := c in Forall (chunk_ok zsegs E m (base_val E b)) new) cells ->
  mem_ok zsegs E m rs' /\ skeleton rs' = skeleton rs.
Proof.
intros E m cells. induction cells as [|[[[b o] n] new] t IH]; intros rs rs' HM H Hwf Hc; cbn [padds] in H.
- injection H as <-. split; [exact HM | reflexivity].
- destruct (pwrite rs b o n new) as [rs1|] eqn:Hp; [|discriminate].
  cbn [forallb pcell_wf] in Hwf. apply andb_prop in Hwf as [Hw1 Hw2]. apply andb_prop in Hw1 as [_ Hw1].
  apply Forall_cons_iff in Hc as [Hc1 Hc2].
  pose proof (pwrite_ok E m rs b o n new rs1 HM Hp Hw1 Hc1) as HM1.
  destruct (IH rs1 rs' HM1 H Hw2 Hc2) as (HM' & Sk). split; [exact HM'|]. rewrite Sk. exact (pwrite_skel _ _ _ _ _ _ Hp).
Qed.

(* THE PATTERN THEOREM *)
Theorem pats_ok : forall E (m m1 : word -> option byte) rs cells rs',
  mem_ok zsegs E m rs -> pats rs cells = Some rs' -> forallb pcell_wf cells = true ->
  (forall x, 0 <= x < 2 ^ 64 -> ~ in_cells E cells x -> mbyte zsegs m1 x = mbyte zsegs m x) ->
  (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs m x -> writable_at zsegs m1 x) ->
  Forall (fun c : pcell => let '(b, _, _, new) := c in Forall (chunk_ok zsegs E m1 (base_val E b)) new) cells ->
  mem_ok zsegs E m1 rs' /\ skeleton rs' = skeleton rs /\ (forall x, in_cells E cells x -> in_wrange E rs x).
Proof.
intros E m m1 rs cells rs' HM H Hwf Hfr Hw Hc. unfold pats in H.
destruct (pforgets rs cells) as [r1|] eqn:Hf; [|discriminate].
destruct (pforgets_ok E m cells rs r1 HM Hf) as (HM1 & Sk1 & Uc & _ & Wr).
assert (HM1' : mem_ok zsegs E m1 r1).
{ apply (mem_ok_frame E m m1 r1 HM1); [|exact Hw]. intros r c k Hr Hcc Hk Hrg. apply Hfr; [exact Hrg|].
  intros (b & o & n & new & Hin & Hx). exact (Uc b o n new Hin r c k Hr Hcc Hk Hx). }
destruct (padds_ok E m1 cells r1 rs' HM1' H Hwf Hc) as (HM' & Sk2).
split; [exact HM'|]. split; [rewrite Sk2; exact Sk1 | exact Wr].
Qed.
End NativeWorldImage.
