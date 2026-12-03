(* SCRATCH, runtime receipt pending. Caller allocation facts, not harness correctness. *)
From NativeWorld.ZERO12V.Codec.BodyHand Require Import ZScalar ZPacket.
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.YH02 NativeWorld.Lib.ZAllocator.
From NativeWorld.ZERO12V.Codec.Lang Require Import FnLang.
From NativeWorld.ZERO12V.Codec.Y216 Require Import Y216Spec.
From ProofKit.Reusable Require Import YP09 YM05 YO0i YO0f.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO0d YL01.
From Stdlib Require Import ZArith List Lia.
Import ListNotations.
Open Scope Z_scope.
Set Default Timeout 120.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Section r. Context {rc : RunCeil}.
Local Notation API := (@NativeWorld.Lib.ZAllocator.tgt_API native_image_ctx rc) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).

Lemma caller_blocks_disjoint : forall h bp np bd nd,
 aa_MR API (h_L h) (h_A h) (h_mem h) (h_md h) ->
 In (bp,np) (user_blocks (h_A h)) ->
 In (bd,nd) (user_blocks (h_A h)) -> bp <> bd ->
 disj (ptr_addr (h_L h) bp) np (ptr_addr (h_L h) bd) nd.
Proof.
intros h bp np bd nd HM HP HD NE.
pose proof (mr_blocks_disjoint B (aa_MR API) (aa_laws API)
 (h_L h) (h_A h) (h_mem h) (h_md h) HM) as D.
unfold blocks in D. unfold disj.
clear - D HP HD NE.
induction (user_blocks (h_A h)) as [|b bl IH]; [destruct HP|].
cbn [map pairwise] in D. destruct D as [Dhead Dtail].
destruct HP as [->|HP]; destruct HD as [HD0|HD].
- exfalso. apply NE. congruence.
- exact (Dhead (ptr_addr (h_L h) bd,nd) ltac:(apply in_map_iff; exists (bd,nd); auto)).
- subst b. specialize (Dhead (ptr_addr (h_L h) bp,np)
  ltac:(apply in_map_iff; exists (bp,np); auto)).
  unfold ranges_disjoint in Dhead. cbn [fst snd] in Dhead. scalar_lia.
- apply IH; assumption.
Qed.

(* The ordinary caller's packet object and payload live in distinct allocations.
   The lemma does not assert that the real harness satisfies these hypotheses. *)
Lemma packet_from_allocations : forall h c f g p sz w ht d bp np bd nd,
 aa_MR API (h_L h) (h_A h) (h_mem h) (h_md h) ->
 In (bp,np) (user_blocks (h_A h)) ->
 ptr_addr (h_L h) bp <= p+24 -> p+36 <= ptr_addr (h_L h) bp+np ->
 In (bd,nd) (user_blocks (h_A h)) -> bp <> bd ->
 ptr_addr (h_L h) bd <= d -> d+sz <= ptr_addr (h_L h) bd+nd ->
 Ppacket_z h (c,f,g,p,sz,w,ht,d).
Proof.
intros h c f g p sz w ht d bp np bd nd HM HP PL PH HD NE DL DH.
unfold Ppacket_z. split.
- intros a HA. exists bp,np. split; [exact HP|]. scalar_lia.
- pose proof (caller_blocks_disjoint h bp np bd nd HM HP HD NE) as D.
  unfold disj in D |- *. scalar_lia.
Qed.
End r.
End NativeWorldImage.
