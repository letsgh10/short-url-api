#!/usr/bin/env bash
# PostToolUse (Edit|Write): po zmianie pliku .py w tests/ uruchamia `uv run pytest <plik>`.
# Przy niepowodzeniu zwraca JSON z additionalContext, żeby agent sam poprawił błąd.
# --no-cov: próg pokrycia dotyczy całego zestawu, jeden plik zawsze by go oblał.
# Wymaga jq i uv; bez nich hook po prostu nic nie robi.

command -v jq >/dev/null 2>&1 || exit 0
uv=$(command -v uv || echo "$HOME/.local/bin/uv")
[[ -x "$uv" ]] || exit 0

file=$(jq -r '.tool_input.file_path // empty')
root=${CLAUDE_PROJECT_DIR:-$PWD}
[[ "$file" == "$root"/tests/*.py && -f "$file" ]] || exit 0

cd "$root" || exit 0

out=$("$uv" run --quiet pytest "$file" --no-cov -q 2>&1)
status=$?

# 5 = brak testów w pliku (np. conftest.py), to nie jest błąd
if [[ $status -ne 0 && $status -ne 5 ]]; then
  jq -n --arg msg "pytest nie przeszedł po edycji ${file#"$root"/} (kod $status). Popraw błąd:
$(tail -c 6000 <<<"$out")" \
    '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $msg}}'
fi

exit 0
