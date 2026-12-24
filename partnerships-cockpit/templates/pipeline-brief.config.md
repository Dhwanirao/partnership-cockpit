# Pipeline brief config (placeholders: fill before first use)

- Owner: Your Name
- CRM: <HubSpot | Salesforce | other | CSV export>
- CRM owner ID or filter: 00000000
- Period: current calendar year (default). For a fiscal year, write its start month, e.g. "fiscal year starts February".
- Annual target (bookings): 0
- Target year: YYYY (update each year; Claude asks if this is not the current year)
- Quarterly targets (optional): Q1 0 / Q2 0 / Q3 0 / Q4 0
- Pipeline ID (if the CRM has several): your-pipeline-id
- Partner-sourced definition: all deals owned by the owner
- Partner-influenced: not tracked
- Concentration threshold: 200000

Stage probabilities. Delete this table if your CRM stores a probability per stage.

| Stage | Probability |
|---|---|
| Discovery | 0.2 |
| Scoping | 0.4 |
| Proposal | 0.6 |
| Negotiation | 0.8 |
| Awaiting Signatures | 0.9 |
| Closed Won | 1.0 |
| Closed Lost | 0.0 |
