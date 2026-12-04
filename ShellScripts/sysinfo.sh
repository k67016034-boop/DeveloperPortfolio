#!/bin/bash
# ==============================================================================
# Script Name : sysinfo.sh
# Author      : Kartik Kumar
# Roll Number : 2601060014
# Course      : CSE103 — CS Fundamentals & Career Pathways Lab (Section C)
# University  : K.R. Mangalam University
# Description : Prints a formatted System Information Report including student
#               header, CPU model & core count, total/used memory, and top 3
#               processes by CPU usage. Works on Linux (lscpu/free) and macOS.
# Usage       : ./ShellScripts/sysinfo.sh
# ==============================================================================

set -eu

STUDENT_NAME="Kartik Kumar"
ROLL_NO="2601060014"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"
OS_KERNEL="$(uname -srm)"

# --- CPU Model & Core Count (Linux: lscpu / /proc/cpuinfo; macOS: sysctl) ---
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
    CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
elif [ -r /proc/cpuinfo ]; then
    CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
    CPU_CORES="$(grep -c '^processor' /proc/cpuinfo)"
elif command -v sysctl >/dev/null 2>&1; then
    CPU_MODEL="$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo 'Unknown CPU')"
    CPU_CORES="$(sysctl -n hw.ncpu 2>/dev/null || echo 'Unknown')"
else
    CPU_MODEL="Unknown CPU"
    CPU_CORES="Unknown"
fi

# --- Memory Usage (Linux: free -h + awk; macOS: sysctl + vm_stat + awk) ---
if command -v free >/dev/null 2>&1; then
    MEM_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
    MEM_USED="$(free -h | awk '/^Mem:/ {print $3}')"
    MEM_AVAIL="$(free -h | awk '/^Mem:/ {print $7}')"
elif command -v vm_stat >/dev/null 2>&1 && command -v sysctl >/dev/null 2>&1; then
    MEM_BYTES="$(sysctl -n hw.memsize)"
    PAGE_SIZE="$(vm_stat | awk '/page size of/ {for (i=1;i<=NF;i++) if ($i ~ /^[0-9]+$/) {print $i; exit}}')"
    MEM_STATS="$(vm_stat | awk -v total_bytes="$MEM_BYTES" -v ps="${PAGE_SIZE:-16384}" '
        /^Pages active:/                 { gsub(/\./, "", $3); active = $3 }
        /^Pages wired down:/             { gsub(/\./, "", $4); wired = $4 }
        /^Pages occupied by compressor:/ { gsub(/\./, "", $5); comp = $5 }
        END {
            gib = 1024 * 1024 * 1024;
            total = total_bytes / gib;
            used = (active + wired + comp) * ps / gib;
            avail = total - used;
            if (avail < 0) avail = 0;
            printf "%.2fGi %.2fGi %.2fGi", total, used, avail;
        }
    ')"
    MEM_TOTAL="$(echo "$MEM_STATS" | awk '{print $1}')"
    MEM_USED="$(echo "$MEM_STATS" | awk '{print $2}')"
    MEM_AVAIL="$(echo "$MEM_STATS" | awk '{print $3}')"
else
    MEM_TOTAL="Unknown"
    MEM_USED="Unknown"
    MEM_AVAIL="Unknown"
fi

# --- Formatted Report Output ---
echo "========================================================================"
echo "  SYSTEM INFORMATION REPORT"
echo "  Name: ${STUDENT_NAME} | Roll No: ${ROLL_NO} | Date: ${CURRENT_DATE}"
echo "========================================================================"
echo ""
echo "[1] Operating System & Kernel"
echo "    Kernel         : ${OS_KERNEL}"
echo ""
echo "[2] CPU Information"
echo "    CPU Model      : ${CPU_MODEL}"
echo "    CPU Cores      : ${CPU_CORES}"
echo ""
echo "[3] Memory Usage"
echo "    Total Memory   : ${MEM_TOTAL}"
echo "    Used Memory    : ${MEM_USED}"
echo "    Available      : ${MEM_AVAIL}"
echo ""
echo "[4] Top 3 Processes by CPU Usage"
printf "    %-8s %-15s %6s %6s  %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
printf "    %-8s %-15s %6s %6s  %s\n" "--------" "---------------" "------" "------" "------------------------------"
ps aux | awk 'NR > 1 {print}' | sort -k3 -nr | head -n 3 | awk '
{
    pid = $2;
    user = $1;
    cpu = $3;
    mem = $4;
    cmd = $11;
    n = split(cmd, parts, "/");
    short_cmd = parts[n];
    if (short_cmd == "") short_cmd = cmd;
    printf "    %-8s %-15s %5.1f%% %5.1f%%  %s\n", pid, user, cpu, mem, short_cmd;
}'
echo ""
echo "========================================================================"
echo "Report generated successfully."
echo "========================================================================"
