#!/bin/sh
# Docker entry point. With no arguments, verify both shipped binaries.
set -eu
cd "$(dirname "$0")"

root() {
    case "$1" in
        vnull) echo proofs/ffmpeg-vnull ;;
        zero12v) echo proofs/ffmpeg-zero12v-main ;;
        *) echo "unknown decoder: $1 (expected vnull or zero12v)" >&2; exit 2 ;;
    esac
}

usage() {
    echo "usage: docker-check.sh [verify [vnull|zero12v] | source]" >&2
    exit 2
}

case "${1:-verify}" in
    source)
        [ "$#" -eq 1 ] || usage
        for decoder in vnull zero12v; do
            echo "== $decoder: source integrity"
            (cd "$(root "$decoder")" && python3 -B check.py)
        done
        ;;
    verify)
        [ "$#" -le 2 ] || usage
        if [ "$#" -eq 2 ]; then
            set -- "$2"
        else
            set -- vnull zero12v
        fi
        # Fail early when an export only offers a conditional audit.
        for decoder do
            directory=$(root "$decoder")
            python3 -B tools/require-full-audit.py "$directory" "$decoder"
        done
        ulimit -s unlimited 2>/dev/null || ulimit -s "$(ulimit -H -s)"
        for decoder do
            echo "== $decoder: full proof and exact audits"
            (cd "$(root "$decoder")" && python3 -B check.py --verify -j "${JOBS:-1}")
        done
        ;;
    *) usage ;;
esac
