#!/bin/bash

check_ip() {
    local name="$1" ip="$2" dns="$3"
    local real
    real=$(nslookup "$name" "$dns" 2>/dev/null | awk '/^Name:/{f=1} f && /^Address/{print $2}')
    for r in $real; do
        [ "$r" = "$ip" ] && return 0
    done
    return 1
}

DNS="${1:-8.8.8.8}"

cat /etc/hosts | while read ip names; do
    case "$ip" in
        ''|\#*) continue ;;
        127.*|::1) continue ;;
    esac
    for name in $names; do
        if ! check_ip "$name" "$ip" "$DNS"; then
            echo "Bogus IP for $name in /etc/hosts!"
        fi
    done
done
