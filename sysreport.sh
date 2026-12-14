#!/bin/bash
# Tac gia: Nguyen Hoang Long
# MSSV: 2400624
# Mo ta: Thu thap thong tin he thong Linux va tao bao cao
# Kiem tra tham so dau vao
if [ $# -ne 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

output_file="$1"
# Ham ghi noi dung vao bao cao
write_report() {
    echo "$1" >> "$output_file"
}
# Tao bao cao thong tin he thong
write_report "========== BAO CAO HE THONG =========="
write_report "Thoi gian: $(date)"
write_report "Ten may: $(hostname)"
write_report "Kernel: $(uname -r)"
write_report ""
write_report "========== THONG TIN RAM =========="
write_report "$(free -h)"

write_report ""
write_report "========== DUNG LUONG O DIA =========="
write_report "$(df -h /)"
write_report ""
write_report "========== SO LUONG TIEN TRINH =========="
write_report "Tong so tien trinh: $(ps aux | wc -l)"
write_report ""
write_report "========== TOP 5 TIEN TRINH SU DUNG RAM =========="
write_report "$(ps aux --sort=-%mem | head -n 6)"
echo "Da tao bao cao tai: $output_file"
