---
coid_base: OPS-BKL-001
coid_versioned: OPS-BKL-001-v0.1
title: SCSIC Programme Backlog
status: current
owner_role: Chief Governance Officer
produced_by: Codex
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder
repository: R-03 Operations
artefact_type: Programme Backlog
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - GOV-REP-SPEC-v0.1
  - OPS-DEC-001-v1.0
supersedes: null
superseded_by: null
---

# SCSIC Programme Backlog

## Active Sprint

| Task ID | Title | Owner | Stream | Status | Priority | Deliverable |
|---|---|---|---|---|---|---|
| TASK-E001 | Create nested vault, staging and archive structure | Codex | Engineering | done | critical | `G:\SCSIC\Vault`, `staging`, `Archive` |
| TASK-E002 | Scaffold R-00 through R-05 repositories | Codex | Engineering | done | critical | Vault repository folders |
| TASK-G001 | Promote governance baseline | Codex | Governance | done | critical | Reviewed governance files in `R-00-Constitution` |
| TASK-G002 | Create governance baseline review record | Codex | Governance | done | high | `REV-001-v1.0` |
| TASK-G003 | Create repository adoption decision | Codex | Governance | done | high | `OPS-DEC-001-v1.0` |
| TASK-X001 | Build programme backlog | Codex | Cross-stream | done | high | `OPS-BKL-001-v0.1` |
| TASK-K001 | Load available FY2026-27 budget data | Codex | Governance | done | high | Budget data in `R-02-Knowledge` |
| TASK-P001 | Build BNIPIP Budget Intelligence demo index | Codex | Architecture | done | high | `PRD-DMO-001-v0.1` |

## Ready Backlog

| Task ID | Title | Owner | Stream | Status | Priority | Acceptance Criteria |
|---|---|---|---|---|---|---|
| TASK-G004 | Create Enterprise Asset Register | Chief Governance Officer | Governance | backlog | high | Register includes COID, title, repository, status, owner and provenance |
| TASK-G005 | Create Enterprise Risk Register | Chief Governance Officer | Governance | backlog | high | Register includes risk ID, owner, probability, impact, mitigation and status |
| TASK-G006 | Define `current` status operating rule | Chief Governance Officer | Governance | backlog | medium | Document defines when `current` differs from `approved` |
| TASK-G007 | Consider AID prefix for future architectural integration decisions | Chief Governance Officer | Governance | backlog | medium | Prefix decision is either added to standards or rejected with rationale |
| TASK-E003 | Prepare engineering handover package | Chief Engineering Officer | Engineering | backlog | high | Package includes folder map, scripts, validation commands and tool assumptions |
| TASK-A001 | Create AI Capability Registry | Chief Enterprise Architect | Architecture | backlog | medium | Registry defines AI roles, capabilities, access and constraints |
| TASK-K002 | Recover or regenerate missing budget JSON datasets | Codex | Governance | backlog | high | Missing files from extraction summary are either located or recreated with provenance |
| TASK-K003 | Extract Budget Speech Table 5 ministry allocation matrix | Codex | Governance | backlog | high | Exact ministry/division allocations are verified against source document |
| TASK-K004 | Full Customs Tariff structured extraction | Codex | Governance | backlog | medium | Dedicated extraction process handles the 44K+ line tariff source |
| TASK-T001 | User opens Obsidian on `G:\SCSIC\Vault` | Founder | Engineering | backlog | high | Obsidian vault opens and displays R-00 through R-05 |
| TASK-T002 | User installs/enables Git for Windows | Founder | Engineering | backlog | medium | `git` is available on PATH or Obsidian Git can access Git |
| TASK-T003 | Configure Obsidian Dataview and Git plugins | Founder | Engineering | backlog | medium | Dataview queries and local Git workflow are available in vault |

## Blocked Items

No active foundation item is blocked. Tooling tasks depend on user-managed GUI setup.

