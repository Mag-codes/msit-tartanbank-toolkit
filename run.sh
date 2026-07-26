#!/bin/bash

# Step 1: Ensuring the environment is set up by running setup.sh
./setup.sh

# Step 2: raising an error if the transactions.csv file is missing
if [ ! -f data/transactions.csv ]; then
    echo "ERROR: data/transactions.csv is missing. Cannot run."
    exit 1
fi

# Step 3: building a dated report
report_file="reports/report_$(date +%Y-%m-%d).txt"

# Step 4: running the Python processor
python3 src/process.py data/transactions.csv "$report_file"

# Step 5: printing a short summary
tx_count=$(tail -n +2 data/transactions.csv | wc -l)
echo ""
echo "Summary"
echo "-------"
echo "Transactions in input: $tx_count"
echo "Flagged withdrawals:"
grep "tried to withdraw" "$report_file"

# Step 6: pointing out where the report is
echo ""
echo "Full report saved to: $report_file"
