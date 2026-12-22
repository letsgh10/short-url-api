#!/usr/bin/env bash
# PreToolUse (Bash): blokuje wymuszony push (`git push --force`, `-f`, `+gałąź`).
# `--force-with-lease` przechodzi, bo nie nadpisze cudzych commitów, których nie widzieliśmy.
# Exit 2 = blokada wywołania, a stderr wraca do Claude'a jako powód.

input=$(cat)

# Bez jq sprawdzamy surowy JSON i mniej dokładnym wzorcem: hook ma nie przestać działać po cichu.
if command -v jq >/dev/null 2>&1; then
  cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
  start='(^|[;&|({`])[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*'
else
  cmd=$input
  start=''
fi
cmd=${cmd//$'\\\n'/ } # linie łamane ukośnikiem to jedno polecenie

git='git([[:space:]]+(-[Cc][[:space:]]+[^[:space:]]+|-[^[:space:];&|]+))*[[:space:]]+push'
force='([[:space:]]+[^;&|]*)?[[:space:]]+(--force|-[A-Za-z]*f[A-Za-z]*|\+[^[:space:];&|]+)([[:space:];&|)"]|$)'

if grep -Eq "${start}${git}${force}" <<<"$cmd"; then
  echo "Zablokowano: wymuszony push (git push --force) może bezpowrotnie nadpisać historię na serwerze. Zrób zwykły push, a jeśli nadpisanie jest konieczne, poproś użytkownika, żeby wykonał je samodzielnie." >&2
  exit 2
fi

exit 0
