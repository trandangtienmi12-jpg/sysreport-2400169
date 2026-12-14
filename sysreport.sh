#!/bin/bash
# Tac gia: Tran Dang Tien
# MSSV: 2400169
# Mo ta: Thu thap thong tin he thong Linux va xuat bao cao

if [ "$#" -ne 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

get_high_mem_procs() {
    ps aux --sort=-%mem | head -n 6
}

get_users_uid_1000() {
    awk -F: '$3 >= 1000 { print $1 ":" $3 }' /etc/passwd
}

DISK_USAGE_PCT=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')
PROC_COUNT=$(ps -e --no-headers | wc -l)

{
    echo "=========================================="
    echo "BAO CAO HE THONG LINUX - SYSREPORT"
    echo "=========================================="
    echo "Thoi diem tao bao cao  : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Ten may va kernel      : $(hostname) - $(uname -r)"
    echo "So tien trinh dang chay: ${PROC_COUNT}"
    echo ""
    echo "--- DUNG LUONG RAM (free -h) ---"
    free -h
    echo ""
    echo "--- DUNG LUONG PHAN VUNG / (df -h /) ---"
    df -h /
    echo ""
    echo "--- TOP 5 TIEN TRINH CHIEM NHIEU BO NHO NHAT ---"
    get_high_mem_procs
    echo ""
    echo "--- NGUOI DUNG CO UID >= 1000 ---"
    for entry in $(get_users_uid_1000); do
        uname_val="${entry%%:*}"
        uid_val="${entry##*:}"
        echo "User: $uname_val | UID: $uid_val"
    done
} > "$OUTPUT_FILE"

if [ "$DISK_USAGE_PCT" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE_PCT}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE_PCT}%)"
fi

{
    echo ""
    echo "--- DIA CHI IP CAC CARD MANG (ip -br addr) ---"
    ip -br addr
    echo ""
    echo "--- CAC CONG DANG LANG NGHE (ss -tuln) ---"
    ss -tuln
} >> "$OUTPUT_FILE"
