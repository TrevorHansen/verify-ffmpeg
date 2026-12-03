(* Decoder-neutral: entry addresses of library functions (byte-identical across the Targa-derived roots,
   rebound per image by retarget_decoder.py).  Split out of Y216Ent (runs/split-neutral/split.py). *)
From Stdlib Require Import ZArith.
Open Scope Z_scope.

Definition AV_LOG : Z := 0x833e0.
Definition FF_GET_BUFFER : Z := 0x97698.
