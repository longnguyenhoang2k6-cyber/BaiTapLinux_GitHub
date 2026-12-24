#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CSV_FILE="$SCRIPT_DIR/../../dulieu/nhanvien.csv"

if [[ ! -f "$CSV_FILE" ]]; then
    echo "Khong tim thay file: $CSV_FILE" >&2
    exit 1
fi

awk -F',' '
NR == 1 {
    print "Ho ten | Tong thu nhap (Luong + Thuong)"
    next
}
NF >= 4 {
    tong = $3 + $4
    printf "%s | %.0f VND\n", $1, tong
}
' "$CSV_FILE"
