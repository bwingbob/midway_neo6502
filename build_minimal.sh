#!/bin/bash
set -e

BINDIR="/home/bob/Projects/neo6502"

rm -f program_minimal.bas
python3 "$BINDIR/makebasic.zip" Midway_Minimal.bsc -oprogram_minimal.bas
"$BINDIR/neo" program_minimal.bas@page exec
