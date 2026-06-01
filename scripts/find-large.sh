#!/bin/bash
# find-large.sh - Find large files

DIR=${1:-.}
SIZE=${2:-50}

echo "🔍 Finding files larger than ${SIZE}MB in '$DIR':"
echo "------------------------------------------------"

find "$DIR" -type f -size +"${SIZE}M" -exec ls -lh {} \; 2>/dev/null | awk '{ print $5 "\t" $NF }' | sort -rh

echo ""
echo "Total: $(find "$DIR" -type f -size +"${SIZE}M" 2>/dev/null | wc -l) files found"
