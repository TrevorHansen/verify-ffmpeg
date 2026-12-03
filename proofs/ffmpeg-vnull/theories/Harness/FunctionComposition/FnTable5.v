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
Require NativeWorld.Exp.VnKTop.
Require NativeWorld.Exp.VnLRLeaf.
Require NativeWorld.FnPc.FnAvFreep.
Require NativeWorld.FnPc.FnAvFreep2.
Require NativeWorld.FnPc.FnBase.
Require NativeWorld.FnPc.FnForm.
Require NativeWorld.FnPc.FnForm2.
Require NativeWorld.FnPc.FnRules.
Require NativeWorld.FnPc.FnRulesA.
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
Require NativeWorld.ZImage.
Require NativeWorld.VSkel.VsBridge.
Require NativeWorld.VSkel.VsBridgeA.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation E0 := (@NativeWorld.Exp.PmPost.E0 native_image_ctx) (only parsing).
Local Notation GoodV := (@NativeWorld.VSkel.VsBridgeA.GoodV native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HP1 := (@NativeWorld.Lib.Reusable.YN0x.HP1 native_image_ctx) (only parsing).
Local Notation Hn := (@NativeWorld.Exp.ReaY02.Hn native_image_ctx) (only parsing).
Local Notation ILWB := (@NativeWorld.VSkel.VsBridge.ILWB native_image_ctx) (only parsing).
Local Notation driveW_ok := (@NativeWorld.Exp.DrvWDefs.driveW_ok native_image_ctx) (only parsing).
Local Notation entry_invPV_gen := (@NativeWorld.Exp.VnEntOk.entry_invPV_gen native_image_ctx) (only parsing).
Local Notation leafP_KW := (@NativeWorld.Exp.DrvKLeaf.leafP_KW native_image_ctx) (only parsing).
Local Notation piece_of_driveKW := (@NativeWorld.VSkel.VsBridge.piece_of_driveKW native_image_ctx) (only parsing).
Local Notation rel_entryL := (@NativeWorld.Exp.VnLRLeaf.rel_entryL native_image_ctx) (only parsing).
Local Notation srule2_ok := (@NativeWorld.FnPc.FnRulesA.srule2_ok native_image_ctx) (only parsing).
Local Notation vnull_K_okK := (@NativeWorld.Exp.DrvKLeaf.vnull_K_okK native_image_ctx) (only parsing).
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
From NativeWorld.Exp Require Import VnEnt VnEntOk VnKTop.
From NativeWorld.VSkel Require Import VsBridgeA VsBridge.
From NativeWorld.FnPc Require Import FnBase.
From FnPc Require Import FnBin.
From NativeWorld.FnPc Require Import FnAvFreep FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnSiteG FnSiteF FnRules FnSiteA FnRulesA.
Import ListNotations.
Open Scope Z_scope.
(* FnTable5 (2026-11-13, site-alloc job): FnTable4 over the extended interface FnRulesA.srule2, so the rule list
   may hold ALLOCATING rules.  Two checks are added per site: the live ghost count at the call is at most Mg, and the
   rule's request (if any) is at most N; with these and the RK the call boundary holds, the rule receives what the
   kit's RK_malloc needs.  Everything else is FnTable4's text (below). *)
(* FnTable4 (2026-11-13, site-rules job): the call table over a LIST OF RULES (FnRules.srule).  A site names its
   rule by index; the table check runs that rule's site check, and the table theorem takes the soundness of every
   rule in the list (Forall srule_ok rules) as its only premise about callees.  No function is named here: adding a
   contract is adding a rule to the list.  The rest is FnTable2's text.
   FnTable2 (2026-11-12, resource-contracts job): FnTable with two kinds of call site.  A site is flagged
   real = false (the pointer slot holds NULL: FnSite.freepN_site, the heap is unchanged) or real = true (the slot
   holds a live ghost block: FnSiteR.freepR_site, the HEAP-CHANGING call rule: the block leaves the ghost heap, the
   return pattern is the drivers' free_state of the contract's intermediate state, and the resource invariant RK is
   carried across by RK_free on the contract's allocator path).  The rest is FnTable's text.
   FnTable: the call table and its composition (the prototype's "CUCall through the bridge").
   A harness-level proof with contract calls is a table of call sites.  Site i is
     (J, k, g)   the symbolic pattern at the callee's entry (state, atom counter, ghost heap),
     ra          the return address,
     c, next     the certificate of the code that runs after the return, and the sites its gotos lead to
                 (indices into the table, all greater than i; none = it runs to the harness's return leaf).
   all_ok is ONE computation over the table: for every site the site check of the contract's call rule
   (FnSite.freepN_check) and the existing checker driveW_ok on the segment after the return, started from the
   return pattern the call rule gives (FnSite.freepN_state); plus the entry segment.
   table_sound: all_ok = true and the callee's CONTRACT give the harness claim at the entry.  The proof is
   SkCut.cut_sound over the boundaries ZE (entry), ZC i (at the callee's entry, site i) and ZR i (back at ra):
     ZE   -> {ZC j}       the bridge (piece_of_driveKW) on the entry certificate;
     ZC i -> ZR i         SkCut.call_piece on the contract (FnSite.freepN_site gives its fc form);
     ZR i -> {ZC j, j>i}  the bridge on site i's certificate.
   Nothing here is specific to VNULL but the entry pattern and the leaf of the n = 0 half. *)

Definition rdummy : srule2 := MkRule2 0 (fun _ _ _ _ => false) (fun ss _ _ => ss) (fun _ _ gs => gs) (fun k => k) (fun _ => None).
Section G.
Variable rules : list srule2.
Definition rl (r : nat) : srule2 := nth r rules rdummy.
Definition site : Type := (nat * sstate * nat * list (nat * sv) * Z * certU * list nat)%type.
Definition s_ret (r : nat) (J : sstate) (ra : Z) (k : nat) : sstate := r2_state (rl r) J ra k.
Definition s_k (r : nat) (k : nat) : nat := r2_k (rl r) k.
Definition s_g (r : nat) (J : sstate) (ra : Z) (k : nat) (g : list (nat * sv)) : list (nat * sv) := r2_gs (rl r) J k g.
Definition s_pat (s : site) : sstate * nat * list (nat * sv) := let '(_, J, k, g, _, _, _) := s in (J, k, g).
Definition pat0 : sstate * nat * list (nat * sv) := (mkSST 0 [] [] [] None (mkFacts [] [] []), O, []).
Definition pats (sites : list site) (next : list nat) : list (sstate * nat * list (nat * sv)) :=
  map (fun j => nth j (map s_pat sites) pat0) next.

Section chk. Context {fx : FPState}.
Variables (lin : bool) (thr thrc N : Z) (xs : list Z) (d : nat) (Mg : nat).
Definition seg_ok (sites : list site) (i : nat) (s : site) : bool :=
  let '(r, J, k, g, ra, c, next) := s in
  (Nat.ltb r (length rules) && r2_check (rl r) J g ra k) && Nat.leb (length g) Mg && req_okb (r2_req (rl r) J) N &&
  driveW_ok lin leafP thr thrc N xs d (map tj (pats sites next)) c (s_ret r J ra k) (s_k r k) (s_g r J ra k g) &&
  certLR_ok c && Nat.leb (certB_live (length (s_g r J ra k g)) c) Mg && Nat.leb KLR k &&
  forallb (fun j => Nat.ltb i j && Nat.ltb j (length sites)) next.
Definition all_ok (entry : sstate) (c0 : certU) (next0 : list nat) (sites : list site) : bool :=
  driveW_ok lin leafP thr thrc N xs d (map tj (pats sites next0)) c0 entry NativeWorld.Exp.DrvGen.K0 [] &&
  certLR_ok c0 && Nat.leb (certB_live 0 c0) Mg && forallb (fun j => Nat.ltb j (length sites)) next0 &&
  forallb (fun i => match nth_error sites i with Some s => seg_ok sites i s | None => false end) (seq 0 (length sites)).
End chk.

Inductive ZB := ZE | ZC (i : nat) | ZR (i : nat).

Section t. Context {fx : FPState} {rc : RunCeil} {LS : lib_shape}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Hypothesis AX : AllocExtra B MR.
Hypothesis PMRA : forall fx' : FPState, @pm16_realizes_all fx' rc B MR PM_ENTRY REPL.
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Hypothesis RN : forall fx' : FPState, @realloc_null_realizes fx' rc B MR.
Hypothesis RULES : Forall (srule2_ok API) rules.

Theorem vnull_zero_table5 : forall lin thr thrc N xs d hmax Lm sb Ub Mg,
  2 ^ 20 <= Lm -> page_round (N + IB + UNIT) <= Lm -> 0 <= sb -> hmax < 101 * (2 ^ (sb + 1) - 2 - sb) ->
  Z.of_nat (64 * (S (Ub + Mg) + 48) + 130) <= hmax -> room (SmallMapBudget.bnd_small (Ub + Mg) hmax Lm sb) N ->
  forall L0 A0 regs0 mem0 md0 p pl b b' c0 lvl v40 v41 v43 (K : lleaf -> TSet),
  lib_pre_x (LS:=LS) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl b ->
  lib_pre_x (LS:=anull_shape) (SH:=src0_sink_head) (SK:=src0_sink) B API LIB_STACK EMPTY L0 A0 regs0 mem0 md0 RA_LIB p 0 pl b' ->
  RK hmax Lm Ub A0 0 -> (forall A, RK hmax Lm Ub A 0 -> res_ok A (lib_delta 0 b)) ->
  frm_zero fp_csr ->
  (forall a, p_hrV a -> mbyte zsegs mem0 a = seg_rom zsegs (Z_to_bv 64 a)) ->
  0 <= v40 < 2 ^ 32 -> 0 <= v41 < 2 ^ 32 ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da0 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v40 4 k))) ->
  (forall k, (k < 4)%nat -> mbyte zsegs mem0 (0x1f1da4 + Z.of_nat k) = Some (Z_to_bv 8 (le_byte v41 4 k))) ->
  (forall E, chunk_ok zsegs E mem0 0 (mkChunk 0x202590 (CVal 8 c0))) ->
  chunk_ok zsegs (l_envP regs0 fp_regs v40 v41 v43 pl) mem0 0 (mkChunk 0x1f1dc0 (CVal 4 lvl)) ->
  (forall a, hw4 a -> exists q, In q (ms_hw B) /\ fst q <= a < snd q) ->
  forall (cE : certU) (next0 : list nat) (sites : list site),
  (forall fx' : FPState, @all_ok fx' lin thr thrc N xs d Mg (p_entryG V_RELRO 0 0 c0 lvl) cE next0 sites = true) ->
  vnull_K_okK (LS:=LS) API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 b K ->
  realizes zsegs (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0) (K (LL 0 (m_fs md0) [])).
Proof.
intros lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK L0 A0 regs0 mem0 md0 p pl b b' c0 lvl v40 v41 v43 K
  HP HPa HRK0 RESF Hf HR R40 R41 B40 B41 Hc Hl HW4 cE next0 sites Hall HK.
destruct (entry_invPV_gen API TABS L0 A0 regs0 mem0 md0 p 0 pl b' c0 lvl v40 v41 v43 0 0 HPa Hf ltac:(lia)
  ltac:(lia) ltac:(lia) HR R40 R41 B40 B41 Hc Hl) as (HI & Hid & _ & Hsp0 & Hsv).
set (E0 := l_envP regs0 fp_regs v40 v41 v43 pl).
pose proof (rel_entryL API AX L0 A0 regs0 mem0 md0 p 0 pl b 0 0 c0 lvl E0 HP Hsp0) as HRel.
set (T := K (LL 0 (m_fs md0) [])).
set (IL := ILWB API E0 mem0 md0 L0 A0 [] LIB_STACK).
set (RKs := RKsB hmax Lm Ub).
set (n := length sites).
set (w0 := (mkCfg (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)) md0, (L0, A0)) : Wd).
set (at_ := fun (bb : ZB) (w : Wd) => match bb with
  | ZE => w = w0
  | ZC i => exists s, nth_error sites i = Some s /\
      let '(_, J, k, g, _, _, _) := s in sym_at IL RKs (ed E0) J k g w
  | ZR i => exists s, nth_error sites i = Some s /\
      let '(r, J, k, g, ra, _, _) := s in sym_at IL RKs (ed E0) (s_ret r J ra k) (s_k r k) (s_g r J ra k g) w
  end).
set (mu := fun (bb : ZB) (w : Wd) => match bb with
  | ZE => (2 * n + 2)%nat | ZC i => (2 * (n - i))%nat | ZR i => (2 * (n - i) - 1)%nat end).
set (ends := fun (bb bb' : ZB) => match bb with
  | ZE => exists j, bb' = ZC j
  | ZC i => bb' = ZR i
  | ZR i => exists j, (i < j)%nat /\ bb' = ZC j
  end).
(* what the one computation says, site by site *)
assert (Hsite : forall fx' i s, nth_error sites i = Some s ->
  @seg_ok fx' lin thr thrc N xs d Mg sites i s = true).
{ intros fx' i s Hn. specialize (Hall fx'). unfold all_ok in Hall. apply andb_prop in Hall as [_ Hall].
  rewrite forallb_forall in Hall.
  assert (Hi : (i < length sites)%nat) by (apply nth_error_Some; rewrite Hn; discriminate).
  specialize (Hall i ltac:(apply in_seq; lia)). rewrite Hn in Hall. exact Hall. }
(* the targets of a segment land in call boundaries *)
assert (Hout : forall (cond : nat -> Prop) next, (forall j, In j next -> cond j /\ (j < n)%nat) ->
  Forall (fun x => let '(J', k', g') := x in (KLR <= k')%nat /\
    forall w', sym_at IL RKs (ed E0) J' k' g' w' -> exists j, cond j /\ at_ (ZC j) w') (pats sites next)).
{ intros cond next Hnx. unfold pats. rewrite Forall_map. rewrite Forall_forall. intros j Hj.
  destruct (Hnx j Hj) as (Hcj & Hjn).
  destruct (nth_error sites j) as [s|] eqn:Hs; [|apply nth_error_None in Hs; fold n in Hs; lia].
  rewrite (nth_indep _ pat0 (s_pat s)) by (rewrite length_map; fold n; exact Hjn).
  rewrite (nth_error_nth (map s_pat sites) j (s_pat s) (map_nth_error s_pat j sites Hs)).
  pose proof (Hsite fx j s Hs) as Hk. destruct s as [[[[[[r J] k] g] ra] c] nx]. cbn [s_pat].
  unfold seg_ok in Hk. repeat rewrite andb_true_iff in Hk. destruct Hk as (((((((_ & _) & _) & _) & _) & _) & Hk) & _).
  apply Nat.leb_le in Hk. split; [exact Hk|].
  intros w' Hw'. exists j. split; [exact Hcj|]. cbn [at_]. exists (r, J, k, g, ra, c, nx). split; [exact Hs | exact Hw']. }
pose proof (leafP_KW API hmax Lm Ub L0 A0 regs0 mem0 md0 p 0 pl b E0 K HP Hsp0 Hsv HW4 RESF HK) as LEAFKW.
set (PKW := piece_of_driveKW API AX PMRA TABS RN lin thr thrc N xs d hmax Lm sb Ub Mg HLm HLN Hsb Hsbh Hhm ROOMK
  E0 mem0 md0 L0 A0 [] LIB_STACK T leafP LEAFKW ZB at_ nat lt mu).
assert (HP1 : forall bb, Piece Wd (GoodV T) ZB at_ nat lt mu bb (ends bb)).
{ intros [|i|i].
  - (* the entry segment *)
    pose proof (Hall fx) as Ha. unfold all_ok in Ha. repeat rewrite andb_true_iff in Ha.
    destruct Ha as ((((Vc & Hlr) & Hlv) & Hn0) & _). apply Nat.leb_le in Hlv. rewrite forallb_forall in Hn0.
    apply (PKW ZE (ends ZE) (ed E0) cE (pats sites next0) _ _ _ Vc (conj Hlr Hlv)).
    + intros w Hw. change (w = w0) in Hw. subst w. exists E0, (mkst regs0 (Z_to_bv 64 LIBPC) mem0 (seg_rom zsegs)), md0.
      split; [reflexivity|]. split; [reflexivity|]. split.
      * split; [split; [exact HI | exact Hid]|].
        split; [exact HRel|]. split; [intros n0 _; reflexivity|]. split; [unfold KLR, NativeWorld.Exp.DrvGen.K0; lia|].
        cbn [gbx map length]. change (snd (snd w0)) with A0. lia.
      * split; [change (snd (snd w0)) with A0; exact HRK0 | unfold KLR, NativeWorld.Exp.DrvGen.K0; lia].
    + intros w _.
      pose proof (Hout (fun _ => True) next0 (fun j Hj => conj I (proj1 (Nat.ltb_lt _ _) (Hn0 j Hj)))) as HF.
      eapply Forall_impl; [|exact HF]. intros [[J' k'] g'] (Hk' & Hx). split; [exact Hk'|].
      intros w' Hw'. destruct (Hx w' Hw') as (j & _ & Hat). exists (ZC j). split; [exists j; reflexivity|].
      split; [exact Hat|]. cbn [mu]. lia.
  - (* the call: the contract, through SkCut.call_piece *)
    apply (call_piece Wd TSet (fun w T' => realizes zsegs (fst w) T') (at_ (ZC i)) (fun _ w' => at_ (ZR i) w') T
      ZB at_ nat lt mu (ZC i) (ends (ZC i))).
    + intros T' w (s & Hs & Hw) Kc. destruct s as [[[[[[r J] k] g] ra] c] nx].
      destruct Hw as (E & ms & md & Hcw & HD & HIw & HRw & Hkw).
      pose proof (Hsite fx i _ Hs) as Hk. unfold seg_ok in Hk. repeat rewrite andb_true_iff in Hk.
      destruct Hk as (((((((Hck & Hlg) & Hrq) & _) & _) & _) & _) & _).
      cbn beta. rewrite Hcw.
      destruct Hck as [Hlt Hck]. apply Nat.ltb_lt in Hlt.
      assert (Hrok : srule2_ok API (rl r)).
      { rewrite Forall_forall in RULES. apply RULES. unfold rl. apply nth_In. exact Hlt. }
      destruct Hrok as (Hmono & Hrule).
      apply Nat.leb_le in Hlg. apply req_okb_ok in Hrq.
      apply (Hrule E0 mem0 md0 L0 A0 [] LIB_STACK E J ms md (fst (snd w)) (snd (snd w)) g k ra T' hmax Lm sb Ub Mg N HIw Hck
        (conj HLm (conj HLN (conj Hsb (conj Hsbh (conj Hhm ROOMK))))) HRw Hlg Hrq).
      intros E' ms' md' L' A' HA HI' HRK'.
      apply (Kc (mkCfg ms' md', (L', A'))).
      exists (r, J, k, g, ra, c, nx). split; [exact Hs|]. exists E', ms', md'.
      split; [reflexivity|]. split; [rewrite (proj2 HA); exact HD|]. split; [exact HI'|].
      split; [exact HRK' | unfold s_k; pose proof (Hmono k); lia].
    + intros w Hw. exact Hw.
    + intros w w' (s & Hs & _) Hw'. exists (ZR i). split; [reflexivity|]. split; [exact Hw'|].
      assert (Hi : (i < n)%nat) by (apply nth_error_Some; rewrite Hs; discriminate). cbn [mu]. lia.
  - (* the segment after the return *)
    intros w Hat Hb. pose proof Hat as (s & Hs & Hw). destruct s as [[[[[[r J] k] g] ra] c] nx].
    pose proof (Hsite fx i _ Hs) as Hk. unfold seg_ok in Hk. repeat rewrite andb_true_iff in Hk.
    destruct Hk as (((((((_ & _) & _) & Vc) & Hlr) & Hlv) & _) & Hnx). apply Nat.leb_le in Hlv. rewrite forallb_forall in Hnx.
    assert (Hi : (i < n)%nat) by (apply nth_error_Some; rewrite Hs; discriminate).
    refine (PKW (ZR i) (ends (ZR i)) (ed E0) c (pats sites nx) _ _ _ Vc (conj Hlr Hlv) _ _ w Hat Hb).
    + intros w1 (s1 & Hs1 & Hw1). rewrite Hs in Hs1. injection Hs1 as <-. exact Hw1.
    + intros w1 _.
      pose proof (Hout (fun j => (i < j)%nat) nx (fun j Hj =>
        let H := Hnx j Hj in conj (proj1 (Nat.ltb_lt _ _) (proj1 (andb_prop _ _ H))) (proj1 (Nat.ltb_lt _ _) (proj2 (andb_prop _ _ H))))) as HF.
      eapply Forall_impl; [|exact HF]. intros [[J' k'] g'] (Hk' & Hx). split; [exact Hk'|].
      intros w' Hw'. destruct (Hx w' Hw') as (j & Hij & Hatj). exists (ZC j). split; [exists j; split; [exact Hij | reflexivity]|].
      split; [exact Hatj|]. cbn [mu]. lia. }
exact (cut_sound Wd (GoodV T) ZB at_ nat lt lt_wf mu ends HP1 ZE w0 eq_refl).
Qed.
End t.
End G.
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
