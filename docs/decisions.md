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
