(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Layer D.  Where the generic large-input harness theorem takes the codec interface as a parameter.

   [harness_large_from_codec IP Bd ci] is the statement the large-input harness proof will establish once, for
   every interface instance: the harness contract for payloads above 1024 bytes follows from the codec's contracts.
   Nothing is proved about it here; ZERO12VTop.ZERO12VOpen.open_large_half stays a premise until this statement is proved
   and ZERO12V's instance (zero12v_codec below, contracts still to be written) satisfies codec_ok.

   Known limitation of the current form: the harness invariant inside zero12v_contract_nl_on is ZERO12V's (it names the
   ZERO12V descriptor through CodecSyms); the generic theorem will need it parameterised by ci_descriptor. *)
From NativeWorld Require Import NativeRunImage.
Require NativeWorld.ZImage.
Require NativeWorld.ZERO12V.Composition.ZERO12VTop.
From Stdlib Require Import ZArith.
From ProofKit.Reusable Require Import YM05 YO0i.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_ZERO12V_fuzzer.lib.Reusable Require Import YO09 YO0o.
From NativeWorld.ZERO12V.Specs Require Import ContractForm CodecInterface.

Definition harness_large_from_codec (IP : RunCeil -> astate -> Prop) (Bd : rbound) (ci : codec_interface) : Prop :=
  forall image : NativeRunImage,
    codec_ok (@NativeWorld.ZImage.zsegs image) ci ->
    @NativeWorld.ZERO12V.Composition.ZERO12VTop.zero12v_contract_nl_on image IP Bd (fun n => 1024 < n).
