# History

Append-only. One entry per task or session. Newest at the bottom.

Template:

```md
## YYYY-MM-DD · Title
- Did:
- Decisions: D-XXX (or none)
- Next:
```

---

## 2026-12-04 · Project setup
- Did: created AGENTS.md, CLAUDE.md, docs/decisions.md, docs/history.md
- Decisions: D-001
- Next: define first workflow

## 2026-12-04 · Git setup
- Did: initialized git repo (branch `main`), added remote `origin` (https://github.com/Jakeroid/rex-config), added `.gitignore` (`.DS_Store`), made initial commit
- Decisions: none
- Next: define first workflow

## 2026-12-04 · Switch repo to SHA-256 and push
- Did: first push failed due to hash format mismatch; renamed old repo to `.git-sha1-backup/` (excluded locally), re-initialized as SHA-256, replayed both commits, pushed `main` to `origin`
- Decisions: D-002
- Next: decide whether to delete `.git-sha1-backup/`; define first workflow
