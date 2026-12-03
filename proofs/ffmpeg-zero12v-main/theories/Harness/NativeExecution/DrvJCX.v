Require NativeWorld.Exp.DrvJCSound.
From Exp Require Import SmallMapBudget.
Require NativeWorld.Exp.DrvJCDefs.
Require NativeWorld.Exp.DrvJ2Sound.
Require NativeWorld.Exp.DrvJCHead.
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
   DrvJCX: the contract-call driver with the cheap goto check and the bound-free loop head (driveJCX_ok); see below. *)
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
From NativeWorld.Exp Require Import DrvJCHead.
(* Added 2026-11-19 (reports/2026-11-19_checker_binary_design, change C1, adopted after review REVIEW_C1.md).
   The contract-call driver with the goto check doing linear work only when needed, '&&' chains written as 'if'
   (the VM evaluates both arguments of '&&'), and the loop case without the unary bound.
   Soundness is by EQUALITY, not by a new proof:
     goto_chkX_eq   : goto_chkX d ts i s s1 k gs = goto_chkW d ts i s s1 k gs          (all inputs)
     driveJCX_eq_JC : loopfreeC c = true -> driveJCX_ok ts c ss0 k gs = driveJC_ok ts c ss0 k gs
     driveJCX_eq_B  : headfreeC c = true -> driveJCX_ok ts c ss0 k gs = driveJCB_ok ts c ss0 k gs
   (headfreeC: no CCLoop except possibly at the root, the only place one occurs in certificates today), and
   driveJCX_sound is DrvJCHead.driveJCB_sound rewritten with driveJCX_eq_B.  driveJCX_ok alone is NOT a verdict for a
   certificate with a CCLoop below the root (no theorem covers that shape); verdicts use the guarded
   DrvJCXT.driveJCXT_ok, whose soundness has no side premise. *)

(* ---------- C3: the goto check (copied from exp/C3.v, proved equal to DrvWDefs.goto_chkW) ---------- *)
Definition strengthen3X (P : facts) (s : ren) (G : facts) : facts :=
  let ts := List.filter (fun t => let '(m, lo, hi) := t in
              match atom_lookup (f_atoms G) m with Some f => negb ((lo <=? af_lo f) && (af_hi f <=? hi)) | None => true end)
            (targets P s) in
  let cs := List.filter (fun c => (has_atom (ac_a c) || has_atom (ac_b c)) && negb (is_true_ob (decide_cond2 G (ac_c c) (ac_a c) (ac_b c))))
            (map (fun c => mkAC (ac_c c) (subst s (ac_a c)) (subst s (ac_b c))) (f_conds P)) in
  match ts, cs with
  | [], [] => G
  | _, _ => strengthen3 P s G
  end.
Lemma strengthen3X_eq : forall P s G, strengthen3X P s G = strengthen3 P s G.
Proof.
intros P s G. unfold strengthen3X, strengthen3.
set (ts := List.filter _ (targets P s)). set (cs := List.filter _ (map _ (f_conds P))).
destruct ts; destruct cs; reflexivity.
Qed.
Definition ss_covers3X (ps : list nat) (s : ren) (P L : sstate) : bool :=
  if ss_covers3 ps s P (with_facts L (strengthen3X (ss_facts P) s (ss_facts L))) then true else lin_unsat (ss_facts L).
Lemma ss_covers3X_eq : forall ps s P L, ss_covers3X ps s P L = ss_covers3W ps s P L.
Proof.
intros. unfold ss_covers3X, ss_covers3W. rewrite strengthen3X_eq.
destruct (ss_covers3 _ _ _ _); destruct (lin_unsat _); reflexivity.
Qed.
Definition gotoX_ok (s : ren) (J L : sstate) (gs : list (nat * sv)) (fz : list nat) : bool :=
if ss_covers3X (map fst gs ++ gs_offs gs ++ map fst (anchored_atoms (ss_facts J)) ++ fz) s J (reord J L)
then NativeWorld.Exp.JoinDefs.anch_sub (anchored_atoms (ss_facts J)) (anchored_atoms (ss_facts L)) else false.
Lemma gotoX_ok_eq : forall s J L gs fz, gotoX_ok s J L gs fz = gotoW_ok s J L gs fz.
Proof. intros. unfold gotoX_ok, gotoW_ok. rewrite ss_covers3X_eq. destruct (ss_covers3W _ _ _ _); reflexivity. Qed.
Definition meas_decDX (G : facts) (s : ren) (m : meas) (d : nat) : bool :=
let rest (_ : unit) :=
  match m with
  | MDown v => if lin_sum_le G [subst s v] [v] (Z.of_nat d) then true
               else if lin_sum_le G [subst s v] [] 0 then meas_decL G s m else false
  | MUp v b => if lin_sum_le G [v] [subst s v] (Z.of_nat d) then lin_ub G (subst s v) b else false
  end in
if Nat.eqb d 1 then (if meas_decL G s m then true else rest tt) else rest tt.
Lemma meas_decDX_eq : forall G s m d, meas_decDX G s m d = meas_decD G s m d.
Proof.
intros G s m d. unfold meas_decDX, meas_decD.
destruct (Nat.eqb d 1); cbn [andb]; [destruct (meas_decL G s m) eqn:HL|]; try reflexivity;
destruct m as [v|v b]; try rewrite HL; repeat match goal with |- context [lin_sum_le ?a ?b ?c ?d] => destruct (lin_sum_le a b c d) end;
try reflexivity; cbn [andb]; try rewrite HL; reflexivity.
Qed.
Definition goto_chkX (d : nat) (ts : list targetU) (i : nat) (s : ren) (s1 : sstate) (k : nat) (gs : list (nat * sv)) : bool :=
match nth_error ts i with
| Some (TJU J kJ gsJ) => if gs_lt kJ gs then if gs_eqb gs gsJ then gotoX_ok s J s1 gs (tfzU (skipn (S i) ts)) else false else false
| Some (TLU P kI gsI m) =>
  if gs_lt kI gs then if gs_eqb gs gsI then if gotoX_ok s P s1 gs (tfzU (skipn (S i) ts)) then meas_decDX (ss_facts s1) s m d
  else false else false else false
| None => false
end.
Lemma goto_chkX_eq : forall d ts i s s1 k gs, goto_chkX d ts i s s1 k gs = goto_chkW d ts i s s1 k gs.
Proof.
intros. unfold goto_chkX, goto_chkW. destruct (nth_error ts i) as [[J kJ gsJ|P kI gsI m]|]; try reflexivity;
rewrite gotoX_ok_eq; try rewrite meas_decDX_eq;
destruct (gs_lt _ gs); destruct (gs_eqb gs _); destruct (gotoW_ok _ _ _ _ _); reflexivity.
Qed.

(* ---------- loop-freeness ---------- *)
Fixpoint loopfreeC (c : certC) : bool :=
match c with
| CCLeaf | CCGoto _ _ => true
| CCBranch t f | CCSplit0 t f => loopfreeC t && loopfreeC f
| CCPm s | CCReallocNull s | CCFree s | CCFreeNull s | CCMemset s | CCMemcpy s | CCMemcpy0 s => loopfreeC s
| CCJoin _ _ _ s r => loopfreeC s && loopfreeC r
| CCLoop _ _ _ => false
| CCScan _ cs | CCCall _ _ cs => forallb loopfreeC cs
end.
Definition headfreeC (c : certC) : bool := match c with CCLoop _ _ b => loopfreeC b | _ => loopfreeC c end.

Lemma all2_ext : forall (A B : Type) (f g : A -> B -> bool) (l1 : list A) (l2 : list B),
  Forall (fun a => forall b, f a b = g a b) l1 -> all2 f l1 l2 = all2 g l1 l2.
Proof.
intros A B f g l1. induction l1 as [|a t IH]; intros l2 H; destruct l2 as [|b l2]; try reflexivity.
inversion H as [|? ? Ha Ht]; subst. cbn [all2]. rewrite Ha, (IH l2 Ht). reflexivity.
Qed.

(* ---------- the driver ---------- *)
Section d. Context {fx : FPState}.
Variable runf : nat -> (sstate -> bool) -> sstate -> sstate * run_status.
Variable leaf_chk : nat -> list (nat * sv) -> sstate -> bool.
Variable thr thrc : Z.
Variable N : Z.
Variable xs : list Z.
Variable d : nat.
Variable rules : list (list srule2).
Variable Mg : nat.

(* DrvJCDefs.driveJC_ok with: goto_chkX for goto_chkW; 'if a then b else false' for 'a && b'; and no meas_bndU in
   the CCLoop case.  Every other line is the original. *)
Fixpoint driveJCX_ok (ts : list targetU) (c : certC) (ss0 : sstate) (k : nat) (gs : list (nat * sv)) : bool :=
match c with
| CCJoin J kJ gsJ sub rest =>
  if fz_lt (tfzU ts) kJ then if driveJCX_ok ts rest J kJ gsJ then driveJCX_ok (TJU J kJ gsJ :: ts) sub ss0 k gs
  else false else false
| CCLoop m mb body =>
  let ss := coalesce_ss ss0 in
  let '(s1, st) := runf 1 (fun _ => false) ss in
  if Nat.ltb 0 d then if fz_lt (meas_atoms m) k then
  if wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) then if anch_eqb (ss_facts ss) (ss_facts s1) then
  match st with
  | RS_running => driveJCX_ok (TLU ss0 k gs m :: ts) body s1 k gs
  | _ => false
  end
  else false else false else false else false
| _ =>
let ss := coalesce_ss ss0 in
match runJ runf (stopV thr thrc xs ts) gs ss with
| None => false
| Some (s1, st) =>
let gb1 := gbL (ss_facts s1) gs in
if wr_checkb (ss_facts ss) DKEEP (gbL (ss_facts ss) gs) (ss_mem ss) then
if forallb (fun p => sv_atoms_lt k (snd p)) gs then if Nat.ltb A_PN k then
match st, c with
| RS_stopped (SR_branch bc a b), CCBranch t f =>
  if driveJCX_ok ts t (add_cond s1 (mkAC bc a b)) k gs then driveJCX_ok ts f (add_cond s1 (mkAC (neg_bc bc) a b)) k gs
  else false
| RS_running, CCLeaf => leaf_chk k gs s1
| RS_running, CCPm cs =>
  match pmV_hints N s1 k with
  | Some (pi, v, hi) => if pm6_check N s1 pi v hi k gb1 then
    driveJCX_ok ts cs (pm_some_state s1 pi k) (k + KSTEP) (((k + 17)%nat, v) :: gs) else false
  | None => false
  end
| RS_running, CCFree c' =>
  match free_hints s1 k with
  | Some fi => if free_check s1 fi k gb1 then driveJCX_ok ts c' (free_state s1 fi k) (k + KSTEP) (drop_gs (fi_kb fi) gs)
               else false
  | None => false
  end
| RS_running, CCFreeNull c' => if fnull_check s1 then driveJCX_ok ts c' (fnull_state s1) k gs else false
| RS_running, CCReallocNull cs =>
  match rnV_hints N s1 k with
  | Some (ri, v, hi) => if rn6_check N s1 ri hi k gb1 then
    driveJCX_ok ts cs (rn_state s1 ri k) (k + KSTEP) (((k + 4)%nat, v) :: gs) else false
  | None => false
  end
| RS_running, CCMemset c' =>
  match msV_hints N s1 gs with
  | Some m => let mi := ms6_mi s1 gs m in if msV_check s1 gs m k then
    driveJCX_ok ts c' (wpost s1 (m_ra m) k memset_clob gb1 (mi_nq mi) (mi_qsz mi) (ms_chunks s1 mi)) (k + KSTEP) gs
    else false
  | None => false
  end
| RS_running, CCMemcpy c' =>
  match mcP_hints N s1 gs with
  | Some m => let ci := mc6_ci s1 m in if mcP_check s1 gs m k then
    driveJCX_ok ts c' (wpost s1 (c_ra m) k memcpy_clob gb1 (ci_nq ci) (ci_qsz ci) (mc_chunks s1 ci)) (k + KSTEP) gs
    else false
  | None => false
  end
| RS_running, CCSplit0 z nz =>
  if driveJCX_ok ts z (a2_zero s1 BC_EQ) k gs then driveJCX_ok ts nz (a2_zero s1 BC_NE) k gs else false
| RS_running, CCMemcpy0 c' =>
  match lit_of (sr_get (ss_regs s1) 1) with
  | Some ra => if memcpy0_check s1 ra k then if is_zero_rng (rng6 (ss_facts s1) (sr_get (ss_regs s1) 12)) then
    if regs_atoms_lt k (ss_fregs s1) then driveJCX_ok ts c' (mc0_state s1 ra k) (k + KSTEP) gs
    else false else false else false
  | None => false
  end
| RS_running, CCGoto i s => if goto_chkX d ts i s s1 k gs then pl_fixed s else false
| RS_running, CCScan sc cs =>
  match scan_preP sc s1 k gb1 with
  | Some EX => all2 (fun c' L => let L' := scan_exitP L in
                                 if exit_ok s1 L' then driveJCX_ok ts c' (exit_stateU L') (Nat.max k (fresh L')) gs
                                 else false) cs EX
  | None => false
  end
| RS_running, CCCall i g cs =>
  match call_chk rules N Mg i g s1 k gs with
  | Some outs => all2 (fun c' o => let '(s2, k2, gs2) := o in driveJCX_ok ts c' s2 k2 gs2) cs outs
  | None => false
  end
| _, _ => false
end
else false else false else false
end
end.

Local Notation DJ := (driveJC_ok runf leaf_chk thr thrc N xs d rules Mg).
Local Notation DX := driveJCX_ok.

Ltac eqstep :=
  repeat first
    [ progress (rewrite ?goto_chkX_eq)
    | reflexivity
    | match goal with
      | IH : forall ts ss0 k gs, DX ts ?t ss0 k gs = DJ ts ?t ss0 k gs |- context [DX ?a ?t ?b ?c ?e] =>
          rewrite (IH a b c e)
      end
    | match goal with |- context [match ?x with _ => _ end] => destruct x end ].

Theorem driveJCX_eq_JC : forall c, loopfreeC c = true -> forall ts ss0 k gs, DX ts c ss0 k gs = DJ ts c ss0 k gs.
Proof.
induction c as [| t f IHt IHf | s IH | s IH | s IH | s IH | s IH | s IH | z nz IHz IHnz | s IH
  | J kJ gsJ sub rest IHs IHr | m mb body IH | i s | sc cs IHcs | i g cs IHcs] using certC_ind'; intros Hlf;
  cbn [loopfreeC] in Hlf;
  repeat match type of Hlf with (_ && _) = true => apply andb_prop in Hlf as [? Hlf] end;
  try discriminate Hlf;
  repeat match goal with
         | IH : ?b = true -> forall ts ss0 k gs, _, H : ?b = true |- _ => specialize (IH H)
         end;
  intros ts ss0 k gs; cbn [driveJCX_ok driveJC_ok].
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- eqstep.
- (* scan *)
  assert (IH : Forall (fun c => forall ts ss0 k gs, DX ts c ss0 k gs = DJ ts c ss0 k gs) cs).
  { pose proof (proj1 (forallb_forall loopfreeC cs) Hlf) as Hall. clear Hlf. induction IHcs as [|c cs Hc _ IHl]; constructor.
    - apply Hc, Hall. left. reflexivity.
    - apply IHl. intros x Hx. apply Hall. right. exact Hx. }
  clear IHcs. eqstep. apply all2_ext. eapply Forall_impl; [|exact IH]. intros c Hc L. cbn beta zeta.
  rewrite Hc. reflexivity.
- (* call *)
  assert (IH : Forall (fun c => forall ts ss0 k gs, DX ts c ss0 k gs = DJ ts c ss0 k gs) cs).
  { pose proof (proj1 (forallb_forall loopfreeC cs) Hlf) as Hall. clear Hlf. induction IHcs as [|c cs Hc _ IHl]; constructor.
    - apply Hc, Hall. left. reflexivity.
    - apply IHl. intros x Hx. apply Hall. right. exact Hx. }
  clear IHcs. eqstep. apply all2_ext. eapply Forall_impl; [|exact IH]. intros c Hc [[s2 k2] gs2]. cbn beta iota.
  apply Hc.
Qed.

Theorem driveJCX_eq_B : forall c, headfreeC c = true -> forall ts ss0 k gs,
  DX ts c ss0 k gs = driveJCB_ok runf leaf_chk thr thrc N xs d rules Mg ts c ss0 k gs.
Proof.
intros c Hh ts ss0 k gs. destruct c as [| | | | | | | | | | | m mb body | | |];
  try exact (driveJCX_eq_JC _ Hh ts ss0 k gs).
cbn [headfreeC] in Hh. cbn [driveJCX_ok driveJCB_ok]. unfold loopJC_ok.
destruct (runf 1 (fun _ => false) (coalesce_ss ss0)) as [s1 st].
rewrite (driveJCX_eq_JC body Hh).
destruct (Nat.ltb 0 d); destruct (fz_lt _ _); destruct (wr_checkb _ _ _ _); destruct (anch_eqb _ _); reflexivity.
Qed.
End d.

Section m. Context {fx : FPState} {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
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
Hypothesis CFG0 : cfg_ed (ed E0).
Hypothesis LEAFK : forall k gs ss E ms md L A, leaf_chk k gs ss = true -> IL E ss ms md L A (gbx E gs) k ->
  RKs A gs -> realizes zsegs (mkCfg ms md) T.
Variable rules : list (list srule2).
Hypothesis RULES : Forall (mruleL_ok API) rules.
Local Notation tsemK := (NativeWorld.Exp.DrvJ2Sound.tsemK API d hmax Lm Ub E0 mem0 md0 L0 A0 gb0 STK T).

Theorem driveJCX_sound : forall c ts Ef ss0 k gs E ms md L A,
driveJCX_ok (run_stopsU lin) leaf_chk thr thrc N xs d rules Mg ts c ss0 k gs = true -> headfreeC c = true ->
certLRC_ok c = true ->
IL E ss0 ms md L A (gbx E gs) k ->
fagree (tfzU ts) Ef E -> fz_lt (tfzU ts) k = true ->
(certBC_live (length gs) c <= Mg)%nat -> RKs A gs -> tsemK ts Ef ->
realizes zsegs (mkCfg ms md) T.
Proof.
intros c ts Ef ss0 k gs E ms md L A Hd Hh. rewrite (driveJCX_eq_B _ _ _ _ _ _ _ _ _ c Hh) in Hd.
exact (driveJCB_sound API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhmax ROOMK
  E0 mem0 md0 L0 A0 gb0 STK T leaf_chk CFG0 LEAFK rules RULES c ts Ef ss0 k gs E ms md L A Hd).
Qed.
End m.
Print Assumptions goto_chkX_eq.
Print Assumptions driveJCX_eq_JC.
Print Assumptions driveJCX_eq_B.
Print Assumptions driveJCX_sound.

End NativeWorldImage.
