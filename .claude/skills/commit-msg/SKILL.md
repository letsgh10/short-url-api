---
name: commit-msg
description: Analizuje zmiany w staging area (git diff --staged) i proponuje komunikat commita zgodny z Conventional Commits. Nie wykonuje commita.
disable-model-invocation: true
allowed-tools: Bash(git diff *)
---

## Zmiany w staging area (git diff --staged)

!`git diff --staged --stat ; git diff --staged | head -400`

## Instrukcje

1. Przeanalizuj powyższe zmiany. Jeśli staging area jest pusty, napisz to i zakończ. Nic nie dodawaj do indeksu.
2. Zaproponuj jeden komunikat w konwencji Conventional Commits: `typ(zakres): opis`, gdzie typ to `feat`, `fix`, `docs`, `test`, `chore`, `refactor` albo inny z listy Conventional Commits. Zakres jest opcjonalny (np. `frontend`). Opis w trybie rozkazującym, małymi literami, bez kropki na końcu, do ok. 72 znaków.
3. Jeśli zmiany mieszają kilka typów, zaproponuj podział na osobne commity i napisz, które pliki do którego należą.
4. Dodaj krótką treść (body) tylko wtedy, gdy zmiana nie wynika z tytułu, np. z powodu decyzji albo ograniczenia.
5. Nie dopisuj stopek `Co-Authored-By` ani wzmianek o Claude. Tak wymaga CLAUDE.md.
6. Nie uruchamiaj `git commit`, `git add` ani `git push`. Decyzję podejmuje użytkownik.
