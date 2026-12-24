# Target account tiering

## Inputs
1. Partner account list(s) and which columns they hold (segment, size,
   customer type, territory owner, priority flags, cloud).
2. The user's offers and approved reference customers, with the industry of each.
3. What counts as a fit: industries, company size, existing cloud.

## Steps
1. **Profile the list.** Count accounts and the partner reps or managers on it.
   Note what the list does not say. Example: it names a territory manager but
   not the account executive, so the first ask to every manager is "who is the
   AE on this account?".
2. **Plan around people.** 400 accounts across 20 reps is 20 relationships.
   Rank reps by Tier 1 count.
3. **Write the tiering rules before applying them.** Typical shape:
   - **Tier 1:** segment or name matches a reference customer, plus a strong
     signal (already on the partner's cloud, high-priority workload, large
     headcount).
   - **Tier 2:** partial match.
   - **Tier 3:** the rest.
4. **Label it a first pass.** It comes from list metadata only.
5. **Find overlap.** Accounts on two partners' lists support a two-partner
   story. Work them with both from the start.
6. **Write the master list** with `templates/target-accounts-master-list.csv`.
7. **Write the playbook** (one page): what the lists show, tiering rules, top
   reps by Tier 1 count, overlap accounts, offer-to-account fit table, the
   first three moves.
8. **Pick wave 1.** About 10 accounts per partner across 3 reps each.
9. **Write a brief per wave-1 account** with `templates/account-brief.md`.

## Offer-to-account fit table
Build one from the user's offers. Shape:

| Account type | Lead with | Proof point |
|---|---|---|

Cite only references the user has approved.

## Verify before any outreach
Wave-1 hypotheses come from list data and industry, not news. Before outreach,
check recent signals: contact-data scoops and intent, the latest annual report
or earnings call, hiring posts, executive changes. Contact-data lookups can
spend credits, so ask before running them in bulk.

## 30-60-90
- **Weeks 1-2, prepare:** pick wave 1, build briefs, find the user's existing
  contact at each partner and ask for the warm intro, add a partner-specific
  slide that shows how the user's engineers build on that partner's stack.
- **Weeks 2-4, activate:** a 30-minute account-planning call with each target
  rep. Show 3 to 5 accounts, not the whole list. Ask which they are trying to
  move this quarter and who the right person is. Offer something back: a joint
  workshop, technical help on a stuck deal, a referral. Register opportunities
  through the partner's co-sell portal.
- **Weeks 4-12, intros:** double opt-in. The partner forwards the user's draft,
  the customer replies, the user follows up within 24 hours. Target 2 to 3
  intros per week. A 20-minute weekly pipeline review. Draft nudges for stale
  intros.

## Rules
- Do not invent contacts, emails or revenue. Mark anything inferred.
- Keep customer data out of any public repo. Share the method, not the list.
