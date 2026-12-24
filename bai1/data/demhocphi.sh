#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CSV_FILE="$SCRIPT_DIR/khoahoc.csv"

if [[ ! -f "$CSV_FILE" ]]; then
    echo "Khong tim thay file: $CSV_FILE" >&2
    exit 1
fi

dem=$(awk -F',' 'NR > 1 && $4 + 0 > 1000000 { count++ } END { print count + 0 }' "$CSV_FILE")
echo "So khoa hoc co hoc phi tren 1.000.000 VND la: $dem"
