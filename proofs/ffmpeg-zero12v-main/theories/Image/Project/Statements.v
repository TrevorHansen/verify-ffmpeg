(** * ffmpeg / ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer: theorem statements

    SUBJECT. The plain fuzz target is rebuilt from FFmpeg/FFmpeg at
    5ab56a36302c3802f9f94d9efa31e1d4f67dc141 for static riscv64 Linux,
    run as [<file> FILE]. Its CLI accepts files smaller than 256 MiB and
    otherwise exits with status 2. The selected plain image is identified by
    project.json and its generated ELF snapshot. Only the plain image is pinned. See README.md and exact audit receipts for the checked proof status.

    WHAT THE HARNESS CHECKS.  No summary of this harness is recorded yet; its
    checks, if any, are listed below.  The harness makes no check of its own
    beyond not crashing, so a statement about it says only that the code it
    calls never crashes, hangs or trips a sanitizer.

    Whether each statement is open, proved or known false is recorded in the
    harness README, not here: this file changes only when a statement does. *)

From Stdlib Require Import QArith.
From OSSVerify.Core Require Import Shapes.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer Require Images.

(** ** Halting *)

(** On every input on which the plain build is never refused memory for
    exceeding 16 GiB, and when the environment refuses nothing it is not forced
    to, every execution of the plain build exits with status 0 or 2.  It never
    crashes, fails an assertion, hangs, or leaves the model.

    Not claimed: anything about what the program writes; anything about other
    compilers, architectures or FFmpeg commits. *)
Definition plain_halts : Prop :=
  halts_within_budget Budgets.Standard.lim_source Exits.ok_or_refused Images.plain.

(* Sanitizer-build statements are not stated for this target: no sanitizer
   images of this build are pinned. *)

(** ** Proving a statement

    A proof is a directory named after the statement, in this fuzz target's
    proofs folder (docs/proving.md says where it is), whose Proof.v ends, for
    example, in
      Theorem plain_halts_holds : Statements.plain_halts.

    See docs/proving.md. *)
