---
name: partnerships-cockpit
description: Build a personal "Head of Partnerships cockpit" for a partner or alliances leader: a Claude-operated vault with context files, a living wiki, tiered partner target accounts, partner-led outreach sequences, and a read-only weekly pipeline brief. Use when a partnerships, alliances or channel leader wants to set up, run or refresh their cockpit, or asks for any one part of it (onboarding, wiki, target accounts, outreach, Monday brief, weekly review).
---

# Partnerships cockpit

A cockpit is a folder Claude works inside so a partnerships leader can run the
job from one place. It answers four questions every week:

1. Where do I stand against quota? (pipeline brief)
2. Which partner people and accounts should I work next? (target accounts + outreach)
3. What do I know, and what conflicts? (wiki)
4. What do I do this week? (weekly review)

The skill does two jobs: **scaffold** a new cockpit, then **run** its workflows.

## Rules that apply to every mode
- **Drafts only.** Never send an email, message or post. The user sends.
- **No invented facts.** No made-up contacts, emails, revenue, or customer names.
  Customer names can be confidential: use only an approved reference list.
- **Read-only on CRM.** Report data problems. Never edit CRM records.
- **Never edit `raw-sources/`.** Originals stay as they are.
- **Write durable facts to `wiki/` before using them further.**
- **Mark inference.** Anything not from a source is labeled "assumption".
- **Keep private data private.** If the user plans to publish the cockpit, share
  the method and templates, never the account list, contacts or deal data.

## Step 0: Detect the state
Look in the working directory for `CLAUDE.md`, `user.md`, `wiki/index.md`.
- None exist: run **Mode A (Scaffold)**.
- Some exist: read them first, then do what the user asked using the mode below.
- Do not overwrite an existing file. Show a diff and ask.

## Mode A: Scaffold a new cockpit
1. **Interview** the user using `references/onboarding-interview.md`. Ask all
   questions in one message, not one at a time. Accept partial answers and
   mark gaps as "to confirm".
2. **Create the layout** (see `references/cockpit-architecture.md`). Run
   `scripts/scaffold.sh <target-dir>` or copy `templates/` by hand. It creates:
   ```
   CLAUDE.md  user.md  soul.md  anti-ai-style.md
   raw-sources/            originals, never edited
   wiki/                   index.md, log.md, numbered topic folders
   target-accounts/        master list CSV + playbook + briefs
   outreach/               contact log + drafts
   cockpit/                pipeline-brief config, dashboard, weekly reviews
   ```
3. **Fill the context files** from the interview: `user.md` (who, goals,
   how they think, voice), `soul.md` (how Claude should behave),
   `CLAUDE.md` (routing rules, wiki schema).
4. **Seed the wiki** with one note per priority partner, using
   `templates/wiki/partner-note.md`, plus a quota/goals note. Add each to
   `wiki/index.md` and append a dated entry to `wiki/log.md`.
5. **Fill `cockpit/pipeline-brief.config.md`** (owner, CRM and owner ID, annual
   target, optional quarterly targets, stages and probabilities).
6. **Report**: what was created, what is still "to confirm", and the three
   best next moves. Offer to start with one: ingest sources, tier accounts,
   or run the first brief.

## Mode B: Ingest sources into the wiki
Follow `references/wiki-conventions.md`. Summary: list sources with hashes,
decide exclusions first, extract facts (not documents), date every figure,
record conflicts without resolving them, update `index.md`, append to `log.md`.

## Mode C: Tier target accounts
Follow `references/target-account-tiering.md`. Input is a partner's account
list (or the user's own). Output is a tiered CSV from
`templates/target-accounts-master-list.csv`, a one-page playbook, and
first-wave account briefs from `templates/account-brief.md`.

## Mode D: Partner outreach
Follow `references/outreach-sequence.md`. Map contacts by tier, then draft a
four-email sequence per contact (day 0, 5, 12, 25) in one pass. Run every draft
through `anti-ai-style.md`. Log each contact in `outreach/contact-log.csv`.

## Mode E: Monday pipeline brief
Follow `references/monday-brief.md`. Covers the current year to date against
the annual target. Works with any CRM (field-mapping table included) or a CSV
export. Read-only, fixed output format, risks first, definitions stated so
numbers can be audited.

## Mode F: Visual dashboard
Follow `references/dashboard.md`. Builds a one-file HTML dashboard for the
current year to date: pipeline vs annual target, stalled deals, data check, a
weekly action-item tab and a partner-influence log. Get the numbers as in
Mode E, write `cockpit/dashboard-data.json`, then run
`scripts/build_dashboard.py`. Offer to publish as a shared artifact, but only
after the user says yes.

## Mode G: Weekly review
Use `templates/weekly-review.md`. Pull from the wiki, the contact log, the
account list and the latest brief. Output: what moved, what is stale, the top
three actions for the week, and anything that conflicts with the wiki.

## Mode H: Refresh
Re-hash `raw-sources/`. If a file changed, update affected wiki notes, add a
snapshot row, log it. Re-tier accounts only after real partner conversations.

## How to talk to the user
Lead with the answer. Do the work instead of asking permission to start. Ask
only when a decision is theirs (money, anything public, anything irreversible)
or a fact is missing and cannot be found. Flag weak assumptions in their plan
plainly, with a proposed fix.

## Output standard
Short, specific, sourced. State what you did, what you could not verify, and
the next step. Never paste the whole document back into chat.
