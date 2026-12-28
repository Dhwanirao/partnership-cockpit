# Partnerships Cockpit

**Your whole partnerships job in one place, run by Claude.**

You tell Claude "set up my partnerships cockpit." It asks you a few questions once, then builds you a working folder and a visual dashboard. After that you can say things like "run my Monday brief" or "draft outreach to my Partner A rep" and it does the work.

Built for partnerships, alliances and channel leaders who co-sell with cloud, data and AI partners. **No coding needed.**

---

## The dashboard

Open it in any browser. It shows where you stand against your annual number, what is at risk, and what to do this week.

![Year-to-date pipeline dashboard: closed won, gap to target, open pipeline, weighted forecast, progress bar, deals by stage, stalled deals](docs/images/dashboard-year-to-date.jpg)

**Year to date.** Closed won against your annual target, the gap, how much open pipeline covers it, and whether you are ahead or behind the calendar. Deals are grouped by stage. Flags call out deals with a close date already past, deals parked on the last day of the year, and big deals that concentrate your risk. Stalled deals get their own list.

![This week tab: action items tagged by goal, status and priority date, with a weekly summary for your manager](docs/images/dashboard-this-week.jpg)

**This week.** Your action items, each tagged to a goal, a partner and a revenue number. The page shows how much of your open work is low-impact admin, so you can hand it off. One click builds a prompt that turns your list into a short weekly summary for your VP.

![Partner influence tab: a log of deals a partner influenced but did not source](docs/images/dashboard-partner-influence.jpg)

**Partner influence.** A simple log of deals a partner helped with but did not source, so that work is not lost.

*The numbers above are made-up sample data.*

---

## What Claude can do for you

| Say this | You get |
|---|---|
| "Set up my partnerships cockpit" | A folder of notes about you, your goals, your partners and your quota, filled in from one short interview |
| "Build my cockpit dashboard" | The dashboard above, built from your own deals |
| "Run my Monday brief" | A short, read-only pipeline summary: closed vs target, coverage, deals by stage, data problems. Works with HubSpot, Salesforce, other CRMs, or a spreadsheet export |
| "Tier this partner account list" | Your partner's customer list sorted into Tier 1, 2 and 3, with a one-page plan and a brief for each first-wave account |
| "Map contacts at [partner] and draft outreach" | Who to contact at the partner, plus a four-email sequence per person (day 0, 5, 12, 25) |
| "Add this to my wiki" | Your notes, calls and spreadsheets turned into a tidy, dated knowledge base. If two sources disagree, Claude shows you both and lets you decide |
| "Run my weekly review" | What moved, what is stale, and your top three actions |

## What a week looks like
1. **Monday:** ask for your Monday brief. Read the risks first.
2. **Monday:** rebuild the dashboard. Check stalled deals and past-due close dates.
3. **During the week:** log action items. Ask Claude to draft outreach and follow-ups.
4. **Friday:** copy the summary prompt, paste it into Claude, send the result to your VP.

## Safe by design
- **Claude never sends anything.** It writes drafts. You send them.
- **Your CRM is read-only.** Claude flags bad data and never changes it.
- **Your original files are never edited.**
- **Nothing is made up.** No invented contacts, emails, numbers or customer names. Guesses are labeled as guesses.
- **The dashboard stays on your computer.** It is a single file that makes no network calls, so opening it does not send your deals anywhere.

---

## Get started

### What you need
- Claude with skills enabled (Claude Code or the Claude desktop app)
- A folder on your computer where your cockpit will live
- Optional: a CRM connected to Claude, or a spreadsheet export of your deals

### Install (about 2 minutes)
1. On this page, click the green **Code** button, then **Download ZIP**. Unzip it.
2. Open the unzipped folder. Inside is another folder named `partnerships-cockpit`. That is the skill.
3. Copy that folder into your Claude skills folder. In Claude Code the skills folder is `.claude/skills` inside your home folder.
4. Open Claude in the folder where you want your cockpit, and start a new conversation.

*Comfortable with a terminal?* You can instead run:
```bash
git clone https://github.com/<your-username>/partnerships-cockpit ~/.claude/skills/partnerships-cockpit-repo
ln -s ~/.claude/skills/partnerships-cockpit-repo/partnerships-cockpit ~/.claude/skills/partnerships-cockpit
```

### Your first conversation
Type:

> Set up my partnerships cockpit.

Claude will ask you everything in one message: who you are, your quota, your partners, your best customer examples, and where your deal data lives. Answer what you can. Anything you skip is marked "to confirm."

Then type:

> Build my cockpit dashboard.

If Claude is connected to your CRM it pulls your deals. If not, it asks you to export them to a spreadsheet and uses that.

### Questions people ask
**Do I need to know how to code?** No. You talk to Claude in plain English.

**Which CRM does it work with?** Any. HubSpot and Salesforce are mapped out. For others, Claude shows you how it matched the fields and waits for your yes. A spreadsheet export works too.

**Does the dashboard update itself?** No. Ask Claude to rebuild it when you want fresh numbers. Your action items and notes stay put on the same computer and browser.

**Does it only cover this quarter?** No. It covers the current calendar year (or your fiscal year) against your annual target, with an optional quarter view.

**Can I share the dashboard with my VP?** Ask Claude to publish it as a private shared page. It will check with you first, because that puts your deal data on a hosted page.

---

## What's inside (for the curious)
- `partnerships-cockpit/SKILL.md`: when Claude uses the skill and the steps it follows.
- `partnerships-cockpit/references/`: the playbooks for the interview, wiki, account tiering, outreach, Monday brief and dashboard.
- `partnerships-cockpit/templates/`: starter files, including the dashboard page.
- `partnerships-cockpit/scripts/`: two small helpers that set up the folders and build the dashboard.

No company, customer, contact or deal data is included. You bring your own.

## Make it yours
Edit `templates/anti-ai-style.md` to match how you write, `references/outreach-sequence.md` to change the email format, and `templates/pipeline-brief.config.md` for your deal stages.

## License
MIT
