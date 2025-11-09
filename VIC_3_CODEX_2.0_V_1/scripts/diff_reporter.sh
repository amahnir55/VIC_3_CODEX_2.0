#!/usr/bin/env bash
set -euo pipefail
# Usage: scripts/diff_reporter.sh 1.10.6 1.11.0 path/inside/version.txt
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAW="$ROOT/semanticmap_raw"
f1="$RAW/$1/$3"
f2="$RAW/$2/$3"
diff -u "$f1" "$f2" || true
