From NativeWorld Require Import NativeRunImage.
From NativeWorld.FnPc Require V3Props V3Holds.

Definition VNULL_RUNTIME_LOG_SET_LEVEL : forall image : NativeRunImage,
 @V3Props.av_log_set_level_ok3 image := @V3Holds.av_log_set_level_holds3.

Definition VNULL_RUNTIME_FREEP_NULL : forall image : NativeRunImage,
 @V3Props.av_freep_null_ok3 image := @V3Holds.av_freep_null_holds3.

Definition VNULL_RUNTIME_FREEP_LIVE : forall image : NativeRunImage,
 @V3Props.av_freep_live_ok3 image := @V3Holds.av_freep_live_holds3.

Definition VNULL_RUNTIME_MALLOCZ : forall image : NativeRunImage,
 @V3Props.av_mallocz_ok3 image := @V3Holds.av_mallocz_holds3.

Definition VNULL_RUNTIME_MALLOC : forall image : NativeRunImage,
 @V3Props.av_malloc_ok3 image := @V3Holds.av_malloc_holds3.

Definition VNULL_RUNTIME_FUNCTION_CONTRACTS : forall image : NativeRunImage,
 @V3Props.contracts_ok3 image := @V3Holds.contracts_holds3.
