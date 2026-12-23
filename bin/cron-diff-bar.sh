#!/usr/bin/env sh
set -eu
file="${1:?usage: cron-diff-bar.sh FILE}"
add=$(crontab -l 2>/dev/null | diff -u "$file" - | grep -c '^+[^+]' || true)
del=$(crontab -l 2>/dev/null | diff -u "$file" - | grep -c '^-[^-]' || true)
c1=""; c2=""; rst=""
[ -z "${NO_COLOR:-}" ] && c1='\033[32m' && c2='\033[31m' && rst='\033[0m'
printf "${c1}+ %3d %s${rst}\n" "$add" "$(printf '%*s' "$add" '' | tr ' ' '#')"
printf "${c2}- %3d %s${rst}\n" "$del" "$(printf '%*s' "$del" '' | tr ' ' '-')"