#!/bin/bash
cat /etc/hosts | while read ip names; do
	case "$ip" in
		''|\#*) continue ;;
		127.*|::1) continue;;
	esac
	for name in $names; do
		real=$(nslookup "$name" 2>/dev/null | awk '/^Name:/{f=1} f && /^Address/{print $2}')
		found=0
		for r in $real; do
			[ "$r" = "$ip" ] && found=1
		done
		if [ "$found" -eq 0 ]; then
			echo "Bogus IP for $name in /etc/hosts!"
		fi
	done
done
