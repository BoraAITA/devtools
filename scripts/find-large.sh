#!/bin/bash
# find-large.sh - Büyük dosyaları bul

DIR=${1:-.}
SIZE=${2:-50}

echo "🔍 '$DIR' dizininde ${SIZE}MB'den büyük dosyalar:"
echo "------------------------------------------------"

find "$DIR" -type f -size +"${SIZE}M" -exec ls -lh {} \; 2>/dev/null | awk '{ print $5 "\t" $NF }' | sort -rh

echo ""
echo "Toplam: $(find "$DIR" -type f -size +"${SIZE}M" 2>/dev/null | wc -l) dosya bulundu"
