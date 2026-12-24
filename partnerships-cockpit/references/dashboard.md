# Visual dashboard

A single HTML page with three tabs. It is the visual version of the Monday
brief. It covers the **current year to date**, never a fixed quarter.

| Tab | Shows |
|---|---|
| Year to date | Closed won vs annual target, gap, open pipeline and coverage, weighted forecast, optional current-quarter tile, progress bar with a "time elapsed" marker, closed-won table, open pipeline by stage, stalled deals, data check, manual YTD correction |
| This week | Action items tagged by goal, with partner, revenue impact, status and priority date. Low-impact share of open items. A weekly summary for the user's manager |
| Partner influence | A log of deals a partner influenced but did not source, with owner and amount |

## How to build it
1. **Get the numbers** the way `references/monday-brief.md` does (CRM connector
   or CSV export, read-only). Use the config in `cockpit/pipeline-brief.config.md`.
2. **Write `cockpit/dashboard-data.json`.** Copy
   `templates/dashboard-data.example.json` and replace every value. Fields:

   | Field | Meaning |
   |---|---|
   | `owner`, `title` | Shown in the header |
   | `asOf` | Snapshot date, `YYYY-MM-DD`. Use today |
   | `periodStart`, `periodEnd` | Current calendar year (or fiscal year from the config) |
   | `annualTarget` | Bookings target for the period |
   | `quarterlyTargets` | `{"Q1":0,"Q2":0,"Q3":0,"Q4":0}` or `null` to hide the quarter tile |
   | `forecastSubmitted` | Number if the user submits a forecast, else `null` (the page then shows the weighted forecast) |
   | `concentrationThreshold` | Deals at or above this get a "large" flag |
   | `stalledMinAmount`, `stalledMinDays` | Stalled deal rule. Defaults 50000 and 14 |
   | `summaryAudience` | Who the weekly summary is for, e.g. "my VP" |
   | `goals`, `lowImpactGoal` | Goal tags for action items, and which one counts as low impact |
   | `stages` | Ordered list of `{name, p}`, highest probability first |
   | `won` | Closed-won deals in the period: `{name, close, amount}` |
   | `open` | Open deals: `{name, stage, close, amount, stageSince}`. `stage` must match a name in `stages`. `stageSince` is the date the deal entered its current stage, optional |

3. **Build the page:**
   ```bash
   python3 scripts/build_dashboard.py cockpit/dashboard-data.json cockpit/dashboard.html
   ```
   The script checks required fields and unknown stages, then writes one
   self-contained HTML file. No server, no network.
4. **Open it** in a browser and check: the headline numbers match the Monday
   brief, every open deal appears under a stage, the stalled list looks right.
5. **Tell the user** the as-of date, anything flagged in the data check, and
   that action items and notes are saved in the browser on that device.

## Refresh
Re-run steps 1 to 3. Action items, summaries, the YTD correction and influence
entries are stored in the browser, so a rebuilt page keeps them on the same
device and browser.

## Rules
- **Read-only.** The page never writes to the CRM. The data check flags
  problems and leaves them.
- **No invented numbers.** Every value in `dashboard-data.json` comes from the
  CRM or export. If a field is unknown, set it to `null` or leave it out.
- **Stage probabilities** come from the CRM when it stores them, else the config.
- **Never hard-code a year or quarter.** Take them from today's date and the config.
- **The stalled-deal flag can mislead.** Many deals sharing one stage-entry date
  usually means a bulk CRM update. Say so in the report.
- **Keep it private.** The built file holds real deal names and amounts.
  `.gitignore` excludes `cockpit/dashboard*.json` and `cockpit/dashboard.html`.

## Optional: publish as a shared Claude artifact
If the user wants a link, or action items shared across devices and people:
1. Ask first. Publishing puts deal data on a hosted page.
2. Publish `cockpit/dashboard.html` as a private artifact.
3. For shared, persistent action items, load the artifact capabilities skill and
   swap the `store` object in the page for the `db` capability. The page's
   `store.get` and `store.set` are the only storage calls.
4. To generate the weekly summary inside the page, the artifact `sample`
   capability can replace the copy-prompt button.

## Weekly summary without an artifact
The "Copy summary prompt" button copies a prompt built from the action items.
The user pastes it into Claude, then pastes the answer back into the page.
When the user asks Claude to write the summary directly, use the same rules:
headline first, progress by goal, next week's focus, then a "Low-impact work to
offload" section. Use only the action items. Under 250 words. No em-dashes.
