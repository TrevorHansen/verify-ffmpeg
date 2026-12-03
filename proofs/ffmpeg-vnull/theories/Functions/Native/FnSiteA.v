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
Require NativeWorld.FnPc.FnSite.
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
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.ZImage.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation HA1 := (@NativeWorld.Lib.Reusable.YN1f.HA1 native_image_ctx) (only parsing).
Local Notation HI := (@NativeWorld.Lib.Reusable.YN1u.HI native_image_ctx) (only parsing).
Local Notation HW := (@NativeWorld.Lib.Reusable.YN08.HW native_image_ctx) (only parsing).
Local Notation HW' := (@NativeWorld.Lib.Reusable.YN06.HW' native_image_ctx) (only parsing).
Local Notation Hctx := (@NativeWorld.Lib.Reusable.YN1s.Hctx native_image_ctx) (only parsing).
Local Notation Hin := (@NativeWorld.Exp.ReaW09.Hin native_image_ctx) (only parsing).
Local Notation Hn62 := (@NativeWorld.Exp.ReaW06.Hn62 native_image_ctx) (only parsing).
Local Notation InvLW := (@NativeWorld.Exp.DrvLRSoundW.InvLW native_image_ctx) (only parsing).
Local Notation P5 := (@NativeWorld.Exp.ReaY02.P5 native_image_ctx) (only parsing).
Local Notation RelL := (@NativeWorld.Exp.DrvLRRel.RelL native_image_ctx) (only parsing).
Local Notation S1 := (@NativeWorld.Exp.ReaW0e.S1 native_image_ctx) (only parsing).
Local Notation S2 := (@NativeWorld.Exp.ReaW0e.S2 native_image_ctx) (only parsing).
Local Notation S3 := (@NativeWorld.Exp.ReaW0e.S3 native_image_ctx) (only parsing).
Local Notation S4 := (@NativeWorld.Exp.ReaW0e.S4 native_image_ctx) (only parsing).
Local Notation S5 := (@NativeWorld.Exp.ReaW0e.S5 native_image_ctx) (only parsing).
Local Notation S7 := (@NativeWorld.Exp.ReaW0e.S7 native_image_ctx) (only parsing).
Local Notation X2 := (@NativeWorld.Lib.Reusable.YN1u.X2 native_image_ctx) (only parsing).
Local Notation abi_pre := (@NativeWorld.FnPc.FnForm2.abi_pre native_image_ctx) (only parsing).
Local Notation block_sep_check_mono := (@NativeWorld.Exp.Drv6S1.block_sep_check_mono native_image_ctx) (only parsing).
Local Notation blocks_mid_distinct := (@NativeWorld.Exp.DrvPostS.blocks_mid_distinct native_image_ctx) (only parsing).
Local Notation bytes_zero := (@NativeWorld.FnPc.FnForm.bytes_zero native_image_ctx) (only parsing).
Local Notation errno_low := (@NativeWorld.Exp.PostK.errno_low native_image_ctx) (only parsing).
Local Notation errno_r_img := (@NativeWorld.Exp.DrvFRel.errno_r_img native_image_ctx) (only parsing).
Local Notation errno_v := (@NativeWorld.Exp.LeafRel.errno_v native_image_ctx) (only parsing).
Local Notation f_at := (@NativeWorld.FnPc.FnForm.f_at native_image_ctx) (only parsing).
Local Notation f_entry := (@NativeWorld.FnPc.FnForm.f_entry native_image_ctx) (only parsing).
Local Notation fc_holds_use := (@NativeWorld.FnPc.FnForm.fc_holds_use native_image_ctx) (only parsing).
Local Notation fc_pre := (@NativeWorld.Lib.Reusable.YN08.fc_pre native_image_ctx) (only parsing).
Local Notation frame_writableL := (@NativeWorld.Exp.DrvLRRel.frame_writableL native_image_ctx) (only parsing).
Local Notation hframe := (@NativeWorld.FnPc.FnForm2.hframe native_image_ctx) (only parsing).
Local Notation hframe_call_post_k := (@NativeWorld.FnPc.FnSiteF.hframe_call_post_k native_image_ctx) (only parsing).
Local Notation hzero := (@NativeWorld.FnPc.FnForm2.hzero native_image_ctx) (only parsing).
Local Notation newblk_okL := (@NativeWorld.Exp.DrvLRRel.newblk_okL native_image_ctx) (only parsing).
Local Notation protL := (@NativeWorld.Exp.DrvLRRel.protL native_image_ctx) (only parsing).
Local Notation rel_wrL_v := (@NativeWorld.FnPc.FnSiteG.rel_wrL_v native_image_ctx) (only parsing).
Local Notation s_holds := (@NativeWorld.FnPc.FnForm2.s_holds native_image_ctx) (only parsing).
Local Notation to_fc := (@NativeWorld.FnPc.FnForm2.to_fc native_image_ctx) (only parsing).
Local Notation vis_eq := (@NativeWorld.FnPc.FnSiteG.vis_eq native_image_ctx) (only parsing).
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
From NativeWorld.Lib.Reusable Require YN0i.
From NativeWorld.FnPc Require Import FnSite FnForm FnAvFreep2 FnSiteR FnForm2 FnChl FnSiteG.
From NativeWorld.FnPc Require Import FnSiteF.
(* FnSiteA (2026-11-13, site-alloc job): the generic call rule for summary contracts, class A ("allocates exactly
   one new block and returns its address in a0").  The allocating counterpart of FnSiteF.gsiteF.
   rel_allocL   the relation to the harness entry across a call that adds one ghost block (the kit's rel_pmL /
                rel_rnL without their posix_memalign / realloc specific parts: no slot, no statics).
   gsiteA       for ANY summary contract S with s_holds S PC and any adapter N with as_ok N: at a state that passes
                gsiteA_check and whose allocator state grants the request (ok04 mgrant (malloc n A), the kit's room
                form), continuations are entered at the return pattern: caller-saved registers fresh, a0 the fresh
                atom k+4 whose value is the new block's address, the new block a region of n bytes (zero bytes if
                the adapter says so) with the kit's block fact, the ghost heap extended by (k+4, n); and the
                continuation is given the allocator path cpath (malloc n A) tr (Some q, A') with the live-list
                split, which is what the kit's RK_malloc consumes. *)

Section m. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Variables (E0 : env) (mem0 : word -> option byte) (md0 : Model) (L0 : layout) (A0 : astate) (gb0 : list (nat * Z)).
Variable STK : Z.

Lemma rel_allocL : forall E E' rs rs' m1 m' md md' L L' A A' gb k k' kn q n lo hi,
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E rs m1 md L A gb k -> HeapInv E L A gb k ->
env_agree k E E' -> (k <= k')%nat ->
MR L' A' m' md' -> WF A' ->
(exists b1 b2, user_blocks A' = b1 ++ (q, n) :: b2 /\ user_blocks A = b1 ++ b2) ->
bv_unsigned (ew E' kn) = ptr_addr L' q ->
(exists vm', md' = with_vmmaps vm' md) ->
(forall p sz, In (p, sz) (user_blocks A) -> In (p, sz) (user_blocks A') /\ ptr_addr L' p = ptr_addr L p) ->
(forall p sz i, In (p, sz) (user_blocks A) -> 0 <= i < sz ->
  mbyte zsegs m' (ptr_addr L p + i) = mbyte zsegs m1 (ptr_addr L p + i)) ->
(forall a, lo <= a < hi -> in_wrange E rs a) ->
(forall a, (alloc_ceiling <= a < 2 ^ 64 \/ (in_img B a /\ ~ static_owned B a /\ ~ (ms_ctx B <= a < ms_ctx B + CTX_SIZE))) ->
  ~ (lo <= a < hi) -> ~ (errno_addr B <= a < errno_addr B + 4) ->
  mbyte zsegs m' a = mbyte zsegs m1 a /\ (writable_at zsegs m1 a <-> writable_at zsegs m' a)) ->
(forall a, (lo <= a < hi) \/ (errno_addr B <= a < errno_addr B + 4) -> writable_at zsegs m' a) ->
(forall a, in_wrange E' rs' a -> in_wrange E rs a \/ ptr_addr L' q <= a < ptr_addr L' q + n) ->
RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' rs' m' md' L' A' ((kn, n) :: gb) k'.
Proof.
intros E E' rs rs' m1 m' md md' L L' A A' gb k k' kn q n lo hi
  (HM0 & HST & Hsp0 & Hk & HE & HMD & HEB & HGB & HP & HB & HS & HWR) (HH1 & HND & HDA) HA2 Hkk HMR' HW'
  (b1 & b2 & Hb1 & Hb2) Hqa Hvm Hkeep Hbk CALLEE FA FS HWsub.
pose proof alloc_ceiling_val as ACV. pose proof ceil_v as CV. pose proof errno_v as EV.
assert (Hin' : In (q, n) (user_blocks A')) by (rewrite Hb1; apply in_or_app; right; left; reflexivity).
assert (HEB' : forall q0 sz0, In (q0, sz0) (user_blocks A0) -> okbL E0 L0 gb0 q0 ->
  In (q0, sz0) (user_blocks A') /\ ptr_addr L' q0 = ptr_addr L0 q0).
{ intros q0 sz0 Hq0 Hok. destruct (HEB q0 sz0 Hq0 Hok) as (H1 & H2). destruct (Hkeep q0 sz0 H1) as (H3 & H4).
  split; [exact H3 | congruence]. }
assert (Hqn : ~ keptL E0 L0 A0 gb0 q)
  by exact (notkept_newL E0 L0 A0 gb0 A A' b1 b2 q n HW' Hb1 Hb2 (fun q0 sz0 Hq0 Hok => proj1 (HEB q0 sz0 Hq0 Hok))).
assert (NE : forall a, protL E0 gb0 STK a -> ~ (errno_addr B <= a < errno_addr B + 4)).
{ intros a [(X & _)|(_ & _ & _ & X)] Y; [lia | apply X; right; left; exact Y]. }
split; [exact HM0|]. split; [exact HST|]. split; [exact Hsp0|]. split; [lia|].
split.
{ destruct HE as [HE1 HE2]. destruct HA2 as [HA1 HA2']. split; [| congruence].
  intros n0 Hn0. rewrite (HA1 n0 ltac:(lia)). exact (HE1 n0 Hn0). }
split; [destruct HMD as (vm & ->); destruct Hvm as (vm' & ->); exists vm'; apply with_vmmaps_twice|].
split; [exact HEB'|].
split.
{ intros a s [Ea|Hin].
  - injection Ea as <- <-. exists q. split; [exact Hin'|]. split; [symmetry; exact Hqa | exact Hqn].
  - destruct (HGB a s Hin) as (p & Hp & Hpa & Hpn). destruct (Hkeep p s Hp) as (Hp' & Hpa').
    exists p. split; [exact Hp'|]. split; [| exact Hpn]. rewrite Hpa', Hpa. rewrite (proj1 HA2 a (proj1 (HH1 a s Hin))).
    reflexivity. }
split.
{ intros a Ha. destruct (HP a Ha) as [H1 H2].
  assert (Hnc : ~ (lo <= a < hi)) by (intros X; exact (proj1 (HWR a (CALLEE a X)) Ha)).
  assert (Hc : alloc_ceiling <= a < 2 ^ 64 \/ (in_img B a /\ ~ static_owned B a /\ ~ (ms_ctx B <= a < ms_ctx B + CTX_SIZE)))
    by (destruct Ha as [(X & _)|(X1 & X2 & X3 & _)]; [left; exact X | right; auto]).
  destruct (FA a Hc Hnc (NE a Ha)) as [F1 F2]. rewrite F1. split; [exact H1|]. rewrite H2. exact F2. }
split.
{ intros a Ha. destruct Ha as (q0 & sz0 & Hq0 & Hok & Ha). destruct (HEB q0 sz0 Hq0 Hok) as (H1 & H2).
  replace a with (ptr_addr L q0 + (a - ptr_addr L q0)) by lia.
  rewrite (Hbk q0 sz0 (a - ptr_addr L q0) H1 ltac:(lia)).
  replace (ptr_addr L q0 + (a - ptr_addr L q0)) with a by lia. apply HB. exists q0, sz0. auto. }
split.
{ apply (frame_writableL E0 STK m1 m' lo hi (fun _ => False) HST Hsp0 HS); [| exact FS | intros a []| intros a; right; intros []].
  intros a Ha Hx Hy _. exact (FA a Ha Hx Hy). }
intros a Ha. destruct (HWsub a Ha) as [X|X]; [exact (HWR a X)|].
exact (newblk_okL API AX E0 L0 A0 gb0 STK L' A' m' md' q n a HMR' Hin' Hqn HEB' X).
Qed.

Section rule.
(* the kit's table hypothesis (FnTable4 / VsFullFn5: vnull_TABS): the image's constant tables are readable *)
Hypothesis TABS : forall L A m md E, MR L A m md -> chunk_ok zsegs E m 0 (mkChunk TDEB (CImg TLEN)).
Variable Args : Type.
Variable S : scontract Args.
Variable PC : Z.
Hypothesis SH : s_holds API S PC.
Hypothesis STK0 : 0 <= sc_stk S.

(* the per-contract part: the site check, the memory pattern after the contract's footprint writes (before the
   allocation), the size of the new block (computed from the symbolic state), and whether its bytes are zero *)
Record asite := ASt {
  as_chk : sstate -> list (nat * sv) -> nat -> bool;
  as_mem : sstate -> smem;
  as_n : sstate -> Z;
  as_zero : bool }.
Definition a_chunks (N : asite) (ss : sstate) : list chunk :=
  if as_zero N then [mkChunk 0 (CZero (as_n N ss))] else [].
(* the adapter's obligation.  The room is given: the allocator state grants the request (ok04 mgrant). *)
Definition as_ok (N : asite) : Prop :=
  forall E ss ms md L A gs k sp,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  ss_pc ss = PC ->
  call_pre_k B MR (sc_stk S) L A (ms_regs ms) (ms_mem ms) md ->
  sr_get (ss_regs ss) 2 = SOff 0 sp -> spZ (ms_regs ms) = bv_unsigned (ew E 0) + sp ->
  as_chk N ss gs k = true ->
  ok04 mgrant (malloc (as_n N ss) A) ->
  exists (a : Args) (mem1 : word -> option byte),
    arg_regs (ms_regs ms) (sc_a S a) /\
    (forall x, sc_fp S (HS L A (ms_mem ms) md) a x -> ~ scratch_k B (sc_stk S) (ms_regs ms) x) /\
    sc_pre S (HS L A (ms_mem ms) md) a /\
    mem_ok zsegs E mem1 (as_mem N ss) /\ wdom (as_mem N ss) (ss_mem ss) /\
    (forall x, 0 <= x < 2 ^ 64 -> ~ in_wrange E (ss_mem ss) x -> vis_eq (ms_mem ms) mem1 x) /\
    (forall x, 0 <= x < 2 ^ 64 -> writable_at zsegs (ms_mem ms) x -> writable_at zsegs mem1 x) /\
    MR L A mem1 md /\
    (forall h' r, sc_ret S (HS L A (ms_mem ms) md) a h' r ->
       exists q, hframe (fun _ => False) (fun _ => False) (HS L A mem1 md) h' /\
         heap_steps [HAlloc q (as_n N ss)] A (h_A h') /\ r = ptr_addr (h_L h') q /\
         (as_zero N = true -> hzero h' r (as_n N ss))) /\
    (forall h' xpc, ~ sc_exit S (HS L A (ms_mem ms) md) a h' xpc).

Variable N : asite.
Hypothesis NOK : as_ok N.

Definition a_l1 (ss : sstate) (sp : Z) : list (nat * YP09.region) := precall DKEEP sp (sc_stk S) (as_mem N ss).
(* the caller's regions after the call: the callee's stack area cut out, the image's constant tables put back *)
Definition a_rt (ss : sstate) (sp : Z) : smem :=
  match add_tabs (map snd (a_l1 ss sp)) with Some rt => rt | None => map snd (a_l1 ss sp) end.
Definition a_blk (ss : sstate) (k : nat) : YP09.region := wblock_region (k + 4) (as_n N ss) (a_chunks N ss).
Definition a_facts (ss : sstate) (k : nat) : facts :=
  mkFacts (((k + 4)%nat, blk_fact) :: f_atoms (ss_facts ss)) (f_conds (ss_facts ss)) (f_alias (ss_facts ss)).
Definition gsiteA_check (ss : sstate) (gs : list (nat * sv)) (ra sp : Z) (k : nat) : bool :=
  (ss_pc ss =? PC) && match ss_resv ss with None => true | Some _ => false end &&
  sv_eqb (sr_get (ss_regs ss) 1) (SLit ra) && call_pre_check_k B (sc_stk S) ss sp &&
  ss_atoms_lt k ss && regs_atoms_lt k (ss_fregs ss) && gs_atoms_lt k gs &&
  keep_check (B_nohw B) DKEEP && ss_atoms_lt k (with_mem ss (as_mem N ss)) &&
  relayout_ok zsegs (as_mem N ss) (a_l1 ss sp) && mem_atoms_lt k (map snd (a_l1 ss sp)) &&
  call_frame_check (ss_facts ss) sp (sc_stk S) DKEEP [(errno_addr B, errno_addr B + 4)]
    (gbL (ss_facts ss) gs) (map snd (a_l1 ss sp)) &&
  (0 <? as_n N ss) && (as_n N ss <? 2 ^ 62) &&
  block_sep_check B (a_facts ss k) (gbL (ss_facts ss) gs) (a_rt ss sp) &&
  forallb (chunk_inside (a_blk ss k)) (a_chunks N ss) &&
  as_chk N ss gs k.
Definition gsiteA_state (ss : sstate) (ra sp : Z) (k : nat) : sstate :=
  mkSST ra (sr_sets (ss_regs ss) (junk_upd k caller_saved)) (ss_fregs ss) (a_blk ss k :: a_rt ss sp) None
    (a_facts ss k).
Definition gsiteA_gs (ss : sstate) (k : nat) (gs : list (nat * sv)) : list (nat * sv) :=
  ((k + 4)%nat, SLit (as_n N ss)) :: gs.

Theorem gsiteA : forall E ss ms md L A gs k ra sp T,
  InvLW API E0 mem0 md0 L0 A0 gb0 STK E ss ms md L A (gbx E gs) k ->
  gsiteA_check ss gs ra sp k = true ->
  ok04 mgrant (malloc (as_n N ss) A) ->
  (forall E' ms' md' L' A', env_agree k E E' ->
     InvLW API E0 mem0 md0 L0 A0 gb0 STK E' (gsiteA_state ss ra sp k) ms' md' L' A' (gbx E' (gsiteA_gs ss k gs)) (k + KSTEP) ->
     (exists tr q, cpath (malloc (as_n N ss) A) tr (Some q, A') /\ WF A' /\
        exists b1 b2, user_blocks A' = b1 ++ (q, as_n N ss) :: b2 /\ user_blocks A = b1 ++ b2) ->
     realizes zsegs (mkCfg ms' md') T) ->
  realizes zsegs (mkCfg ms md) T.
Proof.
intros E ss ms md L A gs k ra sp T HI Hck Hok HK.
pose proof HI as (((HS & HSA & HMR & HW & HB & HH) & Hid) & HRel & HSV & HKL & HCN).
unfold gsiteA_check in Hck. repeat rewrite andb_true_iff in Hck.
destruct Hck as ((((((((((((((((Hpc & Hrv) & Hra) & Hcpk) & Hat) & Hfat) & Hga) & Hkc) & Hat1) & Hrl) & Hma) & Hcf0) & Hn0) & Hn62) & Hsep0) & Hci) & Hns).
apply Z.eqb_eq in Hpc. apply sv_eqb_eq in Hra. apply Z.ltb_lt in Hn0. apply Z.ltb_lt in Hn62.
destruct (ss_resv ss) eqn:Hrv'; [discriminate|]. clear Hrv.
pose proof HS as (_ & _ & _ & _ & Hfrm & _ & Hregs & HM & HG).
set (n := as_n N ss) in *.
set (gb := gbx E gs) in *.
pose proof (gbL_le E _ gs HG) as Hle.
pose proof (call_frame_check_mono _ _ Hle _ _ _ _ _ _ Hcf0) as Hcf.
pose proof (block_sep_check_mono _ _ Hle _ _ Hsep0) as Hsep.
pose proof (st_okF_mkst zsegs E ss ms HS Hrv') as Hshape. rewrite Hpc in Hshape.
pose proof (st_okF_to_legacy zsegs E ss ms HS) as HSl.
set (stk := sc_stk S) in *.
destruct (@call_pre_intro_k (fp_of ms) rc B MR stk STK0 E ss ms L A md sp HSl HSA HMR HW HB
  ltac:(intros Hf; rewrite Hid in Hf; discriminate) Hcpk) as (Hcpre & Hsp & Hsplo).
set (regs := ms_regs ms) in *. set (mem := ms_mem ms) in *.
assert (G1 : getr regs 1%bv = Z_to_bv 64 ra).
{ unfold regs. rewrite (Hregs 1%bv). change (sr_get (ss_regs ss) 1%bv) with (sr_get (ss_regs ss) 1). rewrite Hra. reflexivity. }
pose proof alloc_ceiling_val as ACV. pose proof NativeWorld.Exp.PostK.errno_low as ELO.
set (lo := bv_unsigned (ew E 0) + sp - stk). set (hi := bv_unsigned (ew E 0) + sp).
assert (SPE : spZ regs = bv_unsigned (ew E 0) + sp) by exact Hsp.
assert (CALLEE : forall a, lo <= a < hi -> in_wrange E (ss_mem ss) a).
{ intros a Ha. pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as (((((_ & _) & _) & _) & Hst) & _).
  apply existsb_exists in Hst as (r & Hin & Hc). repeat rewrite andb_true_iff in Hc. destruct Hc as ((Hb & H1) & H2).
  apply obase_eqb_eq in Hb. apply Z.leb_le in H1. apply Z.leb_le in H2.
  apply (frame_wr E0 E _ r (sp - stk) sp a Hin Hb H1 H2). unfold lo, hi in Ha. lia. }
assert (Hsp2 : sr_get (ss_regs ss) 2 = SOff 0 sp).
{ pose proof Hcpk as Hc. unfold call_pre_check_k in Hc. repeat rewrite andb_true_iff in Hc.
  destruct Hc as ((((((Hc & _) & _) & _) & _) & _) & _). exact (sv_eqb_eq _ _ Hc). }
destruct (NOK E ss ms md L A gs k sp HI Hpc Hcpre Hsp2 Hsp Hns Hok)
  as (a & mem1 & Harg & Hfp & Hpre & HM1 & Hdom & Hv1 & Hw1 & HMR1 & Hretv & Hnox).
fold regs mem n in Harg, Hfp, Hpre, Hv1, Hw1, Hretv, Hnox.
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
destruct Hret as (Hstd & Hscrw & h' & Hoffs & Hsret).
destruct (Hretv h' _ Hsret) as (q & Hhf & Hheap & Hr & Hz).
cbn [heap_steps] in Hheap. destruct Hheap as (tr & A1 & _ & Hcp & HW1 & Hsplit & EA1).
pose proof Hoffs as (EL' & EA' & _). cbn [s_A s_L] in EA', EL'. rewrite EA' in EA1. clear EA'. subst A1.
rewrite EL' in Hr.
pose proof (hframe_call_post_k API AX stk (fun _ => False) (fp_of ms) L A regs mem mem1 md fx' L' A' regs' mem' md' h'
  Hsplo HMR1 Hstd Hscrw Hoffs Hhf) as Hpost.
pose proof Hstd as ((Hfk & Hfz) & _ & _). cbn [s_fx] in Hfk, Hfz.
pose proof Hpost as (HMR' & HW' & HB' & _ & Hstab & Hpres & Hvm & Hfr & Hbk & _).
unfold NativeWorld.FnPc.FnForm.f_at, s. cbn [s_fx s_L s_A s_regs s_mem s_md]. rewrite G1.
pose proof HH as (HH1 & HND & HDA).
destruct Hsplit as (b1 & b2 & Hb1 & Hb2).
assert (Hincl : forall p sz, In (p, sz) (user_blocks A) -> In (p, sz) (user_blocks A')).
{ intros p sz Hp. rewrite Hb1. rewrite Hb2 in Hp. apply in_app_iff in Hp. apply in_app_iff.
  destruct Hp as [Hp|Hp]; [left; exact Hp | right; right; exact Hp]. }
assert (Hkeep : forall p sz, In (p, sz) (user_blocks A) -> In (p, sz) (user_blocks A') /\ ptr_addr L' p = ptr_addr L p).
{ intros p sz Hp. split; [exact (Hincl p sz Hp) | exact (Hstab p sz Hp (Hincl p sz Hp))]. }
(* the state with the footprint writes, then the kit's call lemma *)
rewrite Hshape in HSl. fold regs mem in HSl.
assert (HS1 : @st_ok zsegs (fp_of ms) E (with_mem ss (as_mem N ss)) (@mkst (fp_of ms) regs (Z_to_bv 64 PC) mem1 (seg_rom zsegs))).
{ destruct HSl as (S1 & S2 & S3 & S4 & S5 & S6 & S7 & _ & S9).
  split; [exact S1|]. split; [exact S2|]. split; [exact S3|]. split; [exact S4|]. split; [exact S5|]. split; [exact S6|].
  split; [exact S7|]. split; [exact HM1 | exact S9]. }
pose proof (@st_ok_after_call_k (fp_of ms) rc B MR LAWS AX stk k E (with_mem ss (as_mem N ss)) regs (Z_to_bv 64 PC) mem1 md
  (fun _ => False) L A L' A' regs' mem' md' sp ra DKEEP gb (a_l1 ss sp)
  HS1 HSA Hat1 HMR1 Hpost Hkc ltac:(lia) Hsp Hsplo ltac:(intros x [])
  ltac:(intros n0 sz Hn0x; destruct (HH1 n0 sz Hn0x) as (_ & _ & q0 & Hq0 & Hq0a); exists q0; split; [exact Hq0|]; split; [exact (Hincl q0 sz Hq0) | exact Hq0a])
  Hrl Hma Hcf Hra) as HSP.
rewrite G1 in HSP.
set (E' := havoc E k (map (getr regs') caller_saved)) in *.
assert (HA : env_agree k E E') by apply env_agree_havoc.
destruct HSP as (P1 & P2 & P3 & P4 & P5 & P6 & Hregs' & HM2 & HG2).
cbn [ms_regs ms_mem mkst ss_regs ss_mem ss_facts with_mem] in Hregs', HM2, HG2.
(* the new block *)
assert (Hqin : In (q, n) (user_blocks A')) by (rewrite Hb1; apply in_or_app; right; left; reflexivity).
destruct (mr_blocks B MR LAWS L' A' mem' md' q n 0 HMR' Hqin ltac:(lia)) as (_ & Hq1 & Hq2 & _).
pose proof (mr_blocks_aligned B MR LAWS L' A' mem' md' q n HMR' Hqin) as Hal.
assert (Hew4 : bv_unsigned (ew E' (k + 4)) = ptr_addr L' q).
{ unfold E'. rewrite (ew_havoc_new E k _ 4 (Z_to_bv 64 0)) by (cbn; lia). cbn [nth map caller_saved].
  rewrite <- Hr. reflexivity. }
assert (NS1 : forall x, x < alloc_ceiling -> ~ in_img B x -> ~ scratch_k B stk regs x).
{ intros x Hx Hni Hs0. unfold scratch_k in Hs0. destruct Hs0 as [Hs0|Hs0]; [lia | exact (Hni (proj1 (NativeWorld.Exp.DrvFRel.errno_r_img x Hs0)))]. }
assert (Hchunks : Forall (chunk_ok zsegs E' mem' (ptr_addr L' q)) (a_chunks N ss)).
{ unfold a_chunks. destruct (as_zero N) eqn:Hzr; [|constructor].
  constructor; [|constructor]. intros i Hi. cbn [c_len c_off c_val cv_len] in Hi |- *.
  exists (Z_to_bv 8 0). split; [reflexivity|].
  assert (Hni : ~ in_img B (ptr_addr L' q + i)) by (apply (ax_blocks_img AX L' A' mem' md' q n i HMR' Hqin); lia).
  destruct (mr_blocks B MR LAWS L' A' mem' md' q n i HMR' Hqin ltac:(lia)) as (_ & Hi1 & Hi2 & _).
  pose proof Hoffs as (_ & _ & _ & Hoff4). cbn [s_mem s_regs] in Hoff4.
  rewrite Z.add_0_r. rewrite <- (proj1 (Hoff4 (ptr_addr L' q + i) ltac:(lia) (NS1 (ptr_addr L' q + i) ltac:(lia) Hni))).
  specialize (Hz eq_refl). unfold NativeWorld.FnPc.FnForm2.hzero, NativeWorld.FnPc.FnForm.bytes_zero in Hz. rewrite Hr in Hz. exact (Hz i Hi). }
assert (Haf : afact_ok E' (k + 4) blk_fact).
{ unfold afact_ok, blk_fact; cbn [af_lo af_hi af_al2]. rewrite Hew4. split; [lia|]. split; [|lia].
  change (2 ^ 4) with 16. exact Hal. }
assert (HSA' : stack_anchored E' (ss_facts ss)) by exact (stack_anchored_agree_ss k E E' ss HA Hat HSA).
assert (HSA2 : stack_anchored E' (a_facts ss k)).
{ unfold stack_anchored, anchored_atoms, a_facts in *. cbn [f_atoms List.filter] in *.
  replace (CEIL_MIN <=? af_lo blk_fact) with false by (unfold blk_fact; cbn; reflexivity). exact HSA'. }
assert (HG3 : facts_ok E' (a_facts ss k)) by exact (facts_ok_add_atom E' _ _ _ HG2 Haf).
assert (Hold : forall a0 s0, In (a0, s0) gb -> exists p, In (p, s0) (user_blocks A') /\ ptr_addr L' p = bv_unsigned (ew E' a0) /\
  ptr_addr L' p <> ptr_addr L' q /\ (a0 < k)%nat).
{ intros a0 s0 Hin. destruct (HH1 a0 s0 Hin) as (Ha & Hs & p & Hp & Hpa).
  destruct (Hkeep p s0 Hp) as (Hp' & Hpa'). exists p. split; [exact Hp'|]. split; [rewrite Hpa', (proj1 HA a0 Ha); exact Hpa|].
  split; [| exact Ha]. rewrite Hb2 in Hp.
  exact (blocks_mid_distinct API L' A' _ md' b1 b2 q n p s0 HMR' Hb1 Hp ltac:(lia) Hs). }
assert (HM2t : mem_ok zsegs E' mem' (a_rt ss sp)).
{ unfold a_rt. destruct (add_tabs (map snd (a_l1 ss sp))) as [rt|] eqn:Ht; [|exact HM2].
  unfold add_tabs in Ht. destruct (abs_region_index (map snd (a_l1 ss sp)) TDEB 0) as [i|]; [|discriminate].
  exact (add_chunk_at_ok B E' _ _ _ _ _ HM2 Ht (TABS L' A' mem' md' E' HMR')). }
assert (Hwdt : wdom (a_rt ss sp) (map snd (a_l1 ss sp))).
{ unfold a_rt. destruct (add_tabs (map snd (a_l1 ss sp))) as [rt|] eqn:Ht; apply wdom_skel; [exact (add_tabs_skel _ _ Ht) | reflexivity]. }
assert (HM3 : mem_ok zsegs E' mem' (a_blk ss k :: a_rt ss sp)).
{ unfold a_blk. apply (mem_ok_add_wblock B MR LAWS AX E' _ _ (a_facts ss k) L' A' md' q n (k + 4) gb (a_chunks N ss)
    HM2t HG3 HSA2 HMR' Hqin Hew4 ltac:(lia) ltac:(discriminate) Hsep).
  + intros a0 s0 Hin. destruct (Hold a0 s0 Hin) as (p & Hp & Hpa & Hne & _). exists p. split; [exact Hp|]. split; [exact Hpa|].
    intros ->. exact (Hne eq_refl).
  + exact Hchunks.
  + exact Hci. }
assert (HUn : U E' (SLit n) = n) by (unfold U; cbn [sv_denot]; apply u64_id; lia).
assert (Hgx : gbx E' (gsiteA_gs ss k gs) = ((k + 4)%nat, n) :: gb).
{ unfold gsiteA_gs, gb. fold n. cbn [gbx map fst snd]. rewrite HUn. f_equal. exact (gbx_agree k E E' gs HA Hga). }
assert (HEX : forall x, (fun _ : Z => False) x -> False) by (intros x []).
apply (HK E' (@mkst fx' regs' (Z_to_bv 64 ra) mem' (seg_rom zsegs)) md' L' A' HA).
2:{ exists tr, q. split; [exact Hcp|]. split; [exact HW'|]. exists b1, b2. split; assumption. }
(* the relation to the harness entry: the footprint writes, then the call *)
assert (HRel1 : RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E (ss_mem ss) mem1 md L A gb k).
{ apply (rel_wrL_v API AX E0 mem0 md0 L0 A0 gb0 STK E E (ss_mem ss) (ss_mem ss) mem mem1 md L A gb k k HRel HMR HH (env_agree_refl k E) (le_n k)).
  - intros x Hx Hnw _. exact (Hv1 x Hx Hnw).
  - intros x Hx. left. exact Hx.
  - intros x Hx _ _ Hwm. exact (Hw1 x Hx Hwm). }
assert (HRel2 : RelL API E0 mem0 md0 L0 A0 gb0 STK 1 E' (a_blk ss k :: a_rt ss sp) mem' md' L' A' (((k + 4)%nat, n) :: gb) (k + KSTEP)).
{ apply (rel_allocL E E' (ss_mem ss) (a_blk ss k :: a_rt ss sp) mem1 mem' md md' L L' A A' gb k (k + KSTEP) (k + 4) q n lo hi
    HRel1 HH HA (Nat.le_add_r k KSTEP) HMR' HW' (ex_intro _ b1 (ex_intro _ b2 (conj Hb1 Hb2))) Hew4 Hvm Hkeep).
  - intros p sz i Hp Hi. exact (Hbk p sz i Hp (Hincl p sz Hp) Hi).
  - exact CALLEE.
  - intros x Hx Hns0 Hne.
    destruct (Hfr x) as [F1 F2].
    + destruct Hx as [Hx|(Hx & _)]; [left; exact Hx | right; exact Hx].
    + intros Ho. destruct Hx as [Hx|(Hx & Hst & Hctx)].
      * pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR1 Ho). lia.
      * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L A mem1 md x HMR1 Hx Ho)) | exact (Hst Ho)].
    + intros Ho. destruct Hx as [Hx|(Hx & Hst & Hctx)].
      * pose proof (mr_owned_low B MR LAWS _ _ _ _ x HMR' Ho). lia.
      * destruct Ho as [Ho|Ho]; [exact (Hctx (ax_img AX L' A' mem' md' x HMR' Hx Ho)) | exact (Hst Ho)].
    + unfold scratch_k. rewrite SPE. intros [Hs0|Hs0]; [exact (Hns0 Hs0) | exact (Hne Hs0)].
    + intros [].
    + split; [exact F1 | exact F2].
  - intros x Hx. apply Hscrw. unfold scratch_k. rewrite SPE. exact Hx.
  - intros x Hx. apply in_wrange_cons in Hx as [Hx|Hx].
    + right. unfold a_blk, wblock_region in Hx. cbn [r_base r_wlo r_whi base_val] in Hx. rewrite Hew4 in Hx. lia.
    + left. apply (in_wrange_dom E (as_mem N ss)); [exact Hdom|].
      apply (in_wrange_dom E (map snd (precall DKEEP sp stk (as_mem N ss)))); [apply wdom_skel, precall_skel|].
      apply (in_wrange_agree k E E' _ x HA Hma). apply (in_wrange_dom E' (a_rt ss sp)); [exact Hwdt | exact Hx]. }
assert (HCN' : (length (user_blocks A') <= length (user_blocks A0) + length (((k + 4)%nat, n) :: gb))%nat).
{ unfold gb. rewrite Hb1. unfold gb in HCN. rewrite Hb2 in HCN. rewrite length_app in *. cbn [length] in *. lia. }
rewrite Hgx.
split; [split|].
- split.
  { unfold st_okF, gsiteA_state; cbn [ss_fregs ss_pc ss_resv ss_regs ss_mem ss_facts ms_fregs ms_pc_val ms_svc_pending ms_resv
      ms_fcsr ms_rom ms_regs ms_mem mkst resv_denot].
    split.
    { intros r. rewrite Hfz. exact (fregs_ok_agree k E E' _ _ HA Hfat (st_okF_fregs_ok zsegs E ss ms HS) r). }
    split; [reflexivity|]. split; [reflexivity|]. split; [reflexivity|]. split; [exact Hfk|].
    split; [reflexivity|]. split; [exact Hregs'|]. split; [exact HM3 | exact HG3]. }
  split; [exact HSA2|]. split; [exact HMR'|].
  split; [exact HW'|]. split; [exact HB'|].
  split; [| split].
  + intros a0 s0 [Heq|Hin].
    * injection Heq as <- <-. split; [unfold KSTEP; lia|]. split; [lia|]. exists q. split; [exact Hqin | symmetry; exact Hew4].
    * destruct (Hold a0 s0 Hin) as (p & Hp & Hpa & _ & Ha). destruct (HH1 a0 s0 Hin) as (_ & Hs & _).
      split; [lia|]. split; [exact Hs|]. exists p. auto.
  + cbn [map fst]. constructor; [| exact HND]. intros Hin. apply list_elem_of_In in Hin.
    apply in_map_iff in Hin as ([a0 s0] & Ha & Hin). cbn [fst] in Ha. subst a0.
    destruct (HH1 _ s0 Hin) as (Hlt & _). lia.
  + intros a1 s1' a2 s2 [E1|Hi1] [E2'|Hi2] Hne.
    * injection E1 as <- <-. injection E2' as <- <-. exfalso. apply Hne. reflexivity.
    * injection E1 as <- <-. destruct (Hold a2 s2 Hi2) as (p & _ & Hpa & Hne' & _). rewrite Hew4, <- Hpa. intros Heq. apply Hne'. symmetry. exact Heq.
    * injection E2' as <- <-. destruct (Hold a1 s1' Hi1) as (p & _ & Hpa & Hne' & _). rewrite Hew4, <- Hpa. exact Hne'.
    * destruct (HH1 a1 s1' Hi1) as (Ha1 & _). destruct (HH1 a2 s2 Hi2) as (Ha2 & _).
      rewrite (proj1 HA a1 Ha1), (proj1 HA a2 Ha2). exact (HDA a1 s1' a2 s2 Hi1 Hi2 Hne).
- exact (init_done_of_block A' _ HW' Hqin).
- split; [exact HRel2|]. split; [exact (savok_agreeW E0 E E' k HSV HA HKL)|]. split; [lia|]. exact HCN'.
Qed.
End rule.
End m.
(* Repeated diagnostic omitted; final audits are in finish/. *)
(* Repeated diagnostic omitted; final audits are in finish/. *)

End NativeWorldImage.
