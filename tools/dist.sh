#!/usr/bin/env bash
# dist/: the drop-in files, regenerated from src/ by the compiler tools/clever.sh runs, one
# set per source file with exports (only an entry file's exports are exports, and they stay
# in the files that define them, as in lib/crypto):
#   clever_kdf_<m>.c      `clever c --require-noabort` (one translation unit, no dependencies)
#   clever_kdf_<m>.h      `clever header` (the exports' prototypes and host obligations), then
#                         src/<m>.abi.h where there is one (the 32-byte buffers of hmac, hkdf)
#   clever_kdf_<m>.wasm   `clever wasm --direct` (Clever's verified Wasm 2.0 emitter)
# for m = hmac, hkdf, pbkdf2. Each unit carries its own SHA-256; the three link together.
# Strict translation validation throughout.
# tests/run.sh checks they are current.
#   tools/dist.sh [DIR]
set -euo pipefail
cd "$(dirname "$0")/.."
d=${1:-dist}
mkdir -p "$d"
for m in hmac hkdf pbkdf2; do
  CLEVER_TV=strict tools/clever.sh c "src/hash/$m.clvr" --require-noabort -o "$d/clever_kdf_$m.c" > /dev/null
  CLEVER_TV=strict tools/clever.sh header "src/hash/$m.clvr" -o "$d/clever_kdf_$m.h.tmp"
  abi=; [[ -f src/$m.abi.h ]] && abi=src/$m.abi.h
  cat "$d/clever_kdf_$m.h.tmp" $abi > "$d/clever_kdf_$m.h"
  rm -f "$d/clever_kdf_$m.h.tmp"
  CLEVER_TV=strict tools/clever.sh wasm "src/hash/$m.clvr" --direct --require-noabort -o "$d/clever_kdf_$m.wasm"
  echo "dist: $m: $(wc -c < "$d/clever_kdf_$m.c" | tr -d ' ') bytes of C, $(wc -c < "$d/clever_kdf_$m.wasm" | tr -d ' ') bytes of wasm"
done
