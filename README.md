# Partnerships Cockpit

A Claude skill that builds a "Head of Partnerships cockpit": one folder Claude works inside so a partner or alliances leader can run the job from a single place.

**Who it's for:** partnerships, alliances and channel leaders at services, software or consulting companies who co-sell with cloud, data and AI platform partners.

## What you get
Ask Claude to set up your cockpit. It interviews you once, then builds:

```
CLAUDE.md  user.md  soul.md  anti-ai-style.md   who you are, how Claude behaves, how you write
raw-sources/                                    your originals, never edited
wiki/                                           living notes: partners, revenue, stakeholders, meetings
target-accounts/                                tiered partner account list, playbook, wave-1 briefs
outreach/                                       contact log + four-email sequences per contact
cockpit/                                        Monday pipeline brief + weekly review
```

## What it does
| Mode | You say | You get |
|---|---|---|
| Scaffold | "Set up my partnerships cockpit" | The folder above, filled from a one-message interview |
| Ingest | "Ingest my sources into the wiki" | Dated, sourced notes; conflicts logged, never silently resolved |
| Tier accounts | "Tier this partner account list" | Master-list CSV, one-page playbook, wave-1 account briefs |
| Outreach | "Map contacts at [partner] and draft outreach" | Contact map by tier, plus day 0 / 5 / 12 / 25 emails |
| Monday brief | "Run my Monday brief" | Year-to-date closed vs annual target, coverage, deals by stage, data check. Any CRM or a CSV export. Read-only |
| Dashboard | "Build my cockpit dashboard" | One-file HTML page: year-to-date pipeline vs target, stalled deals, data check, action items tagged by goal, weekly manager summary, partner-influence log |
| Weekly review | "Run my weekly review" | What moved, what is stale, top 3 actions |

## Install
**Option A: git clone**
```bash
git clone https://github.com/<your-username>/partnerships-cockpit ~/.claude/skills/partnerships-cockpit-repo
ln -s ~/.claude/skills/partnerships-cockpit-repo/partnerships-cockpit ~/.claude/skills/partnerships-cockpit
```

**Option B: download ZIP**
1. Click the green **Code** button, then **Download ZIP**, and unzip it.
2. Copy the inner folder `partnerships-cockpit` (the one that holds `SKILL.md`) into your Claude skills folder. For Claude Code that is `~/.claude/skills/`.

Then open the folder where you want your cockpit and start a new Claude session:

> Set up my partnerships cockpit.

## Principles built in
- **Drafts only.** Claude never sends anything.
- **The CRM is read-only.** The brief flags data problems and leaves them alone.
- **Originals are untouched.** `raw-sources/` is never edited.
- **No invented facts.** No made-up contacts, emails, numbers or customer names. Inference is labeled.
- **Conflicts are logged, not resolved.** Two sources disagree: both values, both sources, your call.
- **The output is a meeting.** The measure is closed-won revenue that traces to a partner motion.

## What's inside
- `partnerships-cockpit/SKILL.md`: when Claude uses it and the modes it runs.
- `partnerships-cockpit/references/`: the interview, architecture, wiki, tiering, outreach and brief playbooks.
- `partnerships-cockpit/templates/`: starter files for every layer.
- `partnerships-cockpit/scripts/scaffold.sh`: creates the empty folder layout. It never overwrites.
- `partnerships-cockpit/scripts/build_dashboard.py` and `templates/dashboard.html`: build the visual dashboard from a JSON file. Standard library only.

No company, customer, contact or deal data is included. You supply your own, and `.gitignore` keeps `raw-sources/` and `config.md` out of any repo you push.

## Customize
Edit `templates/anti-ai-style.md` to match your voice, `references/outreach-sequence.md` to change the email format, and `templates/pipeline-brief.config.md` for your stages.

## License
MIT
