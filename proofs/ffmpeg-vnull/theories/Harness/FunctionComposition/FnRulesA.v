From Exp Require Import SmallMapBudget.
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
Require NativeWorld.Exp.DrvFRel.
Require NativeWorld.Exp.DrvFSite1.
Require NativeWorld.Exp.DrvFSound.
Require NativeWorld.Exp.DrvGen.
Require NativeWorld.Exp.DrvJ2Cfg.
Require NativeWorld.Exp.DrvJ2Defs.
Require NativeWorld.Exp.DrvJ2Ent.
Require NativeWorld.Exp.DrvJ2EntOk.
Require NativeWorld.Exp.DrvJ2LDefs.
Require NativeWorld.Exp.DrvJ2Sound.
Require NativeWorld.Exp.DrvKLeaf.
Require NativeWorld.Exp.DrvKSound.
Require NativeWorld.Exp.DrvKSoundW.
Require NativeWorld.Exp.DrvLDefs.
Require NativeWorld.Exp.DrvLRDefs.
Require NativeWorld.Exp.DrvLRRel.
Require NativeWorld.Exp.DrvLRSound.
Require NativeWorld.Exp.DrvLRSoundW.
Require NativeWorld.Exp.DrvLSite.
Require NativeWorld.Exp.DrvLSound.
Require NativeWorld.Exp.DrvMR.
Require NativeWorld.Exp.DrvPDefs.
Require NativeWorld.Exp.DrvPEnt.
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
Require NativeWorld.Exp.DrvWSound.
Require NativeWorld.Exp.JoinDefs.
Require NativeWorld.Exp.JoinSound.
Require NativeWorld.Exp.LeafDefs.
Require NativeWorld.Exp.LeafEnt.
Require NativeWorld.Exp.LeafPost.
Require NativeWorld.Exp.LeafRel.
Require NativeWorld.Exp.LeafSite.
Require NativeWorld.Exp.LeafSound.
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
Require NativeWorld.Exp.VnEnt.
Require NativeWorld.Exp.VnEntOk.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnChl.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnRules.
Require NativeWorld.FnPc.FnSite.
Require NativeWorld.FnPc.FnSiteA.
Require NativeWorld.FnPc.FnSiteF.
Require NativeWorld.FnPc.FnSiteG.
Require NativeWorld.FnPc.FnSiteR.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YL1a.
Require NativeWorld.Lib.Reusable.YL1b.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation E0 := (@NativeWorld.Exp.PmPost.E0 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation Mg := (@NativeWorld.Lib.Reusable.YN0l.Mg native_image_ctx) (only parsing).
Local Notation as_ok := (@NativeWorld.FnPc.FnSiteA.as_ok native_image_ctx) (only parsing).
Local Notation gsiteA := (@NativeWorld.FnPc.FnSiteA.gsiteA native_image_ctx) (only parsing).
Local Notation gsiteA_check := (@NativeWorld.FnPc.FnSiteA.gsiteA_check native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation srule_ok := (@NativeWorld.FnPc.FnRules.srule_ok native_image_ctx) (only parsing).
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2b.
From NativeWorld.Exp Require Import DrvRDefs DrvRSound.
From NativeWorld.Exp Require Import Mset0 Mset1 RnBig0.
From Exp Require Import RnBig1.
From NativeWorld.Exp Require Import AlBig4 AlBig7 Drv5Defs Drv5Lem Drv5Site Drv5Sound DrvLSite.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN3v YL0c YL0a.
From NativeWorld.Lib.Reusable Require Import YL0o.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL02.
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
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14.
From NativeWorld.Exp Require Import DrvPSound DrvPEnt VnEnt VnEntOk LeafEnt LeafDefs.
From Stdlib Require Import ZArith NArith List Lia Bool Classical_Prop.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YM05 YO10 YI16 YK02 YK0o YK0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YAddr.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YP08.
From NativeWorld Require Import YH00 YH02.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep.
From NativeWorld.Lib.Reusable Require Import YL0g.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YN03.
From NativeWorld.Lib.Reusable Require Import YL0i YL0s.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YI14 YI5b.
From NativeWorld.Lib.Reusable Require Import YI5c.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require Import YO05 YH03 YL00 YI06 YO09 YO0j YO0m YO0o YO0l YO0k.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YN2e.
From NativeWorld Require Import ZImage.
From Exp Require Import StepX.
From NativeWorld.Exp Require Import PmSiteA DrvDefs DrvGen DrvSound Drv2PmSite Drv2Defs Drv2Sound LeafWr LeafRel LeafDefs LeafSound.
From Exp Require Import LeafIv.
From NativeWorld.Exp Require Import LeafEnt DrvPDefs DrvPPay DrvPEnt.
From NativeWorld.Exp Require Import DrvUDefs DrvWDefs DrvWSound DrvPSound VnEntOk LeafPost DrvWLin.
From Exp Require Import LinFM.
From NativeWorld.Exp Require Import DrvLRRel DrvLRDefs DrvLRSound DrvLRSoundW VnLRLeaf.
From NativeWorld.Exp Require Import DrvBDefs.
From Exp Require Import DrvBRes.
From NativeWorld.Exp Require Import DrvKSound DrvKSoundW DrvKLeaf.
From Exp Require Import DrvKNum.
From Exp Require Bal7a.
From Exp Require Import ResB.
Import ListNotations.
Unset Lia Cache. Unset Nia Cache.
Open Scope Z_scope.
From NativeWorld.Exp Require Import CfgDefs CfgSnd DrvJ2Defs DrvJ2Cfg DrvJ2Sound DrvJ2Ent DrvJ2EntOk DrvJ2LDefs.
From ProofKit.Reusable Require Import YO0c.
From NativeWorld.Exp Require DrvKSound DrvKSoundW DrvLRSoundW DrvJ2Sound.
From Skel Require Import SkCut.
From NativeWorld.Lib.Reusable Require YN0d.
From NativeWorld.Lib.Reusable Require Import YL1a YL1b.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.Exp Require Import DrvPost DrvLRRel LeafSite.
From NativeWorld.Exp Require DrvFSound DrvFRel.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG FnSiteF FnRules FnSiteA.
From Exp Require Bal7a.
(* FnRulesA (2026-11-13, site-alloc job): the call-rule interface of FnRules extended for rules that ALLOCATE.
   An allocating rule needs, at the call, what the table already holds at a call boundary but srule_ok did not pass
   on: the resource invariant RK before the call, the room bounds of the table (rctx: the six numeric premises of
   vnull_zero_table4, including room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N), the live ghost count bounded by Mg, and the
   request size bounded by N.  From these the kit's RK_malloc gives both the grant (ok04 mgrant (malloc n A)) that
   the contract's room precondition asks for and RK after the call.  The interface records the request (r2_req:
   None = no allocation) so the table can check n <= N; the ghost heap after the call may depend on the atom counter
   (the new block's atom is k + 4).
     srule2, srule2_ok   the interface; the RK transfer is given to the continuation under the table's room bounds
     lift / lift_ok      every srule (FnRules) is an srule2 without a request: gsite / gsiteF rules carry over
     rule_A / rule_A_ok  the generic allocating rule FnSiteA.gsiteA as an srule2 *)
Record srule2 := MkRule2 {
  r2_pc : Z;
  r2_check : sstate -> list (nat * sv) -> Z -> nat -> bool;
  r2_state : sstate -> Z -> nat -> sstate;
  r2_gs : sstate -> nat -> list (nat * sv) -> list (nat * sv);
  r2_k : nat -> nat;
  r2_req : sstate -> option Z }.
Definition req_ok (o : option Z) (N : Z) : Prop := match o with None => True | Some n => 0 <= n <= N end.
Definition req_okb (o : option Z) (N : Z) : bool := match o with None => true | Some n => (0 <=? n) && (n <=? N) end.
Lemma req_okb_ok : forall o N, req_okb o N = true -> req_ok o N.
Proof. intros [n|] N H; cbn in *; [apply andb_true_iff in H as [H1 H2]; apply Z.leb_le in H1; apply Z.leb_le in H2; lia | exact I]. Qed.
(* the room bounds of a table (the numeric premises of FnTable4.vnull_zero_table4 / DrvBRes.RK_malloc) *)
Definition rctx (hmax Lm sb : Z) (Ub Mg : nat) (N : Z) : Prop :=
  2 ^ 20 <= Lm /\ page_round (N + IB + UNIT) <= Lm /\ 0 <= sb /\ hmax < 101 * (2 ^ (sb + 1) - 2 - sb) /\
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax /\ room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N.

Definition lift (R : srule) : srule2 :=
  MkRule2 (sr_pc R) (sr_check R) (sr_state R) (fun ss _ gs => sr_gs R ss gs) (sr_k R) (fun _ => None).
Definition rule_A (stk PC : Z) (N : asite) : srule2 :=
  MkRule2 PC (fun ss gs ra k => gsiteA_check unit (S_stk stk) PC N ss gs ra (sp_off ss) k)
             (fun ss ra k => gsiteA_state unit (S_stk stk) N ss ra (sp_off ss) k)
             (fun ss k gs => gsiteA_gs N ss k gs) (fun k => (k + KSTEP)%nat) (fun ss => Some (as_n N ss)).

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.

Definition srule2_ok (R : srule2) : Prop :=
  (forall k, (k <= r2_k R k)%nat) /\
  forall E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  r2_check R ss gs ra k = true ->
  rctx hmax Lm sb Ub Mg N -> RK hmax Lm Ub A (length gs) -> (length gs <= Mg)%nat -> req_ok (r2_req R ss) N ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (r2_state R ss ra k) ms' md' L' A' (gbx E' (r2_gs R ss k gs)) (r2_k R k) ->
     RK hmax Lm Ub A' (length (r2_gs R ss k gs)) ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.

Theorem lift_ok : forall R, srule_ok API R -> srule2_ok (lift R).
Proof.
intros R (Hmono & Hrule). split; [exact Hmono|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg N HI Hck _ HRK _ _ HK.
cbn [lift r2_check r2_state r2_gs r2_k] in Hck, HK.
apply (Hrule E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T HI Hck).
intros E' ms' md' L' A' HA HI' HT. exact (HK E' ms' md' L' A' HA HI' (HT hmax Lm Ub HRK)).
Qed.

Theorem rule_A_ok : forall Args (S : scontract Args) PC (N : asite),
  (forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN))) ->
  s_holds API S PC -> 0 <= sc_stk S ->
  (forall E0 mem0 md0 L0 A0 gb0 STK, as_ok API E0 mem0 md0 L0 A0 gb0 STK Args S PC N) ->
  srule2_ok (rule_A (sc_stk S) PC N).
Proof.
intros Args S PC N TABS SH STK0 NOK. split; [intros k; cbn [rule_A r2_k]; lia|].
intros E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A gs k ra T hmax Lm sb Ub Mg Nr HI Hck
  (HLm & HLN & Hsb & Hsbh & Hhm & ROOMK) HRK Hg Hreq HK.
cbn [rule_A r2_check r2_state r2_gs r2_k r2_req req_ok] in Hck, HK, Hreq.
destruct (RK_malloc hmax Lm sb Nr Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK A (length gs) (as_n N ss) HRK Hg Hreq) as (Hok & HRKn).
apply (gsiteA API AX E0 mem0 md0 L0 A0 gb0 STK TABS Args S PC SH STK0 N (NOK E0 mem0 md0 L0 A0 gb0 STK)
  E ss ms md L A gs k ra (sp_off ss) T HI Hck Hok).
intros E' ms' md' L' A' HA HI' (tr & q & Hcp & HW' & Hsplit).
apply (HK E' ms' md' L' A' HA HI'). unfold gsiteA_gs. cbn [length].
exact (HRKn tr q A' Hcp HW' Hsplit).
Qed.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
