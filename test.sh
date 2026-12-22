#!/bin/bash
set -eu
output=$(./app_calculator.sh 5 10)
if [[ "$output" != "Сумма: 15" ]]; then
    echo "FAIL: $output (ожидалось 15)"
    exit 1
fi
echo "PASS: $output"
[[ $(./app_calculator.sh -3 3) == "Сумма: 0" ]]
if ./app_calculator.sh 5 2>/dev/null || ./app_calculator.sh x 3 2>/dev/null; then exit 1; fi
echo 'PASS: -3 + 3, missing argument, invalid argument'
