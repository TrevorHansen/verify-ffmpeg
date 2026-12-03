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
Require NativeWorld.FnPc.FnBase.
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
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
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
(* FnForm: the extended function-contract form (2026-11-12, resource-contracts job).
   A contract is a record  fcontract Args  of three predicates over function states:
     fc_pre  s a          the precondition (arguments, footprint, stack room, allocator invariant, resource room);
     fc_ret  s a s'       the function has returned to the ra of its entry, in state s';
     fc_exit s a s' xpc   the function did not return: control is at the entry xpc of a no-return function
                          (abort, exit, the harness's error()) in state s'.
   fc_holds C pc: from the entry pc, in every state meeting fc_pre, the kit's continuation form SR holds with the
   disjunction of the two outcome classes.  SR quantifies over the continuation of every outcome, so a contract with
   exits needs no new composition rule: a caller supplies a continuation for each class (fc_holds_use).
   The clauses a contract is assembled from are defined once here:
     ret_std        callee-saved registers, FP state, the allocator invariant at return;
     heap_same      no allocator request (layout, allocator state, model unchanged);
     frame_eq       memory function equal outside a named footprint (functions with no allocator call);
     post_fp        libc's call_post_k with a named footprint fp and an exempt set X (functions with allocator
                    calls): memory outside {allocator-owned, callee stack, fp, X} unchanged, kept blocks unchanged
                    outside fp;
     heap_steps     the heap change as a list of events (frees and allocations) with the allocator model's path at
                    each, which is what a resource invariant consumes (heap_steps_frees_RK for the kit's RK; the
                    live-block count: heap_steps_count);
     cb_holds       a contract for the function a pointer holds (indirect calls): contracts with callbacks take it
                    as a parameter.
   Nothing in a contract is an address; fc_holds takes the pc. *)

Record fstate := FS { s_fx : FPState; s_L : layout; s_A : astate; s_regs : bvmap 5 word;
                      s_mem : word -> option byte; s_md : Model }.
Definition f_at (pcw : word) (s : fstate) : config :=
  mkCfg (@mkst (s_fx s) (s_regs s) pcw (s_mem s) (seg_rom zsegs)) (s_md s).
Definition f_entry (pc : Z) (s : fstate) : config := f_at (Z_to_bv 64 pc) s.

Record fcontract (Args : Type) := FC {
  fc_pre : fstate -> Args -> Prop;
  fc_ret : fstate -> Args -> fstate -> Prop;
  fc_exit : fstate -> Args -> fstate -> Z -> Prop }.
Arguments FC {Args}. Arguments fc_pre {Args}. Arguments fc_ret {Args}. Arguments fc_exit {Args}.

Definition fc_out {Args} (C : fcontract Args) (s : fstate) (a : Args) (c' : config) : Prop :=
  exists s', (c' = f_at (getr (s_regs s) 1) s' /\ fc_ret C s a s') \/ (exists xpc, c' = f_entry xpc s' /\ fc_exit C s a s' xpc).
Definition fc_holds {Args} (C : fcontract Args) (pc : Z) : Prop :=
  forall s a, fc_pre C s a -> SR zsegs (f_entry pc s) (fc_out C s a).
(* using a contract: one continuation per outcome class *)
Lemma fc_holds_use : forall {Args} (C : fcontract Args) pc s a T, fc_holds C pc -> fc_pre C s a ->
  (forall s', fc_ret C s a s' -> realizes zsegs (f_at (getr (s_regs s) 1) s') T) ->
  (forall s' xpc, fc_exit C s a s' xpc -> realizes zsegs (f_entry xpc s') T) ->
  realizes zsegs (f_entry pc s) T.
Proof.
intros Args C pc s a T H Hp Kr Kx. apply (SR_realizes zsegs _ _ T (H s a Hp)).
intros c' (s' & [(-> & Hr) | (xpc & -> & Hx)]); [exact (Kr s' Hr) | exact (Kx s' xpc Hx)].
Qed.
(* a contract that never exits *)
Definition no_exit {Args} : fstate -> Args -> fstate -> Z -> Prop := fun _ _ _ _ => False.
(* weakening: stronger precondition, weaker outcomes *)
Lemma fc_holds_weaken : forall {Args} (C C' : fcontract Args) pc,
  (forall s a, fc_pre C' s a -> fc_pre C s a) ->
  (forall s a s', fc_pre C' s a -> fc_ret C s a s' -> fc_ret C' s a s') ->
  (forall s a s' x, fc_pre C' s a -> fc_exit C s a s' x -> fc_exit C' s a s' x) ->
  fc_holds C pc -> fc_holds C' pc.
Proof.
intros Args C C' pc Hp Hr Hx H s a Hpre. eapply SR_mono; [exact (H s a (Hp s a Hpre))|].
intros c' (s' & [(E & R) | (xpc & E & X)]); exists s'; [left | right].
- split; [exact E | exact (Hr s a s' Hpre R)].
- exists xpc. split; [exact E | exact (Hx s a s' xpc Hpre X)].
Qed.

(* ---------- heap events ---------- *)
Inductive hev := HFree (p : sptr) (n : Z) | HAlloc (p : sptr) (n : Z).
Definition nfree (evs : list hev) : nat := length (List.filter (fun e => match e with HFree _ _ => true | _ => false end) evs).
Definition nalloc (evs : list hev) : nat := length (List.filter (fun e => match e with HAlloc _ _ => true | _ => false end) evs).

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.

(* the heap change of a call: the events in order, each with a path of the allocator model (the kernel requests
   it made), the well-formedness of the state after it and the exact live-block change *)
Fixpoint heap_steps (evs : list hev) (A A' : astate) : Prop :=
  match evs with
  | [] => A' = A
  | HFree p n :: r => exists tr A1, In (p, n) (user_blocks A) /\ cpath (free (Some p) A) tr (tt, A1) /\ WF A1 /\
      (exists l1 l2, user_blocks A = l1 ++ (p, n) :: l2 /\ user_blocks A1 = l1 ++ l2) /\ heap_steps r A1 A'
  | HAlloc p n :: r => exists tr A1, 0 <= n /\ cpath (malloc n A) tr (Some p, A1) /\ WF A1 /\
      (exists l1 l2, user_blocks A1 = l1 ++ (p, n) :: l2 /\ user_blocks A = l1 ++ l2) /\ heap_steps r A1 A'
  end.
(* the live-block count: exact *)
Lemma heap_steps_count : forall evs A A', heap_steps evs A A' ->
  (length (user_blocks A') + nfree evs = length (user_blocks A) + nalloc evs)%nat.
Proof.
intros evs. induction evs as [|[p n|p n] r IH]; intros A A' H; cbn [heap_steps] in H.
- subst. cbn. lia.
- destruct H as (tr & A1 & _ & _ & _ & (l1 & l2 & E1 & E2) & Hr). specialize (IH A1 A' Hr).
  unfold nfree, nalloc in *. cbn [List.filter length]. rewrite E1. rewrite E2 in IH. rewrite length_app in *. cbn [length]. lia.
- destruct H as (tr & A1 & _ & _ & _ & (l1 & l2 & E1 & E2) & Hr). specialize (IH A1 A' Hr).
  unfold nfree, nalloc in *. cbn [List.filter length]. rewrite E2. rewrite E1 in IH. rewrite length_app in *. cbn [length] in *. lia.
Qed.
(* no leak, in the count form the VNULL theorem uses: as many frees as allocations *)
Corollary heap_steps_balanced : forall evs A A', heap_steps evs A A' -> nfree evs = nalloc evs ->
  length (user_blocks A') = length (user_blocks A).
Proof. intros evs A A' H E. pose proof (heap_steps_count evs A A' H). lia. Qed.
(* the kit's resource invariant RK across a call that only frees *)
Definition only_frees (evs : list hev) : Prop := forall e, In e evs -> exists p n, e = HFree p n.
Lemma heap_steps_frees_RK : forall hmax Lm Ub evs A A' g, only_frees evs -> heap_steps evs A A' ->
  RK hmax Lm Ub A g -> RK hmax Lm Ub A' (g - length evs).
Proof.
intros hmax Lm Ub evs. induction evs as [|e r IH]; intros A A' g Hof H HR.
- cbn [heap_steps] in H. subst. cbn [length]. rewrite Nat.sub_0_r. exact HR.
- destruct (Hof e (or_introl eq_refl)) as (p & n & ->). cbn [heap_steps] in H.
  destruct H as (tr & A1 & Hin & Hp & HW1 & Hsp & Hr).
  pose proof (RK_free hmax Lm Ub A g p n tr tt A1 HR Hin Hp HW1 Hsp) as HR1.
  pose proof (IH A1 A' (pred g) (fun e0 He0 => Hof e0 (or_intror He0)) Hr HR1) as HR2.
  cbn [length]. replace (g - S (length r))%nat with (pred g - length r)%nat by lia. exact HR2.
Qed.

(* ---------- the standard clauses ---------- *)
(* at return: callee-saved registers and sp, the FP state, the allocator invariant *)
Definition ret_std (s s' : fstate) : Prop :=
  fp_kept (s_fx s) (s_fx s') /\ regs_preserved (s_regs s) (s_regs s') /\ MR (s_L s') (s_A s') (s_mem s') (s_md s').
(* no allocator request *)
Definition heap_same (s s' : fstate) : Prop := s_L s' = s_L s /\ s_A s' = s_A s /\ s_md s' = s_md s.
(* memory function equal outside a footprint *)
Definition frame_eq (fp : Z -> Prop) (m m' : word -> option byte) : Prop :=
  forall x : word, ~ fp (bv_unsigned x) -> m' x = m x.
(* a readable / writable range of user memory (not allocator-owned) *)
Definition urange (s : fstate) (lo len : Z) : Prop :=
  0 <= lo /\ lo + len <= 2 ^ 64 /\ forall i, 0 <= i < len -> writable_at zsegs (s_mem s) (lo + i) /\ ~ owned B (s_L s) (s_A s) (lo + i).
Definition bytes_zero (m : word -> option byte) (lo len : Z) : Prop :=
  forall i, 0 <= i < len -> mbyte zsegs m (lo + i) = Some (Z_to_bv 8 0).
(* little-endian fields *)
Definition fld8 (m : word -> option byte) (a v : Z) : Prop := word_mem zsegs m a v.
Definition fld4 (m : word -> option byte) (a v : Z) : Prop :=
  forall k, (k < 4)%nat -> mbyte zsegs m (a + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v 4 k)).
(* libc's frame with a footprint: call_post_k (stack room stk below sp) weakened on fp and on the exempt set X *)
Definition post_fp (stk : Z) (fp X : Z -> Prop) (L : layout) (A : astate) (regs : bvmap 5 word) (mem : word -> option byte)
  (md : Model) (L' : layout) (A' : astate) (regs' : bvmap 5 word) (mem' : word -> option byte) (md' : Model) : Prop :=
  MR L' A' mem' md' /\ WF A' /\ bounded A' /\ layout_le A L L' /\
  (forall p n, In (p, n) (user_blocks A) -> In (p, n) (user_blocks A') -> ptr_addr L' p = ptr_addr L p) /\
  regs_preserved regs regs' /\
  (exists vm', md' = with_vmmaps vm' md) /\
  (forall a, (alloc_ceiling <= a < 2 ^ 64 \/ in_img B a) ->
     ~ owned B L A a -> ~ owned B L' A' a -> ~ scratch_k B stk regs a -> ~ X a -> ~ fp a ->
     mbyte zsegs mem' a = mbyte zsegs mem a /\ (writable_at zsegs mem a <-> writable_at zsegs mem' a)) /\
  (forall p n i, In (p, n) (user_blocks A) -> In (p, n) (user_blocks A') -> 0 <= i < n -> ~ fp (ptr_addr L p + i) ->
     mbyte zsegs mem' (ptr_addr L p + i) = mbyte zsegs mem (ptr_addr L p + i)) /\
  (forall a, scratch_k B stk regs a -> writable_at zsegs mem' a).
(* libc's own form is the instance with the empty footprint *)
Lemma post_fp_call_post_k : forall stk X L A regs mem md L' A' regs' mem' md',
  call_post_k B MR stk L A regs mem md X L' A' regs' mem' md' <-> post_fp stk (fun _ => False) X L A regs mem md L' A' regs' mem' md'.
Proof.
intros. unfold call_post_k, post_fp. change (ms_segs B) with zsegs. split.
- intros (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9 & H10). repeat (split; [assumption|]).
  split; [intros a Ha N1 N2 N3 N4 _; exact (H8 a Ha N1 N2 N3 N4)|]. split; [intros p n i I1 I2 Hi _; exact (H9 p n i I1 I2 Hi) | exact H10].
- intros (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9 & H10). repeat (split; [assumption|]).
  split; [intros a Ha N1 N2 N3 N4; exact (H8 a Ha N1 N2 N3 N4 (fun F => F))|].
  split; [intros p n i I1 I2 Hi; exact (H9 p n i I1 I2 Hi (fun F => F)) | exact H10].
Qed.
(* a larger footprint or exempt set is a weaker frame *)
Lemma post_fp_weaken : forall stk (fp fp' X X' : Z -> Prop) L A regs mem md L' A' regs' mem' md',
  (forall a, fp a -> fp' a) -> (forall a, X a -> X' a) ->
  post_fp stk fp X L A regs mem md L' A' regs' mem' md' -> post_fp stk fp' X' L A regs mem md L' A' regs' mem' md'.
Proof.
intros stk fp fp' X X' L A regs mem md L' A' regs' mem' md' Hf HX (H1 & H2 & H3 & H4 & H5 & H6 & H7 & H8 & H9 & H10).
repeat (split; [assumption|]).
split; [intros a Ha N1 N2 N3 N4 N5; exact (H8 a Ha N1 N2 N3 (fun x => N4 (HX a x)) (fun x => N5 (Hf a x)))|].
split; [intros p n i I1 I2 Hi N; exact (H9 p n i I1 I2 Hi (fun x => N (Hf _ x))) | exact H10].
Qed.

(* ---------- indirect calls ---------- *)
(* the function whose address a pointer holds meets a contract; a contract with a callback takes (f, CB) as
   parameters and has  cb_holds CB f  as a premise of its fc_holds statement *)
Definition cb_holds {Args} (CB : fcontract Args) (f : Z) : Prop := fc_holds CB f.

(* ---------- resource room: the kit's bound, with the sizes as parameters ---------- *)
(* the allocator's resource precondition for a sequence of allocations of sizes ns from a state bounded by b:
   each request has room after the ones before it (YO0o.room / rb_malloc: sizes are symbolic; a block of at least
   MMAP_THRESHOLD bytes is charged page_round (n + 20), a smaller one MMAX) *)
Fixpoint rooms {fx : FPState} (b : rbound) (ns : list Z) : Prop :=
  match ns with [] => True | n :: r => room b n /\ rooms (rb_malloc b n) r end.
Fixpoint rb_mallocs {fx : FPState} (b : rbound) (ns : list Z) : rbound :=
  match ns with [] => b | n :: r => rb_mallocs (rb_malloc b n) r end.
Definition res_pre {fx : FPState} (A : astate) (b : rbound) (ns : list Z) : Prop := res_ok A b /\ rooms b ns.
End c.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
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

Arguments NativeWorld.FnPc.FnForm.FC {Args}.
Arguments NativeWorld.FnPc.FnForm.fc_pre {Args}.
Arguments NativeWorld.FnPc.FnForm.fc_ret {Args}.
Arguments NativeWorld.FnPc.FnForm.fc_exit {Args}.
