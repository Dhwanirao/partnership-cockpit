# Wiki conventions

## Ingest steps
1. **List sources.** Record file name, size and SHA-256 so a refresh can tell
   what changed: `shasum -a 256 raw-sources/*`.
2. **Decide exclusions first.** Ask what must stay out (compensation,
   performance reviews, personal data, CRM links, owner aliases). Log what you
   excluded and why. Do not copy it into the wiki.
3. **Extract facts, not documents.** One note per entity or topic: a partner,
   an account, a quota, a meeting series. Link with `[[wikilinks]]`.
4. **Date everything.** "As of" on every figure, a `Source:` line on every note.
5. **Reconcile, do not resolve.** When sources disagree, write both values,
   name both sources, and add the item to the note's Conflicts section and to
   `wiki/index.md`. Close a conflict only when the user confirms in chat. Log
   who confirmed and when.
6. **Flag unverified claims.** Large numbers, compliance statements, and
   anything heard on a call but absent from a file get "not verified".
7. **Update `wiki/index.md`** whenever a note is added, renamed or removed.
8. **Append to `wiki/log.md`:** date, sources processed, notes created,
   notes updated, exclusions, conflicts, open questions. Never rewrite history.

## Note frontmatter
```yaml
---
type: partner | account | revenue | stakeholder | meeting | strategy | execution
updated: YYYY-MM-DD
sources: [file names]
status: current | stale | conflict
---
```

## Snapshot history
Notes with changing numbers end with a table:

| As of | Value | Source | Change |
|---|---|---|---|

On refresh, add a row. Do not overwrite the old value.

## Query rule
Answer from the wiki first. If a fact is missing, read `raw-sources/`, then
write the fact into the wiki before using it further.

## Stakeholder notes
Business roles only: name, title, company, what they own, how the user knows
them, last touch. No personal details, no compensation, no speculation.
