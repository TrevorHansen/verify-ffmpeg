# Toolchain for checking the proofs in this repository.
#
#   docker build -t verify-ffmpeg .
#   docker run --rm verify-ffmpeg                      # full verification of both shipped binaries
#   docker run --rm verify-ffmpeg source               # quick source and binary integrity checks
#   docker run --rm verify-ffmpeg verify vnull         # full build and exact audits of one root (many hours,
#   docker run --rm verify-ffmpeg verify zero12v       #   tens of GiB of memory)
#
# The base is the checker image of theorem-labs/oss-verify-proofs (release 2026.11.3), pinned by digest. It holds
# OCaml 4.14.3, Rocq 9.2.0, Dune 3.23.0, stdpp 1.13.0, Flocq 4.2.2 and rocq-read-file 0.0.2 already compiled.
FROM ghcr.io/theorem-labs/oss-fuzz-theorems-checker@sha256:dbe610615b7e22cf20e45ac04c0740b05ce9d1ad4211006abf546f845fc3f12f

# llvm-objdump-14: read by ZERO12V's image regeneration check.
USER root
RUN apt-get update && apt-get install -y --no-install-recommends llvm-14 && rm -rf /var/lib/apt/lists/*

USER opam
ENV PATH=/home/opam/.opam/4.14/bin:$PATH
COPY --chown=opam:opam . /home/opam/verify-ffmpeg
WORKDIR /home/opam/verify-ffmpeg
# The roots' dependency policy allows compiler and library files only under ./toolchain.
RUN ln -s /home/opam/.opam/4.14 toolchain

ENTRYPOINT ["./docker-check.sh"]
