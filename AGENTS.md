# Project agent instructions

## Purpose

Build the user's Rex config, based on their WezTerm config (https://github.com/Jakeroid/wezterm-config). See `README.md`.

## Logs

This project keeps two append-only logs in `docs/`:

- `docs/decisions.md`: why we chose something.
- `docs/history.md`: what was done, and when.

## Tasks

Open work lives in `docs/tasks/`, one file per task (`NNN-short-slug.md`, see D-004). Check it at the start of a session.

## Rules

1. At the start of a session, read `docs/decisions.md` and the last ~10 entries of `docs/history.md`.
2. After each task, append an entry to `docs/history.md`.
3. When a real choice is made (tool, structure, approach), append an entry to `docs/decisions.md` and reference its ID from the history entry.
4. Append only. Never rewrite or delete old entries. To change a decision, add a new one that says `Supersedes D-XXX`.
5. Newest entries go at the bottom. Decision IDs are sequential: D-001, D-002, ...
