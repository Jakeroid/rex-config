# Decisions

Append-only. Newest at the bottom. To change a decision, add a new entry with `Supersedes D-XXX`.

Template:

```md
## D-XXX · YYYY-MM-DD · Title
- Context:
- Decision:
- Alternatives:
- Status: accepted | superseded by D-XXX
```

---

## D-001 · 2026-12-04 · Use plain Markdown logs
- Context: need lightweight memory for an AI workflow
- Decision: two append-only Markdown files, `docs/decisions.md` and `docs/history.md`, with rules in `AGENTS.md`
- Alternatives: ADR folder (one file per decision), JSON logs
- Status: accepted

## D-002 · 2026-12-04 · Use SHA-256 git object format
- Context: GitHub remote `Jakeroid/rex-config` uses SHA-256; push from the local SHA-1 repo failed ("receiving end does not support this repository's hash algorithm")
- Decision: recreate the local repo with `--object-format=sha256` and replay the existing commits (same messages, dates and content)
- Alternatives: recreate the GitHub repo as SHA-1 (keeps wider tool compatibility, but means deleting the remote repo)
- Status: accepted
