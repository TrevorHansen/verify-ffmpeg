From NativeWorld Require Import NativeRunImage.
Require NativeWorld.Exp.ReaW06.
Require NativeWorld.Exp.ReaW0a.
Require NativeWorld.Exp.ReaY00.
Require NativeWorld.Exp.ReaY02.
Require NativeWorld.Lib.Reusable.YN0i.
Require NativeWorld.Lib.Reusable.YN0x.
Require NativeWorld.Lib.Reusable.YN10.
Require NativeWorld.Lib.Reusable.YN23.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation OBL_fb_gen := (@NativeWorld.Exp.ReaY00.OBL_fb_gen native_image_ctx) (only parsing).
Local Notation fb_gen_of_api := (@NativeWorld.Exp.ReaY02.fb_gen_of_api native_image_ctx) (only parsing).
Local Notation src0_alloc_meta := (@NativeWorld.Lib.Reusable.YN0i.src0_alloc_meta native_image_ctx) (only parsing).
Local Notation src0_alloc_slot := (@NativeWorld.Lib.Reusable.YN10.src0_alloc_slot native_image_ctx) (only parsing).
Local Notation src0_free_impl := (@NativeWorld.Exp.ReaW0a.src0_free_impl native_image_ctx) (only parsing).
Local Notation src0_free_realizes_closed := (@NativeWorld.Lib.Reusable.YN0x.src0_free_realizes_closed native_image_ctx) (only parsing).
Local Notation src0_malloc_impl := (@NativeWorld.Exp.ReaW0a.src0_malloc_impl native_image_ctx) (only parsing).
Local Notation src0_malloc_realizes_of_hyps := (@NativeWorld.Lib.Reusable.YN23.src0_malloc_realizes_of_hyps native_image_ctx) (only parsing).
Local Notation src0_memcpy_spec := (@NativeWorld.Exp.ReaW0a.src0_memcpy_spec native_image_ctx) (only parsing).
(* Rea port: copied from omx-clap-core/fuzz_state/proofs/lib/Reusable/Q/YY03.v for ANULL, module paths changed. *)
From Stdlib Require Import ZArith NArith List Lia Bool.
From ProofKit.Reusable Require Import YK11.
From NativeWorld.Lib.Reusable Require Import YN0i YN10 YN23 YN0x.
From NativeWorld.Exp Require Import ReaW06 ReaW0a ReaY00 ReaY02.
From ProofKit.Reusable Require Import YM05.
From Exp Require Import ReaDefs.
Section a. Context {fx : PropExec.FPState} {rc : YM05.RunCeil}.
Theorem realloc_fb_gen : OBL_fb_gen.
Proof using native_image_ctx.
exact (fb_gen_of_api (src0_malloc_impl (src0_malloc_realizes_of_hyps src0_alloc_meta src0_alloc_slot))
(src0_free_impl src0_free_realizes_closed) src0_memcpy_spec).
Qed.
End a.

End NativeWorldImage.
