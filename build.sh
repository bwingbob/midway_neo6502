#!/bin/bash
set -e

BINDIR="/home/bob/Projects/neo6502"

rm -f Midway_Neo.bas
python3 "$BINDIR/makebasic.zip" Midway_Neo.bsc -oMidway_Neo.bas
"$BINDIR/neo" Midway_Neo.bas@page exec
