#!/bin/bash

echo "===== Linux Security Log Analyzer ====="
echo

echo "Total log entries:"
wc -l < logs/auth.log
echo

echo "Successful logins:"
grep -c "Accepted password" logs/auth.log
echo

echo "Failed logins:"
grep -c "Failed password" logs/auth.log
echo

echo "Failed login IP addresses:"
grep "Failed password" logs/auth.log | awk '{print $(NF-3)}' | sort | uniq -c
echo

echo "Root login failures:"
grep -c "Failed password for root" logs/auth.log
echo

echo "===== Analysis Complete ====="
