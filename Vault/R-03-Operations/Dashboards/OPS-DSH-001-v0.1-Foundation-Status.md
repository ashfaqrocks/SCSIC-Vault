---
coid_base: OPS-DSH-001
coid_versioned: OPS-DSH-001-v0.1
title: Foundation Status Dashboard
status: current
owner_role: Chief Governance Officer
produced_by: Codex
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder
repository: R-03 Operations
artefact_type: Dashboard
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: VF
constitutional_references:
  - OPS-BKL-001-v0.1
  - OPS-DEC-001-v1.0
supersedes: null
superseded_by: null
---

# Foundation Status Dashboard

## Status

| Area | Status | Evidence |
|---|---|---|
| Vault root | Done | `G:\SCSIC\Vault` |
| Staging boundary | Done | `G:\SCSIC\staging` |
| Archive boundary | Done | `G:\SCSIC\Archive` |
| R-00 to R-05 scaffold | Done | Vault repository folders |
| Governance baseline | Done | `R-00-Constitution/Governance` |
| Review record | Done | `REV-001-v1.0` |
| Operational decision | Done | `OPS-DEC-001-v1.0` |
| Programme backlog | Done | `OPS-BKL-001-v0.1` |
| BNIPIP demo index | Done | `KNW-INT-001-v0.1` and `PRD-DMO-001-v0.1` |
| Obsidian GUI setup | User action | Open `G:\SCSIC\Vault` as vault |
| Git CLI setup | User action | Install/enable Git for Windows |

## Dataview Query - Open Backlog

```dataview
TABLE task_id, title, owner_role, status, priority
FROM "R-03-Operations/Backlog"
WHERE status != "done"
SORT priority ASC
```

