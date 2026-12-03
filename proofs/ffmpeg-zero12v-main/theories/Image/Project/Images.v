(* Modified for ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer (5ab56a36302c): plain image only; the
   historical sanitizer images of the VNULL catalog belong to another binary and are not carried. *)
(** * ffmpeg / ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer: the plain image

    Each [images/<Build>.v] is generated when this library is built, by the
    [elf-snapshot] tool of linux-process-semantics, from the ELF file that
    harness.yaml pins by SHA-256.  It is not stored in this repository.  The
    [_wf] lemmas check by computation that each image is well formed
    ([OSSVerify.Core.Images]), so that no statement about it holds only because
    the image has no valid entry. *)
From LinuxProcessSemantics.LinuxProcessSem Require Import MemImageType.
From OSSVerify.Core Require Import Images.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.images Require Plain.

Definition plain : Image := mkImage Plain.M.loaded_segments Plain.M.init_pc Plain.M.phdrs.

Lemma plain_wf : image_wf plain.  Proof. check_image_wf. Qed.
