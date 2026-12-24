# Cockpit architecture

Four layers. Each has one job. Do not mix them.

| Layer | Files | Job | Who edits |
|---|---|---|---|
| Identity | `user.md`, `soul.md`, `CLAUDE.md`, `anti-ai-style.md` | Who the user is, how Claude behaves, how to write | User; Claude only when asked |
| Memory | `raw-sources/`, `wiki/` | Originals, and compiled facts with sources and dates | Claude edits `wiki/`; never `raw-sources/` |
| Pipeline | `target-accounts/`, `outreach/` | Which accounts and people to work, and the drafts | Claude drafts; user approves |
| Cadence | `cockpit/` | Quota math each Monday, review each week | Claude generates; user reads |

## Authority when files conflict
1. The user's current explicit request.
2. `user.md` for identity, goals and preferences.
3. `soul.md` for working behavior.
4. `anti-ai-style.md` for public writing.
5. The wiki for facts. If the wiki and a raw source disagree, log a conflict.

## Folder layout
```
cockpit/
  CLAUDE.md                 routing and wiki schema
  user.md  soul.md  anti-ai-style.md
  raw-sources/              never edited
  wiki/
    index.md                one line per note
    log.md                  append-only, newest at bottom
    01-Company-context/
    02-Partnerships/        one note per partner, one per outreach plan
    03-Revenue/             quota, pipeline snapshots, opportunities
    04-Stakeholders/        business roles only
    05-Meetings/            action items, call digests
    06-Strategy/            goals, quota definitions, tier targets
    07-Execution/           tracker snapshots
  target-accounts/
    master-list.csv  playbook.md  wave1-briefs.md
  outreach/
    contact-log.csv  drafts/
  cockpit/
    pipeline-brief.config.md  dashboard-data.json  dashboard.html  weekly-reviews/
```

## Design choices worth keeping
- **Plan around people, not rows.** 400 accounts across 20 partner reps is 20
  relationships. Rank reps by Tier 1 count and ask each for a warm intro.
- **The output is a meeting.** The measure is closed-won revenue that traces to
  a partner motion. Every artifact should move toward a meeting.
- **Reconcile, do not resolve.** Two sources disagree: write both, name both,
  log the conflict, wait for the user.
- **Date everything.** Every number carries an "as of" date and a source.
- **Read-only CRM.** The brief reports data problems. Fixes are the user's.
- **First pass is a first pass.** Tiering uses list metadata only. Re-tier
  after real partner conversations.
