From Stdlib Require Import ZArith List.
From LinuxProcessSemantics.LinuxProcessSem Require Import BvBase MemImageType State Run.
From NativeWorld Require Import NativeRunImage ZImage YH02 LoaderIdentity OfficialEntryFacts.
From NativeWorld.Lib.Reusable Require YL05.
From OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable Require YL05 YH02.
From OSSVerify.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.images Require Plain.

Definition VNULL_RUNTIME_LOADER_KERNEL_FREE :
 Forall (fun s => seg_kernel_map s = false) Plain.M.loaded_segments :=
 NativeWorld.LoaderIdentity.vnull_loader_kernel_free.

Definition VNULL_RUNTIME_READONLY_CHECK : forall (image : NativeRunImage) rs,
 NativeWorld.Lib.Reusable.YL05.ro_check (@NativeWorld.YH02.src0_msyms image) rs =
 OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable.YL05.ro_check
 OSSVerify.Proofs.ffmpeg.ffmpeg_AV_CODEC_ID_VNULL_DEC_fuzzer.lib.Reusable.YH02.src0_msyms rs :=
 NativeWorld.LoaderIdentity.source_ro_check.

From LinuxProcessSemantics.EquivalenceDefinition Require Import MustExit.
Definition VNULL_RUNTIME_OFFICIAL_OBLIGATION : forall cfg allowed lim pc ph sp brk mbase draw inp,
 must_exit_in_scfg cfg allowed (mkImage NativeWorld.ZImage.loader_segments pc ph) lim (mkEntry sp brk mbase draw) inp =
 must_exit_in_at_cfg cfg (@NativeWorld.ZImage.zsegs (native_run_image inp sp mbase)) allowed
 (init_config (@NativeWorld.ZImage.zsegs (native_run_image inp sp mbase)) pc ph sp brk mbase draw lim inp) :=
 NativeWorld.OfficialEntryFacts.official_obligation_actual_world.
