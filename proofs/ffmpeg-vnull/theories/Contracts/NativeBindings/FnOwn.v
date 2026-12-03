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
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YI5c.
Require NativeWorld.Lib.Reusable.YL0g.
Require NativeWorld.Lib.Reusable.YL0i.
Require NativeWorld.Lib.Reusable.YL0o.
Require NativeWorld.Lib.Reusable.YL0s.
Require NativeWorld.Lib.Reusable.YN0d.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HL := (@NativeWorld.Lib.Reusable.YN0l.HL native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation hsame := (@NativeWorld.FnPc.FnForm2.hsame native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
Import ListNotations.
Open Scope Z_scope.
From NativeWorld.FnPc Require Import FnAvFreep FnForm FnAvFreep2 FnForm2.
From Stdlib Require Import Permutation.
(* FnOwn (2026-11-13, form-v3 job): OWNERSHIP BLOCK LISTS over the kit's ghost heap (gap G-2).
   Modelled on the repository's cJSON parse invariant over explicit block lists (CJ_parse_main.v: parse_inv .. LB [] LR,
   with perm_in_head / lh_nodup): an object's blocks are a named list O; "O is part of the live-block list" is
   Permutation (user_blocks A) (O ++ R) for some rest R; a contract's postcondition says what happened to O
     own_post OSame        O still live, same addresses, contents unchanged outside the footprint
     own_post OFreed       the live list is now exactly the rest R
     own_post (ORepl P)    the live list is now O' ++ R for a list O' of FRESH blocks with P O'
   and, for every contract, others_same O fp: EVERY OTHER live block is still live at the same address with the same
   size and the same contents outside fp.  keeps / keeps_trans / others_keeps are what a caller uses to conclude that
   its own objects survived a call (G-2).  The lemmas of section "from the existing frames" derive these clauses from
   the frames the proved contracts already have (hsame; hframe + heap_steps), so no contract proof is redone. *)

Definition blist : Type := list (sptr * Z).
(* "operating-system state unchanged": a copy of cJSON's Lib/SCPS.vm_only (also NamedVm.vm_only, same text): a call
   changes only memory and the VM map, not open files, I/O, file system, process part, limits or time *)
Definition vm_only (mo mo' : Model) : Prop :=
  m_fd mo' = m_fd mo /\ m_io mo' = m_io mo /\ m_fsys mo' = m_fsys mo /\ m_proc mo' = m_proc mo /\
  m_lim mo' = m_lim mo /\ m_time mo' = m_time mo.
Lemma vm_only_refl : forall mo, vm_only mo mo.
Proof. intros; repeat split; reflexivity. Qed.
Lemma vm_only_vmmaps : forall vm mo, vm_only mo (with_vmmaps vm mo).
Proof. intros; repeat split; reflexivity. Qed.
Lemma vm_only_vmmaps2 : forall vm vm' mo, vm_only (with_vmmaps vm mo) (with_vmmaps vm' mo).
Proof. intros; repeat split; reflexivity. Qed.

Section o. Context {rc : RunCeil}.
(* ---------- the clauses ---------- *)
Definition own_live (O : blist) (h : hstate) : Prop := exists R, Permutation (user_blocks (h_A h)) (O ++ R).
Definition cont_same (fp : Z -> Prop) (h h' : hstate) (p : sptr) (n : Z) : Prop :=
  forall i, 0 <= i < n -> 0 <= ptr_addr (h_L h) p + i < 2 ^ 64 -> ~ fp (ptr_addr (h_L h) p + i) ->
    mbyte zsegs (h_mem h') (ptr_addr (h_L h) p + i) = mbyte zsegs (h_mem h) (ptr_addr (h_L h) p + i).
(* one block survives: still live, same address (so same size: the pair is the same), contents kept outside fp *)
Definition blk_kept (fp : Z -> Prop) (h h' : hstate) (p : sptr) (n : Z) : Prop :=
  In (p, n) (user_blocks (h_A h')) /\ ptr_addr (h_L h') p = ptr_addr (h_L h) p /\ cont_same fp h h' p n.
Definition others_same (O : blist) (fp : Z -> Prop) (h h' : hstate) : Prop :=
  forall p n, In (p, n) (user_blocks (h_A h)) -> ~ In (p, n) O -> blk_kept fp h h' p n.
Definition keeps (Oc : blist) (fp : Z -> Prop) (h h' : hstate) : Prop :=
  forall p n, In (p, n) Oc -> blk_kept fp h h' p n.
Inductive own_eff := OSame | OFreed | ORepl (P : blist -> Prop).
Definition fresh (O' : blist) (h : hstate) : Prop := forall b, In b O' -> ~ In b (user_blocks (h_A h)).
Definition own_post (e : own_eff) (O : blist) (fp : Z -> Prop) (h h' : hstate) : Prop :=
  match e with
  | OSame => keeps O fp h h'
  | OFreed => exists R, Permutation (user_blocks (h_A h)) (O ++ R) /\ Permutation (user_blocks (h_A h')) R
  | ORepl P => exists R O', P O' /\ fresh O' h /\
      Permutation (user_blocks (h_A h)) (O ++ R) /\ Permutation (user_blocks (h_A h')) (O' ++ R)
  end.

(* ---------- list lemmas (cJSON's perm_in_head / lh_nodup, for lists) ---------- *)
Lemma perm_of_incl : forall (O l : blist), List.NoDup l -> List.NoDup O -> incl O l -> exists R, Permutation l (O ++ R).
Proof.
induction O as [|x O IH]; intros l Hl HO Hi.
- exists l. reflexivity.
- assert (Hx : In x l) by (apply Hi; left; reflexivity).
  destruct (in_split x l Hx) as (l1 & l2 & ->).
  inversion HO as [|? ? HxO HO']; subst.
  assert (Hl' : List.NoDup (l1 ++ l2)) by exact (NoDup_remove_1 l1 l2 x Hl).
  assert (Hi' : incl O (l1 ++ l2)).
  { intros y Hy. assert (Hy' : In y (l1 ++ x :: l2)) by (apply Hi; right; exact Hy).
    apply in_app_or in Hy'. apply in_or_app. destruct Hy' as [H|[H|H]]; [left; exact H | subst; contradiction | right; exact H]. }
  destruct (IH (l1 ++ l2) Hl' HO' Hi') as (R & HR). exists R.
  eapply perm_trans; [exact (Permutation_sym (Permutation_middle l1 l2 x))|]. cbn [app]. apply perm_skip. exact HR.
Qed.
Lemma nodup_blocks : forall A, WF A -> List.NoDup (user_blocks A).
Proof. intros A HW. exact (NoDup_map_inv fst _ (user_block_ptrs_NoDup A HW)). Qed.
Lemma own_live_of_incl : forall O h, WF (h_A h) -> List.NoDup O -> incl O (user_blocks (h_A h)) -> own_live O h.
Proof. intros O h HW HO Hi. exact (perm_of_incl O _ (nodup_blocks _ HW) HO Hi). Qed.
Lemma own_live_incl : forall O h, own_live O h -> incl O (user_blocks (h_A h)).
Proof. intros O h (R & HR) b Hb. apply (Permutation_in _ (Permutation_sym HR)). apply in_or_app. left. exact Hb. Qed.
Lemma own_live_nil : forall h, own_live [] h.
Proof. intros h. exists (user_blocks (h_A h)). reflexivity. Qed.
Lemma own_live_one : forall p n h, In (p, n) (user_blocks (h_A h)) -> own_live [(p, n)] h.
Proof.
intros p n h Hin. destruct (in_split _ _ Hin) as (l1 & l2 & E). exists (l1 ++ l2). rewrite E.
exact (Permutation_sym (Permutation_middle l1 l2 (p, n))).
Qed.

(* ---------- what a caller uses ---------- *)
(* a caller's object Oc, disjoint from the callee's list O, survives the call *)
Theorem others_keeps : forall Oc O fp h h', incl Oc (user_blocks (h_A h)) -> (forall b, In b Oc -> ~ In b O) ->
  others_same O fp h h' -> keeps Oc fp h h'.
Proof. intros Oc O fp h h' Hi Hd Ho p n Hin. exact (Ho p n (Hi _ Hin) (Hd _ Hin)). Qed.
(* two calls in a row *)
Theorem keeps_trans : forall Oc fp1 fp2 h h1 h2, keeps Oc fp1 h h1 -> keeps Oc fp2 h1 h2 ->
  keeps Oc (fun x => fp1 x \/ fp2 x) h h2.
Proof.
intros Oc fp1 fp2 h h1 h2 K1 K2 p n Hin.
destruct (K1 p n Hin) as (I1 & A1 & C1). destruct (K2 p n Hin) as (I2 & A2 & C2).
split; [exact I2|]. split; [congruence|].
intros i Hi Hr Hfp. rewrite <- A1 in Hr, Hfp |- *.
rewrite (C2 i Hi Hr (fun H => Hfp (or_intror H))). rewrite A1 in Hr, Hfp |- *.
exact (C1 i Hi Hr (fun H => Hfp (or_introl H))).
Qed.
Lemma keeps_mono : forall Oc fp fp' h h', (forall x, fp x -> fp' x) -> keeps Oc fp h h' -> keeps Oc fp' h h'.
Proof.
intros Oc fp fp' h h' Hf K p n Hin. destruct (K p n Hin) as (I & Ad & C). split; [exact I|]. split; [exact Ad|].
intros i Hi Hr Hn. exact (C i Hi Hr (fun H => Hn (Hf _ H))).
Qed.
(* a kept object is still an object: its list is still part of the live list (needs WF after the call) *)
Theorem keeps_own_live : forall Oc fp h h', WF (h_A h') -> List.NoDup Oc -> keeps Oc fp h h' -> own_live Oc h'.
Proof. intros Oc fp h h' HW HN K. apply (own_live_of_incl Oc h' HW HN). intros [p n] Hin. exact (proj1 (K p n Hin)). Qed.
(* others_same composes: what is outside both lists survives both calls *)
Theorem others_trans : forall O1 O2 fp1 fp2 h h1 h2, others_same O1 fp1 h h1 -> others_same O2 fp2 h1 h2 ->
  others_same (O1 ++ O2) (fun x => fp1 x \/ fp2 x) h h2.
Proof.
intros O1 O2 fp1 fp2 h h1 h2 H1 H2 p n Hin Hn.
assert (Hn1 : ~ In (p, n) O1) by (intro H; apply Hn; apply in_or_app; left; exact H).
assert (Hn2 : ~ In (p, n) O2) by (intro H; apply Hn; apply in_or_app; right; exact H).
destruct (H1 p n Hin Hn1) as (I1 & A1 & C1).
destruct (H2 p n I1 Hn2) as (I2 & A2 & C2).
split; [exact I2|]. split; [congruence|].
intros i Hi Hr Hfp. rewrite <- A1 in Hr, Hfp |- *.
rewrite (C2 i Hi Hr (fun H => Hfp (or_intror H))). rewrite A1 in Hr, Hfp |- *.
exact (C1 i Hi Hr (fun H => Hfp (or_introl H))).
Qed.

(* ---------- from the existing frames ---------- *)
Lemma hsame_others : forall fp h h', hsame fp h h' -> others_same [] fp h h'.
Proof.
intros fp h h' (HL & HA & _ & HM) p n Hin _. unfold blk_kept, cont_same. rewrite HA, HL. split; [exact Hin|]. split; [reflexivity|].
intros i Hi Hr Hfp. exact (proj1 (HM _ Hr Hfp)).
Qed.
Lemma hsame_own_same : forall O fp h h', hsame fp h h' -> incl O (user_blocks (h_A h)) -> own_post OSame O fp h h'.
Proof.
intros O fp h h' Hs Hi p n Hin. exact (hsame_others fp h h' Hs p n (Hi _ Hin) (fun H => H)).
Qed.
Lemma hframe_kept : forall fp X h h' p n, hframe fp X h h' -> In (p, n) (user_blocks (h_A h)) ->
  In (p, n) (user_blocks (h_A h')) -> blk_kept fp h h' p n.
Proof.
intros fp X h h' p n (_ & _ & _ & HA & _ & _ & HC) I I'. split; [exact I'|]. split; [exact (HA p n I I')|].
intros i Hi _ Hfp. exact (HC p n i I I' Hi Hfp).
Qed.
(* one free: the freed block is the callee's list, everything else is kept *)
Theorem free_own : forall fp X h h' pq n, hframe fp X h h' -> heap_steps [HFree pq n] (h_A h) (h_A h') ->
  own_live [(pq, n)] h /\ own_post OFreed [(pq, n)] fp h h' /\ others_same [(pq, n)] fp h h'.
Proof.
intros fp X h h' pq n Hf Hs. cbn [heap_steps] in Hs.
destruct Hs as (tr & A1 & Hin & _ & _ & (l1 & l2 & E1 & E2) & Heq).
split; [exact (own_live_one pq n h Hin)|]. split.
- exists (l1 ++ l2). split; [rewrite E1; exact (Permutation_sym (Permutation_middle l1 l2 (pq, n))) | rewrite Heq, E2; reflexivity].
- intros p m Hpm Hn. apply (hframe_kept fp X h h' p m Hf Hpm).
  rewrite Heq, E2. rewrite E1 in Hpm. apply in_app_or in Hpm. apply in_or_app.
  destruct Hpm as [H|[H|H]]; [left; exact H | exfalso; apply Hn; left; exact H | right; exact H].
Qed.
(* one allocation: the callee's list at entry is empty and is replaced by one fresh block of the requested size *)
Theorem alloc_own : forall fp X h h' q n, hframe fp X h h' -> heap_steps [HAlloc q n] (h_A h) (h_A h') ->
  own_post (ORepl (fun O' => exists q', O' = [(q', n)])) [] fp h h' /\ others_same [] fp h h'.
Proof.
intros fp X h h' q n Hf Hs. pose proof Hf as (HW' & _). cbn [heap_steps] in Hs.
destruct Hs as (tr & A1 & _ & _ & _ & (l1 & l2 & E1 & E2) & Heq). rewrite Heq in HW'.
split.
- exists (l1 ++ l2), [(q, n)]. split; [exists q; reflexivity|]. split.
  + intros b [<-|[]] Hb. rewrite E2 in Hb.
    pose proof (nodup_blocks _ HW') as ND. rewrite E1 in ND. exact (NoDup_remove_2 l1 l2 (q, n) ND Hb).
  + split; [rewrite E2; reflexivity | rewrite Heq, E1; exact (Permutation_sym (Permutation_middle l1 l2 (q, n)))].
- intros p m Hpm _. apply (hframe_kept fp X h h' p m Hf Hpm).
  rewrite Heq, E1. rewrite E2 in Hpm. apply in_app_or in Hpm. apply in_or_app.
  destruct Hpm as [H|H]; [left; exact H | right; right; exact H].
Qed.
End o.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
