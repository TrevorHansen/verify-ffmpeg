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
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnSite.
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
Local Notation HA1 := (@NativeWorld.Lib.Reusable.YN1f.HA1 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r := (@NativeWorld.Exp.LeafRel.errno_r native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation errno_v := (@NativeWorld.Exp.LeafRel.errno_v native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_holds_use := (@NativeWorld.FnPc.FnForm.fc_holds_use native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation gblkL_ok := (@NativeWorld.Exp.DrvLRRel.gblkL_ok native_image_ctx) (only parsing).
Local Notation in_blkL_range := (@NativeWorld.Exp.DrvLRRel.in_blkL_range native_image_ctx) (only parsing).
Local Notation present_writable := (@NativeWorld.Lib.Reusable.YN1y.present_writable native_image_ctx) (only parsing).
Local Notation protL_range := (@NativeWorld.Exp.DrvLRRel.protL_range native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2.
(* FnSiteG (2026-11-13, site-rules job): the GENERIC call rule for summary contracts, class N ("heap-neutral").
   gsite: for ANY summary contract S (FnForm2.scontract) with  s_holds S PC  and any site adapter N with ns_ok N,
   at a symbolic state at PC that passes the computation gsite_check, every continuation realized from the return
   pattern gsite_state (pc = ra, caller-saved registers fresh atoms, a0 the adapter's result term if it names one,
   memory = the adapter's pattern with the callee's stack area cut out, facts and ghost heap unchanged) is realized
   here.  Nothing of the callee's code is used.
   The adapter (nsite, ns_ok) is the per-contract link between the symbolic state and the contract's Props: a
   computable check ns_chk, the memory pattern ns_mem the caller sees after the call, the result term ns_res, and
   ONE lemma (ns_ok, proved per contract, no hypothesis left in an instance) saying that the check yields a ghost
   argument (which includes the choice of the contract's case) meeting sc_pre, and that every return heap view of the contract keeps layout, allocator state and model
   and agrees outside the callee's stack area with a memory mem1 that fits ns_mem.
   Class covered: contracts whose return outcome, for the ghost argument the adapter picks, makes no allocator
   request (heap-neutral), has no exit outcome, and whose memory effect is a set of writes inside the caller's
   current write ranges (footprint), described as a symbolic memory pattern; scalar result optional.
   rel_wrL_v: the kit's rel_wrL with its frame premise at the level a summary gives (mbyte / writable_at; the kit's
   premise is equality of the memory function, which a heap view outside the stack area cannot give). *)

Definition CSNA : list reg := [1;5;6;7;11;12;13;14;15;16;17;28;29;30;31]%bv.
Definition g_upd (res : option sv) : list (reg * sv) := match res with Some v => [(10%bv, v)] | None => [] end.
Definition g_rl (res : option sv) : list reg := match res with Some _ => CSNA | None => caller_saved end.
(* memories that look the same at x through mbyte / writable_at *)
Definition vis_eq (m1 m2 : word -> option byte) (x : Z) : Prop :=
  mbyte zsegs m2 x = mbyte zsegs m1 x /\ (writable_at zsegs m1 x <-> writable_at zsegs m2 x).

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

Lemma rel_wrL_v : forall E E' rs rs' m m' md L A gb k k',
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E rs m md L A gb k -> MR L A m md -> HeapInv E L A gb k -> env_agree k E E' -> (k <= k')%nat ->
(forall a, 0 <= a < 2 ^ 64 -> ~ in_wrange E rs a -> ~ gblkL E gb a -> vis_eq m m' a) ->
(forall a, in_wrange E' rs' a -> in_wrange E rs a \/ gblkL E gb a) ->
(forall a, 0 <= a < 2 ^ 64 -> in_wrange E rs a -> ~ gblkL E gb a -> writable_at zsegs m a -> writable_at zsegs m' a) ->
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' rs' m' md L A gb k'.
Proof.
intros E E' rs rs' m m' md L A gb k k' HR HMR (HH1 & _ & _) HA Hkk UN Hw Hwr. unfold vis_eq in UN.
pose proof HR as (HM0 & HST & Hsp0 & Hk & HE & HMD & HEB & HGB & HP & HB & HS & HWR).
pose proof alloc_ceiling_val as ACV. pose proof ceil_v as CV. pose proof errno_v as EV. pose proof (bvu64 (ew E0 0)) as S64.
pose proof (fun a => gblkL_ok API AX E0 mem0 md0 L0 A0 gb0 STK 1 E rs m md L A gb k a HR HMR) as GOK.
split; [exact HM0|]. split; [exact HST|]. split; [exact Hsp0|]. split; [lia|].
split.
{ destruct HE as [HE1 HE2]. destruct HA as [HA1 HA2]. split; [| congruence].
  intros n Hn. rewrite (HA1 n ltac:(lia)). exact (HE1 n Hn). }
split; [exact HMD|]. split; [exact HEB|].
split.
{ intros a s Hin. destruct (HGB a s Hin) as (p & Hp & Hpa & Hpk). exists p. split; [exact Hp|]. split; [|exact Hpk].
  rewrite (proj1 HA a (proj1 (HH1 a s Hin))). exact Hpa. }
split.
{ intros a Ha. destruct (HP a Ha) as [H1 H2].
  assert (Hn1 : ~ in_wrange E rs a) by (intros X; exact (proj1 (HWR a X) Ha)).
  assert (Hn2 : ~ gblkL E gb a) by (intros X; exact (proj1 (GOK a X) Ha)).
  destruct (UN a (protL_range E0 gb0 STK a Ha) Hn1 Hn2) as [F1 F2]. rewrite F1. split; [exact H1|]. rewrite H2. exact F2. }
split.
{ intros a Ha. pose proof (in_blkL_range API AX E0 mem0 md0 L0 A0 gb0 STK 1 E rs m md L A gb k a HR Ha) as (Hr & _).
  assert (Hn1 : ~ in_wrange E rs a) by (intros X; exact (proj2 (HWR a X) Ha)).
  assert (Hn2 : ~ gblkL E gb a) by (intros X; exact (proj1 (proj2 (GOK a X)) Ha)).
  destruct (UN a ltac:(lia) Hn1 Hn2) as [F1 _]. rewrite F1. exact (HB a Ha). }
split.
{ intros a Ha.
  assert (Hr : 0 <= a < 2 ^ 64) by (destruct Ha as [Ha|Ha]; unfold NativeWorld.Exp.LeafRel.errno_r in Ha; lia).
  assert (Hng : ~ gblkL E gb a).
  { intros X. destruct (GOK a X) as (_ & _ & Hlo & Hni).
    destruct Ha as [Ha|Ha]; [lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img a Ha)))]. }
  destruct (YL01.in_wrange_dec E rs a) as [Hw0|Hn0].
  - exact (Hwr a Hr Hw0 Hng (HS a Ha)).
  - apply (proj2 (UN a Hr Hn0 Hng)). exact (HS a Ha). }
intros a Ha. destruct (Hw a Ha) as [X|X]; [exact (HWR a X)|].
destruct (GOK a X) as (G1 & G2 & _). exact (conj G1 G2).
Qed.

Section rule.
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Hypothesis SH : s_holds API S PC.
Hypothesis STK0 : 0 <= sc_stk S.

(* the site adapter of a contract *)
Record nsite := NS {
  ns_chk : sstate -> list (nat * sv) -> nat -> bool;   (* the contract-specific part of the site check *)
  ns_mem : sstate -> smem;                              (* the memory pattern the caller sees after the call *)
  ns_res : sstate -> option sv }.                       (* the result a0, if the contract determines it *)
Definition ns_ok (N : nsite) : Prop :=
  forall E ss ms md L A gs k sp,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  ss_pc ss = PC ->
  call_pre_k B MR (sc_stk S) L A (ms_regs ms) (ms_mem ms) md ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  ns_chk N ss gs k = true ->
  exists (a : Args) (mem1 : word -> option byte),
    arg_regs (ms_regs ms) (sc_a S a) /\
    (forall x, sc_fp S (HS L A (ms_mem ms) md) a x -> ~ scratch_k B (sc_stk S) (ms_regs ms) x) /\
    sc_pre S (HS L A (ms_mem ms) md) a /\
    mem_ok zsegs E mem1 (ns_mem N ss) /\ wdom (ns_mem N ss) (ss_mem ss) /\
    (forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E (ss_mem ss) x -> vis_eq (ms_mem ms) mem1 x) /\
    (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs (ms_mem ms) x -> writable_at zsegs mem1 x) /\
    (forall h' r, sc_ret S (HS L A (ms_mem ms) md) a h' r ->
       h_L h' = L /\ h_A h' = A /\ h_md h' = md /\
       (forall x, 0 <= x < 2 ^ 64 -> ~ scratch_k B (sc_stk S) (ms_regs ms) x -> vis_eq mem1 (h_mem h') x) /\
       match ns_res N ss with Some v => Z_to_bv 64 r = sv_denot E v | None => True end) /\
    (forall h' xpc, ~ sc_exit S (HS L A (ms_mem ms) md) a h' xpc).

Variable N : nsite.
Hypothesis NOK : ns_ok N.

(* the generic part of the site check and the return pattern *)
Definition g_l1 (ss : sstate) (sp : Z) : list (nat * YP09.region) := precall DKEEP sp (sc_stk S) (ns_mem N ss).
Definition gsite_check (ss : sstate) (gs : list (nat * sv)) (ra sp : Z) (k : nat) : bool :=
  (ss_pc ss =? PC) && match ss_resv ss with None => true | Some _ => false end &&
  sv_eqb (sr_get (ss_regs ss) 1) (SLit ra) && call_pre_check_k B (sc_stk S) ss sp &&
  ss_atoms_lt k ss && regs_atoms_lt k (ss_fregs ss) && gs_atoms_lt k gs &&
  keep_check (B_nohw B) DKEEP &&
  relayout_ok zsegs (ns_mem N ss) (g_l1 ss sp) && mem_atoms_lt k (map snd (g_l1 ss sp)) &&
  call_frame_check (ss_facts ss) sp (sc_stk S) DKEEP [(errno_addr B, errno_addr B + 4)] (gbL (ss_facts ss) gs) (map snd (g_l1 ss sp)) &&
  match ns_res N ss with Some v => sv_atoms_lt k v | None => true end &&
  ns_chk N ss gs k.
Definition gsite_state (ss : sstate) (ra sp : Z) (k : nat) : sstate :=
  mkSST ra (sr_sets (ss_regs ss) (g_upd (ns_res N ss) ++ junk_upd k (g_rl (ns_res N ss)))) (ss_fregs ss)
        (map snd (g_l1 ss sp)) None (ss_facts ss).

Theorem gsite : forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsite_check ss gs ra sp k = true ->
  (forall E' ms', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsite_state ss ra sp k) ms' md L A (gbx E' gs) (k + KSTEP) ->
     realizes zsegs (mkCfg ms' md) T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E ss ms md L A gs k ra sp T HI Hck HK.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
unfold gsite_check in Hck. repeat rewrite andb_true_iff in Hck.
destruct Hck as ((((((((((((Hpc & Hrv) & Hra) & Hcpk) & Hat) & Hfat) & Hga) & Hkc) & Hrl) & Hma) & Hcf0) & Hresat) & Hns).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
pose proof (call_frame_check_mono _ _ (gbL_le E _ gs HG) _ _ _ _ _ _ Hcf0) as Hcf.
pose proof (st_okF_mkst zsegs E ss ms HS Hrv') as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl.
set (stk := sc_stk S) in *.
destruct (@call_pre_intro_k (fp_of ms) rc B MR stk STK0 E ss ms L A md sp HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
assert (G1 : getr regs 1%bv = Z_to_bv 64 ra).
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
(* the callee's stack area and errno lie in the state's write ranges *)
assert (SCRW : forall a, scratch_k B stk regs a -> in_wrange E (ss_mem ss) a).
{ intros a Ha. pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as (((((_ & _) & _) & _) & Hst) & Her).
  unfold scratch_k, spZ in Ha. fold regs in Hsp. rewrite Hsp in Ha. destruct Ha as [Ha|Ha].
  - apply existsb_exists in Hst as (r & Hin & Hc). repeat rewrite andb_true_iff in Hc. destruct Hc as ((Hb & H1) & H2).
    apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
    apply (frame_wr E0 E _ r (sp - stk) sp a Hin Hb H1 H2). lia.
  - apply existsb_exists in Her as (r & Hin & Hc). repeat rewrite andb_true_iff in Hc. destruct Hc as ((Hb & H1) & H2).
    apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
    exists r. split; [exact Hin|]. rewrite Hb. cbn [base_val]. lia. }
(* the adapter: the ghost argument and the visible memory *)
assert (Hsp2 : sr_get (ss_regs ss) 2 = SOff 0 sp).
{ pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as ((((((Hc & _) & _) & _) & _) & _) & _). exact (sv_eqb_eq _ _ Hc). }
destruct (NOK E ss ms md L A gs k sp HI Hpc Hcpre Hsp2 Hsp Hns) as (a & mem1 & Harg & Hfp & Hpre & HM1 & Hdom & Hv1 & Hw1 & Hretv & Hnox).
fold regs mem in Harg, Hfp, Hpre, Hv1, Hw1, Hretv, Hnox.
set (s := FS (fp_of ms) L A regs mem md).
assert (Hfpre : NativeWorld.FnPc.FnForm.fc_pre (to_fc API S) s a).
{ unfold NativeWorld.FnPc.FnForm2.to_fc, NativeWorld.FnPc.FnForm.fc_pre, NativeWorld.FnPc.FnForm2.abi_pre, s, hs. cbn [s_fx s_L s_A s_regs s_mem s_md].
  split; [split; [exact Hfrm|]; split; [exact Harg | exact Hcpre]|]. split; [exact Hfp | exact Hpre]. }
rewrite Hshape. fold regs mem.
change (mkCfg (mkst regs (Z_to_bv 64 PC) mem (seg_rom zsegs)) md) with (f_entry PC s).
apply (fc_holds_use (to_fc API S) PC s a T SH Hfpre).
2:{ intros s' xpc Hx. exfalso. unfold NativeWorld.FnPc.FnForm2.to_fc, fc_exit, s, hs in Hx. cbn [s_fx s_L s_A s_regs s_mem s_md] in Hx.
    destruct Hx as (_ & h' & _ & Hx). exact (Hnox h' xpc Hx). }
intros [fx' L' A' regs' mem' md'] Hret. unfold NativeWorld.FnPc.FnForm2.to_fc, fc_ret, s, hs in Hret.
cbn [s_fx s_L s_A s_regs s_mem s_md] in Hret.
destruct Hret as (((Hfk & Hfz) & Hpres & HMR') & Hscrw & h' & (HhL & HhA & Hhmd & Hoff) & Hsret).
cbn [s_fx s_L s_A s_regs s_mem s_md] in Hfk, Hfz, Hpres, HMR', Hscrw, HhL, HhA, Hhmd, Hoff.
destruct (Hretv h' _ Hsret) as (EL & EA & Emd & Hv2 & Hres).
assert (XL : L' = L) by congruence. assert (XA : A' = A) by congruence. assert (Xmd : md' = md) by congruence. clear HhL HhA Hhmd EL EA Emd. subst L' A' md'.
unfold NativeWorld.FnPc.FnForm.f_at, s. cbn [s_fx s_L s_A s_regs s_mem s_md]. rewrite G1.
(* the returned memory agrees with mem1 outside the stack area *)
assert (AG : forall x, 0 <= x < 2 ^ 64 -> ~ scratch_k B stk regs x -> vis_eq mem1 mem' x).
{ intros x Hx Hn. destruct (Hv2 x Hx Hn) as [P1 P2]. destruct (Hoff x Hx Hn) as [Q1 Q2]. unfold vis_eq.
  rewrite <- Q1, P1. split; [reflexivity|]. rewrite P2. exact Q2. }
assert (SPE : spZ regs = bv_unsigned (ew E 0) + sp) by exact Hsp.
assert (NSC : forall x, ~ (bv_unsigned (ew E 0) + sp - stk <= x < bv_unsigned (ew E 0) + sp) ->
  ~ (errno_addr B <= x < errno_addr B + 4) -> ~ scratch_k B stk regs x).
{ intros x N1 N2 [N3|N3]; [rewrite SPE in N3; exact (N1 N3) | exact (N2 N3)]. }
pose proof HH as (HH1 & HND & HDA).
assert (HMc : mem_ok zsegs E mem' (map snd (g_l1 ss sp))).
{ apply (mem_ok_call_frame zsegs (ss_facts ss) sp stk DKEEP [(errno_addr B, errno_addr B + 4)] (gbx E gs) E mem1 mem').
  - intros x Hx1 Hx2 Hx3. destruct (AG x ltac:(lia) (NSC x Hx3 ltac:(lia))) as [P1 P2]. split; [exact P1 | exact (proj1 P2)].
  - intros x Hx. apply Hscrw. left. rewrite SPE. exact Hx.
  - intros x Hx. destruct (keep_check_nohw_sound B DKEEP x Hkc Hx) as (Himg & Hlow & _ & _ & Herrno).
    fold regs in Hsplo.
    destruct (AG x ltac:(lia) (NSC x ltac:(unfold spZ in SPE; lia) Herrno)) as [P1 P2]. split; [exact P1 | exact (proj1 P2)].
  - intros x Hx. destruct (in_ivl_In _ x Hx) as (q & Hq & Hxq). destruct Hq as [<-|[]]. cbn [fst snd] in Hxq.
    apply Hscrw. right. exact Hxq.
  - intros n sz i Hin Hi. destruct (HH1 n sz Hin) as (_ & _ & p & Hp & Hpa). rewrite <- Hpa.
    destruct (mr_blocks B MR LAWS L A mem md p sz i HMR Hp Hi) as (_ & Hlo & Hhi & _).
    pose proof (ax_blocks_img AX L A mem md p sz i HMR Hp Hi) as Hni.
    fold regs in Hsplo.
    assert (Hns' : ~ scratch_k B stk regs (ptr_addr L p + i)).
    { apply NSC; [unfold spZ in SPE; lia|]. intros He. exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img _ He))). }
    split; [exact (proj1 (AG (ptr_addr L p + i) ltac:(lia) Hns'))|].
    apply (present_writable B). exact (proj1 (mr_blocks B MR LAWS L A mem' md p sz i HMR' Hp Hi)).
  - exact HG.
  - exact HSA.
  - exact (mem_ok_relayout zsegs E mem1 _ _ HM1 Hrl).
  - exact Hcf. }
(* the registers *)
set (res := ns_res N ss) in *.
set (E' := havoc E k (map (getr regs') (g_rl res))).
assert (HA : env_agree k E E') by apply env_agree_havoc.
rewrite Hshape in HSl. fold regs mem in HSl.
assert (HSP : @st_ok zsegs (fp_of ms) E' (mkSS ra (sr_sets (ss_regs ss) (g_upd res ++ junk_upd k (g_rl res))) (map snd (g_l1 ss sp)) None (ss_facts ss))
  (@mkst (fp_of ms) regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs))).
{ unfold E'. destruct res as [v|]; cbn [g_upd g_rl].
  - apply (@st_ok_splice_havoc (fp_of ms) zsegs k E ss regs regs' _ ra mem mem' (map snd (g_l1 ss sp)) [(10%bv, v)] CSNA HSl Hat
      ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(cbn [forallb snd]; rewrite Hresat; reflexivity) Hma).
    + intros r Hr. destruct (reg_cases r) as (j & Hj & ->).
      do 32 (destruct j as [|j]; [first
        [ exfalso; vm_compute in Hr; discriminate Hr
        | lazymatch goal with |- getr _ (Z_to_bv 5 (Z.of_nat ?m)) = _ =>
            let z := eval vm_compute in (Z.of_nat m) in exact (Hpres z ltac:(unfold callee_saved; lia)) end
        | reflexivity ] |]). lia.
    + constructor; [|constructor]. cbn [fst snd]. split; [reflexivity|].
      rewrite <- Hres. rewrite Z_to_bv_bv_unsigned. reflexivity.
    + exact HMc.
  - apply (@st_ok_splice_havoc (fp_of ms) zsegs k E ss regs regs' _ ra mem mem' (map snd (g_l1 ss sp)) [] caller_saved HSl Hat
      ltac:(vm_compute; reflexivity) ltac:(vm_compute; reflexivity) ltac:(reflexivity) Hma).
    + intros r Hr. destruct (reg_cases r) as (j & Hj & ->).
      do 32 (destruct j as [|j]; [first
        [ exfalso; vm_compute in Hr; discriminate Hr
        | lazymatch goal with |- getr _ (Z_to_bv 5 (Z.of_nat ?m)) = _ =>
            let z := eval vm_compute in (Z.of_nat m) in exact (Hpres z ltac:(unfold callee_saved; lia)) end
        | reflexivity ] |]). lia.
    + constructor.
    + exact HMc. }
destruct HSP as (_ & _ & _ & _ & _ & _ & Hregs' & HM2 & HG2).
cbn [ms_regs ms_mem mkst ss_regs ss_mem ss_facts] in Hregs', HM2, HG2.
apply (HK E' (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) HA).
(* the relation to the harness entry *)
assert (HRel2 : RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' (map snd (g_l1 ss sp)) mem' md L A (gbx E gs) (k + KSTEP)).
{ apply (rel_wrL_v E E' (ss_mem ss) (map snd (g_l1 ss sp)) mem mem' md L A (gbx E gs) k (k + KSTEP) HRel HMR HH HA (Nat.le_add_r k KSTEP)).
  - intros x Hx Hnw _.
    assert (Hn : ~ scratch_k B stk regs x) by (intros X; exact (Hnw (SCRW x X))).
    destruct (Hv1 x Hx Hnw) as [P1 P2]. destruct (AG x Hx Hn) as [Q1 Q2]. unfold vis_eq.
    rewrite Q1, P1. split; [reflexivity|]. rewrite P2. exact Q2.
  - intros x Hx. left. apply (in_wrange_dom E (ns_mem N ss)); [exact Hdom|].
    apply (in_wrange_dom E (map snd (g_l1 ss sp))); [apply wdom_skel, precall_skel|].
    exact (in_wrange_agree k E E' _ x HA Hma Hx).
  - intros x Hx Hwx _ Hwm.
    destruct (NativeWorld.Exp.DrvFRel.rng_dec (spZ regs - stk) (spZ regs) x) as [Y1|Y1]; [exact (Hscrw x (or_introl Y1))|].
    destruct (NativeWorld.Exp.DrvFRel.rng_dec (errno_addr B) (errno_addr B + 4) x) as [Y2|Y2]; [exact (Hscrw x (or_intror Y2))|].
    assert (Hn : ~ scratch_k B stk regs x) by (intros [Y|Y]; [exact (Y1 Y) | exact (Y2 Y)]).
    apply (proj2 (AG x Hx Hn)). exact (Hw1 x Hx Hwm). }
rewrite (gbx_agree k E E' gs HA Hga).
split; [split; [|exact Hid]|].
- split.
  { unfold st_okF, gsite_state; cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts ms_fregs ms_pc_val ms_svc_pending ms_resv
      ms_fcsr ms_rom ms_regs ms_mem mkst resv_denot].
    split.
    { intros r. rewrite Hfz. exact (fregs_ok_agree k E E' _ _ HA Hfat (st_okF_fregs_ok zsegs E ss ms HS) r). }
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfk|].
    split; [reflexivity|]. split; [exact Hregs'|]. split; [exact HM2 | exact HG2]. }
  split; [exact (stack_anchored_agree_ss k E E' ss HA Hat HSA)|]. split; [exact HMR'|].
  split; [exact HW|]. split; [exact HB|].
  exact (NativeWorld.Exp.Drv5Lem.HeapInv_agree E E' L A (gbx E gs) k (k + KSTEP) HH HA ltac:(lia)).
- split; [exact HRel2|]. split; [exact (savok_agreeW E0 E E' k HSV HA HKL)|]. split; [lia|]. exact HCN.
Qed.
End rule.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
