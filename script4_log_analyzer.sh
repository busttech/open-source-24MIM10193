#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Mayank Jaiswal | Reg No: 24MIM10247
# Course: Open Source Software (OSS NGMC)
# Description: Reads a log file line by line using a while-read
#              loop, counts lines matching a keyword, and prints
#              a summary with the last 5 matching lines.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
#        Example: ./script4_log_analyzer.sh /var/log/syslog error
#        Default keyword is 'error' if not specified.
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                  # First argument: path to the log file
KEYWORD=${2:-"error"}       # Second argument: keyword to search (default: error)

# --- Counter variables ---
COUNT=0          # Counts lines matching the keyword
TOTAL=0          # Counts total lines read

echo "================================================================"
echo "         LOG FILE ANALYZER"
echo "================================================================"
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  ERROR: No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    echo ""
    exit 1
fi

# --- Check if the specified file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: File '$LOGFILE' not found."
    echo ""
    echo "  Common log files on Ubuntu/Debian:"
    echo "    /var/log/syslog      — general system messages"
    echo "    /var/log/auth.log    — authentication events"
    echo "    /var/log/kern.log    — kernel messages"
    echo "    /var/log/dpkg.log    — package manager activity"
    echo ""
    exit 1
fi

# --- Check if the file is empty ---
# A do-while retry style: warn user and offer to use a different keyword
if [ ! -s "$LOGFILE" ]; then
    echo "  WARNING: '$LOGFILE' appears to be empty."
    echo ""
    RETRY_COUNT=0
    MAX_RETRIES=3

    # Keep asking until user provides a non-empty file or gives up
    while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
        read -p "  Enter a different log file path (or press Enter to exit): " NEW_FILE
        if [ -z "$NEW_FILE" ]; then
            echo "  Exiting."
            exit 0
        elif [ -f "$NEW_FILE" ] && [ -s "$NEW_FILE" ]; then
            # Valid non-empty file provided — update LOGFILE and continue
            LOGFILE="$NEW_FILE"
            break
        else
            RETRY_COUNT=$((RETRY_COUNT + 1))
            echo "  File not found or still empty. Attempt $RETRY_COUNT of $MAX_RETRIES."
        fi
    done

    # If we exhausted retries, exit gracefully
    if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
        echo "  Max retries reached. Exiting."
        exit 1
    fi
fi

echo "  Log file : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""
echo "----------------------------------------------------------------"
echo "  SCANNING FILE..."
echo "----------------------------------------------------------------"
echo ""

# --- Temporary file to store matching lines ---
# mktemp creates a unique temp file to avoid hardcoded paths
MATCH_FILE=$(mktemp)

# --- while-read loop: read the log file one line at a time ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash from being treated as escape character
while IFS= read -r LINE; do
    TOTAL=$((TOTAL + 1))  # Increment total line counter

    # if-then: check if this line contains the keyword (case-insensitive with -i)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment match counter
        # Write matching line to temp file for later display
        echo "$LINE" >> "$MATCH_FILE"
    fi
done < "$LOGFILE"   # Redirect file content into the while loop

# --- Print summary results ---
echo "  Total lines read       : $TOTAL"
echo "  Lines matching keyword : $COUNT"
echo ""

# --- Calculate match percentage if there were any lines ---
if [ $TOTAL -gt 0 ]; then
    # Bash only does integer math; multiply by 100 first for percentage
    PERCENT=$(( (COUNT * 100) / TOTAL ))
    echo "  Match rate             : ${PERCENT}%"
fi

echo ""

# --- Show the last 5 matching lines if any were found ---
if [ $COUNT -gt 0 ]; then
    echo "----------------------------------------------------------------"
    echo "  LAST 5 LINES CONTAINING '$KEYWORD':"
    echo "----------------------------------------------------------------"
    echo ""
    # tail -n 5 gets the last 5 lines from the temp file of matches
    tail -n 5 "$MATCH_FILE" | while IFS= read -r MATCH_LINE; do
        # Truncate very long lines for readability (print first 100 chars)
        echo "  > ${MATCH_LINE:0:120}"
    done
    echo ""
else
    echo "  No lines matching '$KEYWORD' were found in this log file."
    echo ""
fi

# --- Clean up the temporary file ---
rm -f "$MATCH_FILE"

echo "================================================================"
echo "  Analysis complete."
echo "================================================================"
