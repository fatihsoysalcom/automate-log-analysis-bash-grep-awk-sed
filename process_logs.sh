#!/bin/bash

# This script demonstrates basic log file processing using grep, awk, and sed,
# simulating a common server administration task as described in the article.
# It highlights how shell scripts can automate repetitive data analysis.

LOG_FILE="dummy_access.log"

# --- 1. Create a dummy log file for demonstration --- 
echo "Generating a dummy log file: $LOG_FILE"
cat << EOF > "$LOG_FILE"
192.168.1.10 - - [10/Oct/2023:10:00:01 +0000] "GET /index.html HTTP/1.1" 200 1234 "-" "Mozilla/5.0"
192.168.1.11 - - [10/Oct/2023:10:00:05 +0000] "GET /api/data HTTP/1.1" 200 567 "-" "curl/7.68.0"
192.168.1.12 - - [10/Oct/2023:10:00:10 +0000] "GET /nonexistent HTTP/1.1" 404 250 "-" "Mozilla/5.0"
192.168.1.10 - - [10/Oct/2023:10:00:15 +0000] "POST /submit HTTP/1.1" 200 100 "-" "Mozilla/5.0"
192.168.1.13 - - [10/Oct/2023:10:00:20 +0000] "GET /admin HTTP/1.1" 500 300 "-" "Mozilla/5.0"
192.168.1.14 - - [10/Oct/2023:10:00:25 +0000] "GET /another/page HTTP/1.1" 200 800 "-" "Mozilla/5.0"
192.168.1.12 - - [10/Oct/2023:10:00:30 +0000] "GET /api/v2/error HTTP/1.1" 500 400 "-" "PostmanRuntime/7.26.8"
EOF
echo ""

# --- 2. Filter for error entries using 'grep' --- 
echo "--- Step 1: Filtering for 4xx or 5xx errors using 'grep' ---"
echo "(This identifies lines indicating potential issues, as mentioned in the article's context of checking system logs)"
# The article mentions using grep for processing data.
# Here, we filter lines containing " 404 " or " 500 " status codes.
grep -E " 404 | 500 " "$LOG_FILE"
echo ""

# --- 3. Extract specific fields from error entries using 'awk' --- 
echo "--- Step 2: Extracting IP, URL, and Status for errors using 'awk' ---"
echo "(Focusing on key information from the filtered lines for further analysis)"
# The article mentions using awk for processing data.
# We pipe the grep output to awk to extract the first field (IP),
# the 7th field (URL, assuming standard log format), and the 9th field (status code).
grep -E " 404 | 500 " "$LOG_FILE" | awk '{print "IP: " $1 ", URL: " $7 ", Status: " $9}'
echo ""

# --- 4. Transform and format output using 'sed' --- 
echo "--- Step 3: Formatting extracted error details using 'sed' ---"
echo "(Making the output more readable and categorized for reporting, demonstrating text transformation)"
# The article mentions using sed for processing data.
# We take the awk output and use sed to replace specific URLs with more descriptive labels.
grep -E " 404 | 500 " "$LOG_FILE" | \
awk '{print "IP: " $1 ", URL: " $7 ", Status: " $9}' | \
sed -E 's|URL: /admin|URL: [ADMIN_ACCESS]|g; s|URL: /api/v2/error|URL: [API_ERROR]|g'
echo ""

# --- 5. Clean up the dummy log file --- 
echo "Cleaning up dummy log file: $LOG_FILE"
rm "$LOG_FILE"
