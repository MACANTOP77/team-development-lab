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

output=$(TARGET_HOST=does-not-exist.invalid TARGET_PORT=wrong ./apps/loadgen/loadgen --version)
status=$?

if [ "$status" -ne 0 ]; then
    printf 'FAIL: --version с неверными настройками вернул код %s\n' "$status"
    exit 1
fi

if [ "$output" != "loadgen v1.0.0" ]; then
    printf 'FAIL: неверный вывод версии при ошибочных настройках: %s\n' "$output"
    exit 1
fi

printf 'PASS: --version с неверными сетевыми настройками\n'

printf 'PASS: loadgen --version\n'

output=$(TARGET_HOST=does-not-exist.invalid TARGET_PORT=wrong ./apps/loadgen/loadgen -V)
status=$?

if [ "$status" -ne 0 ]; then
    printf 'FAIL: -V вернул код %s\n' "$status"
    exit 1
fi

if [ "$output" != "loadgen v1.0.0" ]; then
    printf 'FAIL: неверный вывод -V: %s\n' "$output"
    exit 1
fi

printf 'PASS: -V с неверными сетевыми настройками\n'

exit 0
