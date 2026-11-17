#!/bin/bash
set -e

BINDIR="/home/bob/Projects/neo6502"

TEMP_SOURCE=$(mktemp)
trap 'rm -f "$TEMP_SOURCE"' EXIT

# Strip comments from a temporary copy, preserving the original source.
python3 strip_basic_comments.py Midway_Neo.bsc > "$TEMP_SOURCE"
rm -f Midway_Neo.bas
python3 "$BINDIR/makebasic.zip" "$TEMP_SOURCE" -oMidway_Neo.bas
"$BINDIR/neo" Midway_Neo.bas@page exec
