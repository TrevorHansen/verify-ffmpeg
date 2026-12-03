(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* BlkOff: the block-offset helpers shared by the decoder call-state views.  A window [x, x + n) inside one live
   user block that lies in [4096, alloc_ceiling) and entirely off the loaded image ([oblk]), its sub-windows
   ([oblk_sub]), its range facts ([oblk_rng]), and the fact that a live user block lies below the image's read-only
   start or above its end ([blk_off_img]).  Promoted from the QOI root's QoiDecPreV (oblk, sepq, oblk_sub, blk_off_img)
   and QoiDecPreQ (oblk_rng); blk_off_img is the same proof as the Targa root's Dec4Gb / Dec6Gb copy.
   Rendered per root by tools/proof-kit/stage_blkoff.py (ZERO12V_DEC_fuzzer -> the root's binary tag); logical name
   NativeWorld.Exp.BlkOff.  blk_off_img takes the allocator's match relation MR and its AllocExtra guarantee as
   parameters (a root passes aa_MR API and its vnull_AX); the local copies fixed those to the root's API. *)
From Stdlib Require Import ZArith List Lia.
From NativeWorld Require Import NativeRunImage.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase RiscvSemantics MemImageType StackLayout Fs State Monad Specs Run.
From ProofKit.Reusable Require Import YK11 YM05 YO0f YO0i.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YL01 YO0d.
Require NativeWorld.YH02.
Require NativeWorld.Lib.Reusable.YN0k NativeWorld.Lib.Reusable.YN07.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YAddr.
Import ListNotations.
Open Scope Z_scope.

Section BlkOff.
Context `{native_image_ctx : NativeRunImage} {rc : RunCeil}.
Local Notation B := NativeWorld.YH02.src0_msyms (only parsing).

(* [x, x + n) inside one live user block that lies inside [4096, alloc_ceiling) and entirely off the image *)
Definition oblk (L : layout) (A : astate) (x n : Z) : Prop :=
  exists p s, In (p, s) (user_blocks A) /\ ptr_addr L p <= x /\ x + n <= ptr_addr L p + s /\ 0 <= n /\
    4096 <= ptr_addr L p /\ ptr_addr L p + s <= alloc_ceiling /\ (ptr_addr L p + s <= AX_page_ro \/ AX_page_end <= ptr_addr L p).
Definition sepq (a n b m : Z) : Prop := a + n <= b \/ b + m <= a.

Lemma oblk_sub : forall L A x n x' n', oblk L A x n -> x <= x' -> x' + n' <= x + n -> 0 <= n' -> oblk L A x' n'.
Proof. intros L A x n x' n' (p & s & Hp & H4 & H5 & H6 & H7 & H8 & H9) H1 H2 H3. exists p, s. split; [exact Hp|]. lia. Qed.

Lemma oblk_rng : forall L A x n, oblk L A x n -> 4096 <= x /\ x + n <= alloc_ceiling /\ 0 <= n /\ (x + n <= AX_page_ro \/ AX_page_end <= x).
Proof. intros L A x n (p & s & _ & H1 & H2 & H0 & H3 & H4 & H5). lia. Qed.

Section blk.
Context (MR : MR_t) (AXr : AllocExtra B MR).
Lemma blk_off_img : forall L A m md p n, MR L A m md -> In (p, n) (user_blocks A) -> 0 < n ->
  ptr_addr L p + n <= AX_page_ro \/ AX_page_end <= ptr_addr L p.
Proof.
intros L A m md p n HMR Hin Hn.
destruct (@NativeWorld.Lib.Reusable.YN0k.img_gap native_image_ctx AX_page_ro (AX_page_end - AX_page_ro) (ptr_addr L p) n
  ltac:(intros x Hx; unfold NativeWorld.Lib.Reusable.YN07.in_img1; lia) ltac:(lia)
  ltac:(intros x Hx; replace x with (ptr_addr L p + (x - ptr_addr L p)) by lia; exact (ax_blocks_img AXr L A m md p n (x - ptr_addr L p) HMR Hin ltac:(lia)))
  Hn) as [H|H]; lia.
Qed.
End blk.
End BlkOff.
