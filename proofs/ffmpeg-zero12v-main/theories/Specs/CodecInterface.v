(* SPDX-License-Identifier: Apache-2.0 OR MIT *)
(* Layer C.  The codec interface the generic large-input harness theorem will be stated against.

   The fuzz harness (tools/target_dec_fuzzer.c) is the same code for every decoder; only the FFCodec descriptor it
   links differs.  The harness reaches the codec through exactly these entry points on this build:
     - FFCodec.init       (avcodec_open2 -> ff_decode_preinit/init)       ZERO12V: y216_decode_init
     - FFCodec.cb.decode  (decode_simple_internal, per packet and flush)   ZERO12V: decode_frame
     - the get_buffer2 callback reached from ff_get_buffer, which the harness sets to fuzz_get_buffer2; its contract is
       stated for ff_get_buffer as the codec calls it (frame planes allocated, references owned by the frame)
     - FFCodec.close / flush: absent for ZERO12V (NULL), so None.
   No contract here is proved yet.  The generic harness statement that takes an interface as parameter is
   Composition/HarnessInterface.v; VNULL is meant to be recoverable as the trivial instance (its decode callback
   allocates nothing and its init only sets fields). *)
From Stdlib Require Import ZArith.
From NativeWorld.ZERO12V.Model Require Import ModelBinding.
From ProofKit.Contracts Require Import FunctionContract.
From NativeWorld.ZERO12V.Specs Require Import ContractForm.

Record codec_interface := CodecInterface {
  ci_descriptor : Z;                                    (* address of the linked FFCodec *)
  ci_init : Z;                                          (* address of FFCodec.init *)
  ci_decode : Z;                                        (* address of FFCodec.cb.decode *)
  ci_init_contract : function_contract call_state;
  ci_decode_contract : function_contract call_state;
  ci_get_buffer_contract : function_contract call_state; (* ff_get_buffer through the harness callback *)
  ci_close_contract : option (function_contract call_state)
}.

(** What the harness theorem will require of an instance: every contract proved in the one judgment. *)
Definition codec_ok (segs : list Segment) (ci : codec_interface) : Prop :=
  holds segs (ci_init_contract ci) /\ holds segs (ci_decode_contract ci) /\
  holds segs (ci_get_buffer_contract ci) /\
  match ci_close_contract ci with Some c => holds segs c | None => True end.
