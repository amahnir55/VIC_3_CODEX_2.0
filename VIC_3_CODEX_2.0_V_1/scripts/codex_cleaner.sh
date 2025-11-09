#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW="$ROOT/semanticmap_raw"
META="$ROOT/meta"
> "$META/checksum_log.txt"
md5file(){ md5sum "$1" | awk '{print $1}'; }
while IFS= read -r -d '' f; do
  rel="${f#$RAW/}"
  sum=$(md5file "$f")
  echo "$sum  $rel" >> "$META/checksum_log.txt"
done < <(find "$RAW" -type f -print0)
echo "Checksum log rebuilt."
