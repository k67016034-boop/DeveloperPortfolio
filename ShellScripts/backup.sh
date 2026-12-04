#!/bin/bash
# ==============================================================================
# Script Name : backup.sh
# Author      : Kartik Kumar
# Roll Number : 2601060014
# Course      : CSE103 — CS Fundamentals & Career Pathways Lab (Section C)
# University  : K.R. Mangalam University
# Description : Compresses a specified source folder into a timestamped .tar.gz
#               archive inside ~/DeveloperPortfolio_Backups/ and logs the result
#               to ~/DeveloperPortfolio_Backups/backup.log.
# Usage       : ./ShellScripts/backup.sh <source-folder>
# ==============================================================================

set -eu

# Step 1: Verify that a source folder argument was provided
if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_INPUT="$1"

# Step 2: Verify that the provided folder exists and is a directory
if [ ! -d "$SOURCE_INPUT" ]; then
    echo "Error: Source folder '${SOURCE_INPUT}' does not exist or is not a directory." >&2
    exit 1
fi

# Resolve absolute path cleanly (handles relative paths and trailing slashes)
SOURCE_ABS="$(cd "$SOURCE_INPUT" && pwd)"
PARENT_DIR="$(dirname "$SOURCE_ABS")"
BASE_NAME="$(basename "$SOURCE_ABS")"

# Step 3: Prepare backup destination directory and timestamped filename
BACKUP_DIR="${HOME}/DeveloperPortfolio_Backups"
LOG_FILE="${BACKUP_DIR}/backup.log"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIME="$(date '+%Y-%m-%d %H:%M:%S %Z')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

mkdir -p "$BACKUP_DIR"

# Step 4: Create the compressed backup archive
if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$BASE_NAME"; then
    ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"
    echo "Backup created successfully!"
    echo "  Source   : ${SOURCE_ABS}"
    echo "  Archive  : ${ARCHIVE_NAME}"
    echo "  Location : ${ARCHIVE_PATH}"
    echo "  Size     : ${ARCHIVE_SIZE}"
    echo "  Log File : ${LOG_FILE}"

    # Step 5: Append one structured log line to backup.log
    echo "[${LOG_TIME}] SUCCESS | source=${SOURCE_ABS} | archive=${ARCHIVE_NAME} | size=${ARCHIVE_SIZE}" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive for '${SOURCE_ABS}'." >&2
    echo "[${LOG_TIME}] FAILED  | source=${SOURCE_ABS} | archive=${ARCHIVE_NAME}" >> "$LOG_FILE"
    exit 1
fi
