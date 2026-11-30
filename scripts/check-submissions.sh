#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

modules=(LeanQECContrib)
targets=(LeanQECContrib)
if [[ -d submissions ]]; then
    while IFS= read -r -d '' file; do
        if [[ ! "$file" =~ ^submissions/([A-Za-z_][A-Za-z_0-9]*/)*[A-Za-z_][A-Za-z_0-9]*\.lean$ || -L "$file" ]]; then
            printf 'Use Lean identifier names for submission paths, not %s.\n' "$file" >&2
            exit 1
        fi
        module=${file%.lean}
        module=${module//\//.}
        modules+=("$module")
        targets+=("+$module:olean")
    done < <(find submissions -name '*.lean' \( -type f -o -type l \) -print0)
fi

lake build "${targets[@]}"
lake env lean --run scripts/CheckAxioms.lean "${modules[@]}"
lake env leanchecker -v "${modules[@]}"
