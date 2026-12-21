#!/bin/sh

output=$(./apps/loadgen/loadgen --version)
status=$?

if [ "$status" -ne 0 ]; then
    printf 'FAIL: ожидался код 0, получен %s\n' "$status"
    exit 1
fi

if [ "$output" != "loadgen v1.0.0" ]; then
    printf 'FAIL: неожиданный вывод: %s\n' "$output"
    exit 1
fi

printf 'PASS: loadgen --version\n'
exit 0
