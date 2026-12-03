(* Experiment 13: a STATE-INDEPENDENT exempt set.  Every allocator-owned address, at ANY allocator state whose user
   blocks still contain the entry blocks at their entry addresses, lies in exs: heap below the ceiling outside the
   entry blocks, the allocator statics, or the allocator context.  So a frame invariant whose exempt set is exs needs
   no "owned set only grows" clause from the allocator: exp11's assumed av_buffer_allocz post clause is unnecessary.
   (Header of the file this was split from follows.)
   Experiment 13: the free side.  free(p) at ms_free B, from the allocator API's own free_realizes (aa_free) through
   YO0o.free_SR_res: an FnForm2 contract S_free with the harness resource bound (res_ok with rb_free).
   (Original header of AvBridge follows.)
   Experiment 13: the bridge from the harness-driver vocabulary to FnForm2.  av_realizes / av_leaf are copied VERBATIM
   (definition text) from ffmpeg-zero12v-main/theories/Harness/NativeExecution/AvGlue.v, where src0_av proves
   av_realizes B (MRx B) AV_ENTRY MAXA REPL from malloc_realizes (through PmGlue/AlGlue: posix_memalign and
   aligned_alloc with alignment 16).  From it:
     av_SR_res     : under the harness resource bound (res_ok, room: YO0o), av_malloc succeeds, adds exactly one block
                     and keeps res_ok with rb_malloc (the av_malloc analogue of YO0o.malloc_SR_res);
     av_malloc_holds : s_holds API S_av_malloc AV_ENTRY, the FnForm2 contract. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare SeqExec.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From ProofKit.Reusable Require Import YO0g YO0q.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Refuse.
Import ListNotations.
Open Scope Z_scope.

Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section d. Context {rc : RunCeil}.
Variable API : AllocAPI B.
Let MR := aa_MR API.
Let LAWS := aa_laws API.
Hypothesis AX : AllocExtra B MR.
Lemma classic_img : forall a, in_img B a \/ ~ in_img B a.
Proof.
intros a. unfold in_img. destruct (ms_segs B) as [|s1 l] eqn:Es; [right; intros [H _]; exact (H eq_refl)|].
destruct (existsb (fun s => (bv_unsigned (fst s) <=? a) && (a <? bv_unsigned (fst s) + bv_unsigned (snd s))) (segments_reserved (s1 :: l))) eqn:X.
- left. split; [discriminate|]. apply existsb_exists in X as (sg & Hin & Hc). apply andb_prop in Hc as [C1 C2].
  apply Z.leb_le in C1. apply Z.ltb_lt in C2. exists sg. split; [exact Hin | lia].
- right. intros [_ (sg & Hin & Hc)]. assert (Hx : existsb (fun s => (bv_unsigned (fst s) <=? a) && (a <? bv_unsigned (fst s) + bv_unsigned (snd s))) (segments_reserved (s1 :: l)) = true).
  { apply existsb_exists. exists sg. split; [exact Hin|]. apply andb_true_intro. split; [apply Z.leb_le | apply Z.ltb_lt]; lia. }
  congruence.
Qed.
Variables (L0 : layout) (A0 : astate).
Definition entry_blk (a : Z) : Prop := exists p n, In (p, n) (user_blocks A0) /\ ptr_addr L0 p <= a < ptr_addr L0 p + n.
Definition exs (a : Z) : Prop :=
  (0 <= a < alloc_ceiling /\ ~ in_img B a /\ ~ entry_blk a) \/ static_owned B a \/ (ms_ctx B <= a < ms_ctx B + CTX_SIZE).

Lemma owned_exs : forall L A m md a, MR L A m md ->
  (forall p n, In (p, n) (user_blocks A0) -> In (p, n) (user_blocks A) /\ ptr_addr L p = ptr_addr L0 p) ->
  owned B L A a -> exs a.
Proof.
intros L A m md a HMR Hent [Ha|Hs]; [|right; left; exact Hs].
destruct (classic_img a) as [Hi|Hi].
- right; right. exact (ax_img AX L A m md a HMR Hi Ha).
- left. pose proof (mr_owned_low B MR LAWS _ _ _ _ a HMR (or_introl Ha)) as Hl. split; [exact Hl|]. split; [exact Hi|].
  intros (p & n & Hp & Hq). destruct Ha as [_ Hnu]. apply Hnu. destruct (Hent p n Hp) as [Hp' HpL].
  exists (p, n). split; [exact Hp'|]. cbn [fst snd]. unfold ptr_addr in HpL. rewrite HpL. unfold ptr_addr in Hq. exact Hq.
Qed.
End d.
End NativeWorldImage.
Print Assumptions owned_exs.
