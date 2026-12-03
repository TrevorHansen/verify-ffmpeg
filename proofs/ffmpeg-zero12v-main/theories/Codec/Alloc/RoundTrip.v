(* Experiment 17: allocate-then-release composes: the allocation posts give the release preconditions. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH00.
Require NativeWorld.YH02.
Require NativeWorld.ZImage.
Require NativeWorld.Lib.Reusable.YN08.
Require NativeWorld.Lib.Reusable.YL0k.
From Stdlib Require Import ZArith NArith List Lia Bool.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From LinuxProcessSemantics.Riscv Require Import Prelude Instr Decode DecodeC Sem Fpu.
From LinuxProcessSemantics.Common Require Import PropExec FPSteps Hoare SeqExec.
From ProofKit.Reusable Require Import YK11 YK0h YK0i YK14 YK15 YM06 YM02 YP0m YP0e YP09 YP0l YP0k YP02 YP03 YP06 YO0i YO0f YO0x YO0e YM05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL07 YL01 YL0d YL08 YO0d YO02 YO0n YO0p YI04 FStep YO05 YO03 YO0j YO0m YO0o YO09 YO04.
From ProofKit.Reusable Require Import YO0g YO0q.
From NativeWorld Require Import YH00 YH02 ZImage.
From NativeWorld.Lib.Reusable Require YN0c.
From NativeWorld.Exp Require Import AlProof AlPre AlGlue PostK PmPre PmGlue AlBig4 Mset0.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Lang Require Import MRUser FnInv.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Refuse.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallSiteK.
From NativeWorld.Exp Require Import AvPreAll AvGlueAll AvmzRun AvmzRun2.
From NativeWorld.ZERO12V.Codec.Alloc Require Import PmBridge AvBridgeAll Avmz AllocFacts.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From ProofKit.Reusable Require Import YK1a YP0m YP0e YP09 YP02 YP0l YP0k YP03.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import FStep.
From Exp Require Import Exp7 StepX EngAmo EngBr EngChunk EngY FoldBytes.
From Exp Require Import FnBaseH.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import Gb2Eng.
From NativeWorld.ZERO12V.Codec.GetBuffer Require Import AbSpec.
From NativeWorld.ZERO12V.Codec.Lang Require Import CallKit.
From NativeWorld.Exp Require Import BaRun2.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Ba2.
From NativeWorld.Exp Require Import RsRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Rs.
From NativeWorld.Exp Require Import FrRun UnRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import FreeChain Fr RsUn.
From NativeWorld.Exp Require Import FpRun.
From NativeWorld.ZERO12V.Codec.Alloc Require Import Fp FreeCall BufUn Bz2.
Require NativeWorld.Lib.Reusable.YN0d.
Import ListNotations.
Open Scope Z_scope.







Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section d. Context {rc : RunCeil}.

(* what the caller must still say about the cell that holds the returned pointer *)
Definition cell_holds (h : hstate) (a v : Z) : Prop :=
  4096 <= a <= 2 ^ 47 /\ h8 h a v /\ (forall k, 0 <= k < 8 -> writable_at zsegs (h_mem h) (a + k)) /\ cell_in h a.

(* av_buffer_alloc / av_buffer_allocz, then av_buffer_unref: the post of the allocation gives the precondition of
   the release, for the allocation's own blocks (bf the word stored at r, d the word stored at bf), once the returned
   pointer sits in a cell apart from them. *)
Theorem buffer_alloc_unref : forall z (h : hstate) n b (h' : hstate) r a,
  1 <= n -> word_mem zsegs (h_mem h) FREEP DFE -> buf_post z h n b h' r ->
  cell_holds h' a r ->
  exists bf d, h8 h' r bf /\ h8 h' bf d /\
    ((a + 8 <= r \/ r + 24 <= a) -> (a + 8 <= bf \/ bf + 48 <= a) -> (a + 8 <= d \/ d + n <= a) ->
     sc_pre S_buffer_unref1 h' (a, r, bf, d, n, 0, NativeWorld.ZERO12V.Codec.Alloc.AllocFacts.rb3 b n)).
Proof.
intros z h n b h' r a Hn Hf (pr & pb & pd & Hkeep & HF & Hini & HR' & Hlen & Hnew & Ipr & Npr & Ipb & Npb & Ipd & Npd & D1 & D2 & Hr & H8a & H8b & H8c & H8d & H8e & _ & Hmc & (X16 & X24 & X32 & X40 & X44 & X20))
  (Ha & Ca & Wc & Hcell).
exists (ptr_addr (h_L h') pb), (ptr_addr (h_L h') pd). split; [exact H8a|]. split; [exact H8d|]. intros Dr Db Dd. cbn [sc_pre S_buffer_unref1].
split; [exact Ha|]. split; [lia|]. split; [exact Hn|].
split; [exists pr, pb, pd; split; [exact Ipr|]; split; [exact Ipb|]; split; [exact Ipd|]; split; [symmetry; exact Hr|]; split; [reflexivity|]; split; [reflexivity|]; split; [exact D1 | exact D2]|].
split; [exact Ca|]. rewrite Hr in *.
split; [exact H8a|]. split; [exact H8d|]. split; [exact X16|]. split; [exact (X24 DFE Hf)|]. split; [exact X32|]. split; [exact X44|].
split; [exact Wc|]. split; [exact Hcell|]. split; [exact Dr|]. split; [exact Db|]. split; [exact Dd | exact HR'].
Qed.

(* av_refstruct_alloc_ext_c(40, 0, opaque, decode_data_free), the GOT word being av_free, then av_refstruct_unref *)
Theorem refstruct_alloc_unref : forall (h : hstate) opq b (h' : hstate) r a,
  sc_ret S_refstruct_alloc0 h (40, opq, DDF, b, AVF) h' r -> 0 <= opq < 2 ^ 64 ->
  cell_holds h' a r ->
  (a + 8 <= r - 32 \/ r - 32 + 72 <= a) ->
  sc_pre S_refstruct_unref1 h' (a, r - 32, opq, rb_malloc b (40 + 32)).
Proof.
intros h opq b h' r a Hret Hopq (Ha & Ca & Wc & Hcell) Dd. cbv beta iota delta [sc_ret S_refstruct_alloc0] in Hret.
destruct Hret as (p & l1 & l2 & E1 & E2 & Hr & HR' & HF & F0 & F8 & F16 & F24 & Hz & Hm).
set (f := ptr_addr (h_L h') p) in *. replace (r - 32) with f in * by lia.
cbn [sc_pre S_refstruct_unref1].
split; [exact Ha|]. split; [exact Hopq|].
split; [exists p; split; [rewrite E1; apply in_or_app; right; left; reflexivity | reflexivity]|].
split; [rewrite <- Hr; exact Ca|]. split; [exact F0|]. split; [exact F8|]. split; [exact F16|]. split; [exact F24|].
split.
{ unfold h8, fld8. intros k Hk. rewrite le_byte0. replace (f + 64 + Z.of_nat k) with (r + (32 + Z.of_nat k)) by lia. exact (Hz (32 + Z.of_nat k) ltac:(lia)). }
split; [exact Wc|]. split; [exact Hcell|]. split; [exact Dd | exact HR'].
Qed.
End d.
End NativeWorldImage.
Print Assumptions buffer_alloc_unref.
Print Assumptions refstruct_alloc_unref.
