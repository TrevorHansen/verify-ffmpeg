#!/bin/sh
# Entry point of the Docker image; also runs outside it from the repository root.
#   docker-check.sh                    source-integrity checks of both roots
#   docker-check.sh verify <root>      full build and exact audits; <root> is vnull or zero12v
set -eu
cd "$(dirname "$0")"
root() {
    case "$1" in
        vnull) echo proofs/ffmpeg-vnull ;;
        zero12v) echo proofs/ffmpeg-zero12v-main ;;
        *) echo "unknown root: $1 (vnull or zero12v)" >&2; exit 2 ;;
    esac
}
case "${1:-source}" in
    source)
        for r in vnull zero12v; do
            echo "== $r: source integrity"
            (cd "$(root $r)" && python3 -B check.py)
        done ;;
    verify)
        d=$(root "${2:?usage: docker-check.sh verify vnull|zero12v}")
        ulimit -s unlimited 2>/dev/null || ulimit -s "$(ulimit -H -s)"
        cd "$d" && exec python3 -B check.py --verify -j "${JOBS:-2}" ;;
    *) echo "usage: docker-check.sh [source | verify vnull|zero12v]" >&2; exit 2 ;;
esac
