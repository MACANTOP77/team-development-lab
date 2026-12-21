#!/bin/sh

check_help() {
    if [ "$status" -ne 0 ]; then
        printf 'FAIL: --help вернул код %s\n' "$status"
        exit 1
    fi

    for fragment in 'Usage: loadgen' '--help' '--version'; do
        if ! printf '%s\n' "$output" | grep -Fq -- "$fragment"; then
            printf 'FAIL: в справке отсутствует %s\n' "$fragment"
            exit 1
        fi
    done
}

output=$(./apps/loadgen/loadgen --help)
status=$?
check_help
printf 'PASS: loadgen --help\n'

output=$(TARGET_HOST=does-not-exist.invalid TARGET_PORT=wrong ./apps/loadgen/loadgen --help)
status=$?
check_help
printf 'PASS: --help с неверными сетевыми настройками\n'

output=$(TARGET_HOST=does-not-exist.invalid TARGET_PORT=wrong ./apps/loadgen/loadgen -h)
status=$?
check_help
printf 'PASS: -h с неверными сетевыми настройками\n'

exit 0
