#!/bin/bash
set -e

BINDIR="/home/bob/Projects/neo6502"

TEMP_SOURCE=$(mktemp)
trap 'rm -f "$TEMP_SOURCE"' EXIT

# Strip comments from a temporary copy, preserving the original source.
python3 strip_basic_comments.py Midway_Minimal.bsc > "$TEMP_SOURCE"
rm -f program_minimal.bas
python3 "$BINDIR/makebasic.zip" "$TEMP_SOURCE" -oprogram_minimal.bas
"$BINDIR/neo" program_minimal.bas@page exec
