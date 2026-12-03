(* av_free (auipc t1, 315; jr 1132(t1): a tail jump to free): its two instruction words and the values they compute.
   Image-level facts; the contract is Codec/Alloc/Fr.v. *)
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
From ProofKit.Reusable Require Import YK1a.

Definition AVF : Z := 0x84108.
Definition AVF_W0 : bv 32 := 0x0013b317%bv.
Definition AVF_W1 : bv 32 := 0x46c30067%bv.
Definition AVF_I20 : bv 20 := 315%bv.
Definition AVF_I12 : bv 12 := 1132%bv.
Definition AVF_T1 : word := Z_to_bv 64 0x1bf108.
Section NativeWorldImage.
Context `{native_image_ctx : NativeRunImage}.
Local Notation zsegs := (@NativeWorld.ZImage.zsegs native_image_ctx) (only parsing).
Local Notation B := (@NativeWorld.YH02.src0_msyms native_image_ctx) (only parsing).
Section b. Context {fx : PropExec.FPState}.
Lemma fetch_avf0 : fetch_word zsegs (Z_to_bv 64 AVF) = Some AVF_W0.
Proof. unfold AVF_W0. rewrite <- (Z_to_bv_bv_unsigned 32 (0x0013b317%bv : bv 32)). apply (@NativeWorld.YH00.src0tbl_ok native_image_ctx). vm_compute. reflexivity. Qed.
Lemma fetch_avf1 : fetch_word zsegs (Z_to_bv 64 (AVF + 4)) = Some AVF_W1.
Proof. unfold AVF_W1. rewrite <- (Z_to_bv_bv_unsigned 32 (0x46c30067%bv : bv 32)). apply (@NativeWorld.YH00.src0tbl_ok native_image_ctx). vm_compute. reflexivity. Qed.
End b.
Lemma avf_e0 : is_ecall AVF_W0 = false. Proof. vm_compute. reflexivity. Qed.
Lemma avf_d0 : decode_any AVF_W0 = Some (Auipc 6 AVF_I20, 4%Z). Proof. unfold AVF_W0, AVF_I20. vm_refl_bv. Qed.
Lemma avf_v0 : v_auipc (Z_to_bv 64 AVF) (Z.shiftl (bv_signed AVF_I20) 12) = AVF_T1. Proof. apply bv_eq. vm_compute. reflexivity. Qed.
Lemma avf_v4 : v_addi (Z_to_bv 64 AVF) 4 = Z_to_bv 64 (AVF + 4). Proof. apply bv_eq. vm_compute. reflexivity. Qed.
Lemma avf_e1 : is_ecall AVF_W1 = false. Proof. vm_compute. reflexivity. Qed.
Lemma avf_d1 : decode_any AVF_W1 = Some (Jalr 0 6 AVF_I12, 4%Z). Proof. unfold AVF_W1, AVF_I12. vm_refl_bv. Qed.
Lemma avf_v1 : v_jalr AVF_T1 (bv_signed AVF_I12) = Z_to_bv 64 (ms_free B). Proof. apply bv_eq. vm_compute. reflexivity. Qed.
End NativeWorldImage.
