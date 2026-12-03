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
Local Notation bytes_zero := (@NativeWorld.FnPc.FnForm.bytes_zero native_image_ctx) (only parsing).
Local Notation fc_holds := (@NativeWorld.FnPc.FnForm.fc_holds native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation fld4 := (@NativeWorld.FnPc.FnForm.fld4 native_image_ctx) (only parsing).
Local Notation fld8 := (@NativeWorld.FnPc.FnForm.fld8 native_image_ctx) (only parsing).
Local Notation ret_std := (@NativeWorld.FnPc.FnForm.ret_std native_image_ctx) (only parsing).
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
From NativeWorld.FnPc Require Import FnAvFreep FnForm FnAvFreep2.
(* FnForm2: the second layer of the extended contract form (2026-11-12): what the three test functions needed
   beyond FnForm.
     fc_sum            contracts for separate cases of one function combine (one site lemma covers all cases);
     live_sum / net    the sum of the live blocks' requested sizes, and its exact change along heap events
                       (heap_steps_live_sum): the "net" half of a resource pair; peak is the largest prefix;
     hstate, scontract SUMMARY contracts: the register and stack conventions are fixed once (abi_pre, ret_std), and
                       a contract is a relation between heap views (layout, allocator state, memory, model) with
                       the arguments and the return value.  Summaries compose without naming registers, which is
                       what a caller's contract needs when it describes its callees' effects in order (chain);
     to_fc             a summary as an fcontract (so fc_holds, the call rule and fc_sum apply); the wrapper demands
                       that the summary's declared footprint sc_fp lies outside the call's stack area, because the
                       heap view at return is only known outside that area (off_scratch);
     hframe            the frame for functions that reach the allocator: user-visible memory outside a footprint fp
                       and an exempt set X (freed blocks) is unchanged, kept blocks are unchanged outside fp;
     chain / chain_pre a loop with a symbolic trip count as an iterated summary, with the obligation that each
                       iteration's precondition holds in the state the earlier ones leave. *)

(* ---------- cases ---------- *)
Definition fc_sum {A1 A2 : Type} (C1 : fcontract A1) (C2 : fcontract A2) : fcontract (A1 + A2) :=
  FC (fun s a => match a with inl a1 => NativeWorld.FnPc.FnForm.fc_pre C1 s a1 | inr a2 => NativeWorld.FnPc.FnForm.fc_pre C2 s a2 end)
     (fun s a s' => match a with inl a1 => fc_ret C1 s a1 s' | inr a2 => fc_ret C2 s a2 s' end)
     (fun s a s' x => match a with inl a1 => fc_exit C1 s a1 s' x | inr a2 => fc_exit C2 s a2 s' x end).
Lemma fc_sum_holds : forall {A1 A2} (C1 : fcontract A1) (C2 : fcontract A2) pc,
  fc_holds C1 pc -> fc_holds C2 pc -> fc_holds (fc_sum C1 C2) pc.
Proof.
intros A1 A2 C1 C2 pc H1 H2 s [a1|a2] Hp; cbn [fc_sum NativeWorld.FnPc.FnForm.fc_pre] in Hp.
- eapply SR_mono; [exact (H1 s a1 Hp)|]. intros c' (s' & H). exists s'. exact H.
- eapply SR_mono; [exact (H2 s a2 Hp)|]. intros c' (s' & H). exists s'. exact H.
Qed.

(* ---------- the sum of live requested sizes ---------- *)
Definition live_sum (A : astate) : Z := fold_right (fun b acc => snd b + acc) 0 (user_blocks A).
Fixpoint net (evs : list hev) : Z :=
  match evs with [] => 0 | HFree _ n :: r => net r - n | HAlloc _ n :: r => net r + n end.
(* the largest net growth over the prefixes of evs: what must fit on top of the entry state *)
Fixpoint peak (evs : list hev) : Z :=
  match evs with [] => 0 | HFree _ n :: r => Z.max 0 (peak r - n) | HAlloc _ n :: r => Z.max 0 (n + peak r) end.
Lemma sum_app_mid : forall (l1 l2 : list (sptr * Z)) p n,
  fold_right (fun b acc => snd b + acc) 0 (l1 ++ (p, n) :: l2) = fold_right (fun b acc => snd b + acc) 0 (l1 ++ l2) + n.
Proof. induction l1 as [|x l1 IH]; intros l2 p n; cbn [app fold_right snd]; [lia|]. rewrite IH. lia. Qed.
Theorem heap_steps_live_sum : forall evs A A', heap_steps evs A A' -> live_sum A' = live_sum A + net evs.
Proof.
induction evs as [|[p n|p n] r IH]; intros A A' H; cbn [heap_steps] in H.
- subst. cbn. lia.
- destruct H as (tr & A1 & _ & _ & _ & (l1 & l2 & E1 & E2) & Hr). rewrite (IH A1 A' Hr). cbn [net].
  unfold live_sum. rewrite E1, E2, sum_app_mid. lia.
- destruct H as (tr & A1 & _ & _ & _ & (l1 & l2 & E1 & E2) & Hr). rewrite (IH A1 A' Hr). cbn [net].
  unfold live_sum. rewrite E1, E2, sum_app_mid. lia.
Qed.
Lemma net_le_peak : forall evs, net evs <= peak evs.
Proof. induction evs as [|[p n|p n] r IH]; cbn [net peak]; lia. Qed.

(* ---------- summary contracts ---------- *)
Record hstate := HS { h_L : layout; h_A : astate; h_mem : word -> option byte; h_md : Model }.
Definition hs (s : fstate) : hstate := HS (s_L s) (s_A s) (s_mem s) (s_md s).
Record scontract (Args : Type) := SC {
  sc_stk : Z;                                        (* bytes below the entry sp the call may use *)
  sc_a : Args -> list Z;                             (* the integer arguments a0, a1, ... *)
  sc_fp : hstate -> Args -> Z -> Prop;               (* the addresses outside whole blocks whose contents the
                                                        contract mentions: they must lie outside the call's stack area *)
  sc_pre : hstate -> Args -> Prop;
  sc_ret : hstate -> Args -> hstate -> Z -> Prop;    (* the heap view at return and the value of a0 *)
  sc_exit : hstate -> Args -> hstate -> Z -> Prop }. (* the heap view at the entry xpc of a no-return function *)
Arguments SC {Args}. Arguments sc_stk {Args}. Arguments sc_a {Args}. Arguments sc_fp {Args}. Arguments sc_pre {Args}.
Arguments sc_ret {Args}. Arguments sc_exit {Args}.
Definition s_noexit {Args} : hstate -> Args -> hstate -> Z -> Prop := fun _ _ _ _ => False.

Section c. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.

Definition arg_regs (regs : bvmap 5 word) (l : list Z) : Prop :=
  forall i v, nth_error l i = Some v -> (i < 8)%nat -> getr regs (Z_to_bv 5 (10 + Z.of_nat i)) = Z_to_bv 64 v.
(* the calling convention at entry: rounding mode, arguments, and libc's own call precondition with stk bytes of
   stack (allocator invariant, return address, sp alignment and range, stack and errno writable, tp) *)
Definition abi_pre (s : fstate) (stk : Z) (l : list Z) : Prop :=
  frm_zero (@fp_csr (s_fx s)) /\ arg_regs (s_regs s) l /\
  call_pre_k B MR stk (s_L s) (s_A s) (s_regs s) (s_mem s) (s_md s).
(* a heap view that agrees with a state everywhere but in the callee's stack area *)
Definition off_scratch (s : fstate) (stk : Z) (h : hstate) (s' : fstate) : Prop :=
  h_L h = s_L s' /\ h_A h = s_A s' /\ h_md h = s_md s' /\
  forall a, 0 <= a < 2 ^ 64 -> ~ scratch_k B stk (s_regs s) a ->
    mbyte zsegs (h_mem h) a = mbyte zsegs (s_mem s') a /\ (writable_at zsegs (h_mem h) a <-> writable_at zsegs (s_mem s') a).
Definition to_fc {Args} (S : scontract Args) : fcontract Args :=
  FC (fun s a => abi_pre s (sc_stk S) (sc_a S a) /\
                 (forall x, sc_fp S (hs s) a x -> ~ scratch_k B (sc_stk S) (s_regs s) x) /\ sc_pre S (hs s) a)
     (fun s a s' => ret_std API s s' /\
        (forall x, scratch_k B (sc_stk S) (s_regs s) x -> writable_at zsegs (s_mem s') x) /\
        exists h', off_scratch s (sc_stk S) h' s' /\ sc_ret S (hs s) a h' (bv_unsigned (getr (s_regs s') 10)))
     (fun s a s' xpc => MR (s_L s') (s_A s') (s_mem s') (s_md s') /\
        exists h', off_scratch s (sc_stk S) h' s' /\ sc_exit S (hs s) a h' xpc).
Definition s_holds {Args} (S : scontract Args) (pc : Z) : Prop := fc_holds (to_fc S) pc.

(* ---------- frames over heap views ---------- *)
Definition rng (a n : Z) : Z -> Prop := fun x => a <= x < a + n.
(* no allocator request; memory seen through mbyte / writable_at unchanged outside fp (addresses below 2^64: mbyte
   wraps its argument, so an unrestricted statement would be about fp's wrapped copies too) *)
Definition hsame (fp : Z -> Prop) (h h' : hstate) : Prop :=
  h_L h' = h_L h /\ h_A h' = h_A h /\ h_md h' = h_md h /\
  forall a, 0 <= a < 2 ^ 64 -> ~ fp a -> mbyte zsegs (h_mem h') a = mbyte zsegs (h_mem h) a /\
                      (writable_at zsegs (h_mem h) a <-> writable_at zsegs (h_mem h') a).
(* with allocator requests: libc's frame (call_post) without its register and stack clauses, plus the footprint *)
Definition hframe (fp X : Z -> Prop) (h h' : hstate) : Prop :=
  WF (h_A h') /\ bounded (h_A h') /\ layout_le (h_A h) (h_L h) (h_L h') /\
  (forall p n, In (p, n) (user_blocks (h_A h)) -> In (p, n) (user_blocks (h_A h')) -> ptr_addr (h_L h') p = ptr_addr (h_L h) p) /\
  (exists vm', h_md h' = with_vmmaps vm' (h_md h)) /\
  (forall a, (alloc_ceiling <= a < 2 ^ 64 \/ in_img B a) ->
     ~ owned B (h_L h) (h_A h) a -> ~ owned B (h_L h') (h_A h') a -> ~ X a -> ~ fp a ->
     mbyte zsegs (h_mem h') a = mbyte zsegs (h_mem h) a /\ (writable_at zsegs (h_mem h) a <-> writable_at zsegs (h_mem h') a)) /\
  (forall p n i, In (p, n) (user_blocks (h_A h)) -> In (p, n) (user_blocks (h_A h')) -> 0 <= i < n -> ~ fp (ptr_addr (h_L h) p + i) ->
     mbyte zsegs (h_mem h') (ptr_addr (h_L h) p + i) = mbyte zsegs (h_mem h) (ptr_addr (h_L h) p + i)).
(* a live block at address a *)
Definition blk_at (h : hstate) (p : sptr) (a n : Z) : Prop := In (p, n) (user_blocks (h_A h)) /\ ptr_addr (h_L h) p = a.
(* a writable range of user memory *)
Definition hrange (h : hstate) (lo len : Z) : Prop :=
  0 <= lo /\ lo + len <= 2 ^ 64 /\ forall i, 0 <= i < len -> writable_at zsegs (h_mem h) (lo + i) /\ ~ owned B (h_L h) (h_A h) (lo + i).
Definition h8 (h : hstate) (a v : Z) : Prop := fld8 (h_mem h) a v.
Definition h4 (h : hstate) (a v : Z) : Prop := fld4 (h_mem h) a v.
Definition hzero (h : hstate) (lo len : Z) : Prop := bytes_zero (h_mem h) lo len.

(* ---------- loops with a symbolic trip count ---------- *)
Fixpoint chain (n : nat) (R : nat -> hstate -> hstate -> Prop) (h h' : hstate) : Prop :=
  match n with O => h' = h | S k => exists hm, chain k R h hm /\ R k hm h' end.
(* every iteration's precondition holds in the state the earlier iterations leave *)
Definition chain_pre (n : nat) (R : nat -> hstate -> hstate -> Prop) (P : nat -> hstate -> Prop) (h : hstate) : Prop :=
  forall i hm, (i < n)%nat -> chain i R h hm -> P i hm.
Lemma chain_app : forall n m R h h1 h2, chain n R h h1 -> chain m (fun i => R (n + i)%nat) h1 h2 -> chain (n + m) R h h2.
Proof.
intros n m R h h1 h2 H1. revert h2. induction m as [|m IH]; intros h2 H2; cbn [chain] in H2.
- subst. rewrite Nat.add_0_r. exact H1.
- destruct H2 as (hm & H2 & H3). rewrite Nat.add_succ_r. cbn [chain]. exists hm. split; [exact (IH hm H2) | exact H3].
Qed.

(* ---------- av_freep and free as summaries (the callees of the test functions) ---------- *)
(* free(q): q NULL, or the start of the live block (pq, n) *)
Definition sum_free (h : hstate) (blk : option (sptr * Z)) (h' : hstate) : Prop :=
  match blk with
  | None => h' = h
  | Some (pq, n) => hframe (fun _ => False) (rng (ptr_addr (h_L h) pq) n) h h' /\ heap_steps [HFree pq n] (h_A h) (h_A h')
  end.
(* av_freep(p): the 8 bytes at p become zero; the block they pointed at is freed *)
Definition sum_freep (h : hstate) (p : Z) (blk : option (sptr * Z)) (h' : hstate) : Prop :=
  hzero h' p 8 /\
  match blk with
  | None => hsame (rng p 8) h h'
  | Some (pq, n) => hframe (rng p 8) (rng (ptr_addr (h_L h) pq) n) h h' /\ heap_steps [HFree pq n] (h_A h) (h_A h')
  end.
Definition S_av_freep : scontract (Z * word * option (sptr * Z)) :=
  SC ALLOC_STACK (fun a => [fst (fst a)]) (fun _ a x => rng (fst (fst a)) 8 x)
     (fun h a => let '(p, q, blk) := a in hrange h p 8 /\ h8 h p (bv_unsigned q) /\
        match blk with
        | None => bv_unsigned q = 0
        | Some (pq, n) => blk_at h pq (bv_unsigned q) n /\ (p + 8 <= bv_unsigned q \/ bv_unsigned q + n <= p)
        end)
     (fun h a h' _ => let '(p, q, blk) := a in sum_freep h p blk h')
     s_noexit.
End c.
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
From NativeWorld.FnPc Require Import FnAvFreep FnForm FnAvFreep2.

Arguments NativeWorld.FnPc.FnForm2.SC {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_stk {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_a {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_fp {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_pre {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_ret {Args}.
Arguments NativeWorld.FnPc.FnForm2.sc_exit {Args}.
