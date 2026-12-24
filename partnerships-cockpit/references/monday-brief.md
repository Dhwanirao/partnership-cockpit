# Monday pipeline brief

Read only. Never edit CRM records. Never apply the data-check corrections.
Inputs come from `cockpit/pipeline-brief.config.md`. If it still holds
placeholder values, stop and fill it with the user first.

## Period: the current year
The brief covers the **current year of use**, not a fixed quarter.
- Take today's date from the system. Period = January 1 to December 31 of the
  current calendar year, unless the config sets a fiscal year. Never hard-code
  a year or a quarter.
- Target = the annual target in the config. If the config has quarterly
  targets, also report the current quarter as a sub-line.
- When the year rolls over, the next brief uses the new year. Ask the user for
  the new annual target if the config still holds last year's.
- Convert dates to whatever format the CRM needs (ISO date, epoch ms, or a
  query filter) at run time. Do not store converted values in the config.

## Definitions (state them in the output)
- **Closed revenue (YTD):** deals for the owner, closed-won, close date in the year. Sum amount.
- **Open pipeline, unweighted:** deals for the owner, not closed, close date in the year. Sum amount.
- **Open pipeline, weighted:** each open deal times its stage probability.
- **Partner-sourced:** as defined in the config (a property filter, or all of the owner's deals).
- **Partner-influenced:** report only if the CRM tracks it. Otherwise say "not tracked".

## Steps
1. Query deals for the owner with a close date inside the year. Use the CRM's
   connector, SQL or search tool, or the exported file (see CRM adapter). If a
   call fails, say so. Do not guess.
2. Request: name, amount, stage, close date, is-closed, is-closed-won,
   last-modified date.
3. Compute:
   - Closed won: total and count.
   - Open pipeline: total and count, unweighted and weighted.
   - Gap = annual target minus closed won.
   - Coverage = unweighted open pipeline divided by gap. Also
     (weighted open + closed won) as a percent of target.
   - Pace: percent of target closed vs percent of year elapsed.
   - Current quarter sub-line (if quarterly targets exist): closed won,
     open pipeline closing this quarter, gap.
4. Group open deals by stage, largest first within each stage.
5. **Data check** (report only):
   - Open deals with a close date already in the past.
   - Open deals closing on the last day of the year or of a quarter (possible placeholder).
   - Any single deal above the concentration threshold (default 20% of target
     or the config value).

## Output
Owner name and as-of timestamp at the top. Risks first. Four sections in this
order, each under 8 lines:
1. **Headline:** year-to-date closed won vs annual target, percent to goal,
   gap, pace vs time elapsed.
2. **Pipeline:** unweighted and weighted totals, coverage of the gap, and the
   current-quarter sub-line if it applies.
3. **Deals by stage.**
4. **Data check.**

Then one line: "Biggest risk this week: ...".

## Coverage guide
- Under 2x gap unweighted: thin. Say so first.
- 3x or more: healthy, but check concentration and placeholder dates.
- Late in the year, discount deals whose close date is past or whose stage is
  early. Say so.
Adjust to the user's own history if they give one.

## CRM adapter
The brief needs seven facts per deal. Map them to whatever CRM the user has.

| Fact | HubSpot | Salesforce | CSV or Sheet export |
|---|---|---|---|
| Owner | `hubspot_owner_id` | `OwnerId` | Owner column |
| Amount | `amount` | `Amount` | Amount column |
| Stage | `dealstage` | `StageName` | Stage column |
| Close date | `closedate` | `CloseDate` | Close date column |
| Is closed | `hs_is_closed` | `IsClosed` | derive from stage |
| Is won | `hs_is_closed_won` | `IsWon` | derive from stage |
| Last modified | `hs_lastmodifieddate` | `LastModifiedDate` | optional |

Other CRMs (Pipedrive, Attio, Dynamics, Zoho, Close): find the equivalent
field names, show the user the mapping, and get a yes before running.

**Stage probabilities.** If the CRM stores a probability per stage (Salesforce
does), use it and say so. Otherwise use the table in the config.

**No connector?** Ask the user to export open and closed deals for the year to
CSV or a Google Sheet, with the columns above. Run the same math on the file.
Say in the output that the data came from an export and give its date.

**Check access first.** If the connector is read-only, good. If it can write,
still never write.

## After the brief
Save a copy as `cockpit/weekly-reviews/YYYY-MM-DD-brief.md` and append the
headline numbers to the revenue snapshot note in the wiki, with the as-of date.
