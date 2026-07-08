---
coid_base: GOV-REP-SPEC
coid_versioned: GOV-REP-SPEC-v0.1
title: SCSIC Enterprise Repository Specifications
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (pending)
repository: R-00 Constitution
artefact_type: Governance Specification
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - CONST-001 (Enterprise Constitution, pending)
  - ADR-0007 (Vendor Independence)
  - CD-06 (Repositories are Logical)
  - CD-14 (Institutional Hierarchy)
dependencies:
  - GOV-DOC-STD-v0.1 (Document Standards)
supersedes: null
superseded_by: null
---

# SCSIC Enterprise Repository Specifications v0.1

## 1. Purpose

This specification defines the six constitutional Enterprise Repositories of SCSIC. Each repository is a **logical constitutional object** â€” not a physical storage location. Physical implementations (Obsidian folders, Git repositories, databases, graph stores) are mappings of these logical repositories and may change without constitutional amendment.

This specification provides the governance rules, ownership, content types, AI permissions, and Founder Phase physical mapping for each repository.

---

## 2. Repository Inventory

| Repository | COID Prefix | Purpose | Strategic Priority |
|---|---|---|---|
| R-00 Constitution | `CON` | Supreme governance artefacts | Foundational |
| R-01 Enterprise Architecture | `EA` | Architectural specifications and models | Foundational |
| R-02 Knowledge | `KNW` | Institutional intelligence and research | Operational |
| R-03 Operations | `OPS` | Operational procedures and playbooks | Operational |
| R-04 AI | `AI` | AI operating model and governance | Enabling |
| R-05 Products | `PRD` | Product specifications and deliverables | Value |

---

## 3. R-00 â€” Constitution Repository

### 3.1 Purpose

The Constitution Repository holds all artefacts that define what SCSIC is, how it is governed, and what rules are permanent. Contents of this repository have the highest governance authority and the strictest change control.

### 3.2 Owner

**Role:** Chief Enterprise Architect (ChatGPT)
**Approval Authority:** Founder

### 3.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| Enterprise Constitution | `CONST-001` | SCSIC Enterprise Constitution |
| Volume | `VOL-XXX` | Volume 0 â€” Constitutional Charter |
| CANON | `CAN-XXX` | CANON-001 (Constitutional Operating Specification), CANON-002 (Enterprise Asset Specification) |
| ADR | `ADR-XXXX` | ADR-0001 through ADR-0015+ |
| Constitutional Principle | `CPR-XXX` | Living Constitution principle, Operational Precedence principle |
| Founder Directive | `FD-XXXX` | FD-0001 (Accelerated Delivery Programme) |

### 3.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | Full | N/A | Recommends |
| Chief Governance Officer | Full | Governance artefacts only | Constitutional compliance | N/A |
| Chief Engineering Officer | Full | No | N/A | No |
| Founder | Full | Full | Full | **Sole authority** |

### 3.5 Lifecycle

- **Permanent.** Constitutional artefacts are never deleted.
- Versioned via COID_VERSIONED. Previous versions are immutable and retained indefinitely.
- Deprecation is permitted (status changes to `deprecated`) but the artefact remains in the repository.
- Supersession creates a new COID_VERSIONED of the replacement artefact with a `supersedes` reference.

### 3.6 Quality Rules

- Every artefact must pass Independent Review (Chief Governance Officer) before Founder approval.
- Every artefact must reference its constitutional authority basis.
- ADRs must state the decision, context, alternatives considered, and consequences.
- No artefact may reference a specific software product as a constitutional requirement (CD-1, ADR-0007).

### 3.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-00-Constitution/
    â”œâ”€â”€ Enterprise-Constitution/
    â”‚   â””â”€â”€ CONST-001-v0.1.md
    â”œâ”€â”€ Volumes/
    â”‚   â”œâ”€â”€ VOL-000-v1.0-Constitutional-Charter.md
    â”‚   â”œâ”€â”€ VOL-001-v0.1-Enterprise-Engineering-Platform.md
    â”‚   â””â”€â”€ ...
    â”œâ”€â”€ CANONs/
    â”‚   â”œâ”€â”€ CAN-001-v2.0-Constitutional-Operating-Specification.md
    â”‚   â”œâ”€â”€ CAN-002-v0.1-Enterprise-Asset-Specification.md
    â”‚   â””â”€â”€ ...
    â”œâ”€â”€ ADRs/
    â”‚   â”œâ”€â”€ ADR-0001-v1.0.md
    â”‚   â”œâ”€â”€ ADR-0002-v1.0.md
    â”‚   â”œâ”€â”€ ADR-0002-v2.0.md (if amended)
    â”‚   â””â”€â”€ ...
    â”œâ”€â”€ Principles/
    â”‚   â””â”€â”€ CPR-001-v1.0.md
    â””â”€â”€ Directives/
        â””â”€â”€ FD-0001-v1.0.md
```

**Git Branch:** All approved artefacts on `main`. Drafts on `draft`. Under review on `review`.

---

## 4. R-01 â€” Enterprise Architecture Repository

### 4.1 Purpose

Holds all artefacts that define what SCSIC should become â€” its target architecture, reference models, meta-models, ontologies, and design patterns. These are specifications, not implementations.

### 4.2 Owner

**Role:** Chief Enterprise Architect (ChatGPT)
**Approval Authority:** Founder (for major specifications), Lead Architect (for minor updates)

### 4.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| Enterprise Meta-Model | `EA-MM-XXX` | Enterprise object definitions, attribute specifications |
| Object Catalogue | `EA-OC-XXX` | Catalogue of enterprise object types |
| Enterprise Ontology | `EA-ONT-XXX` | Relationship definitions, semantic rules |
| Reference Architecture | `EA-RA-XXX` | Enterprise, AI, Information, Knowledge reference architectures |
| Architecture Decision (non-constitutional) | `EA-AD-XXX` | Implementation-level architecture decisions |
| Capability Model | `EA-CAP-XXX` | Enterprise capability definitions and mappings |
| Layer Specification | `EA-LAY-XXX` | Enterprise domain layer definitions (six-layer model) |

### 4.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | Full | N/A | Major specs â†’ Founder; minor â†’ self |
| Chief Governance Officer | Full | No | Architectural consistency with Constitution | N/A |
| Chief Engineering Officer | Full | No | Implementation feasibility advisory | No |
| Founder | Full | Full | Full | **Final authority** |

### 4.5 Lifecycle

- **Long-lived.** Architecture artefacts evolve with the enterprise.
- Subject to progressive elaboration (CD-15). v0.1 minimum scope, v1.0 after operational validation.
- Superseded architectures are retained (not deleted) for audit trail.

### 4.6 Quality Rules

- Must be consistent with Volume 0, Enterprise Constitution, and approved CANONs.
- Must distinguish between Logical, Information, and Physical layers (ADR-0004).
- Must not prescribe specific technology products at the logical or information layer.
- Must include evidence classification for all assertions.

### 4.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-01-Enterprise-Architecture/
    â”œâ”€â”€ Meta-Model/
    â”‚   â””â”€â”€ EA-MM-001-v0.1.md
    â”œâ”€â”€ Object-Catalogue/
    â”‚   â””â”€â”€ EA-OC-001-v0.1.md
    â”œâ”€â”€ Ontology/
    â”‚   â””â”€â”€ EA-ONT-001-v0.1.md
    â”œâ”€â”€ Reference-Architectures/
    â”‚   â”œâ”€â”€ EA-RA-001-v1.0-Enterprise-Reference-Architecture.md
    â”‚   â”œâ”€â”€ EA-RA-002-v1.0-AI-Reference-Model.md
    â”‚   â””â”€â”€ EA-RA-003-v1.0-Information-Architecture.md
    â”œâ”€â”€ Capability-Model/
    â”‚   â””â”€â”€ EA-CAP-001-v1.0.md
    â””â”€â”€ Layer-Specifications/
        â””â”€â”€ EA-LAY-001-v0.1-Enterprise-Domain-Layers.md
```

---

## 5. R-02 â€” Knowledge Repository

### 5.1 Purpose

Holds all institutional intelligence â€” research, data, evidence, analysed intelligence products, and source material. This is the repository that produces immediate business value for the Founder.

### 5.2 Owner

**Role:** Chief Governance Officer (z.ai) for structure and quality; Chief Enterprise Architect (ChatGPT) for intelligence methodology; Founder for source validation
**Approval Authority:** Founder (for intelligence products), Stream owners (for raw data)

### 5.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| Research Document | `KNW-RES-XXX` | Sector analyses, market research, policy reviews |
| Intelligence Product | `KNW-INT-XXX` | Investment briefs, opportunity assessments, risk analyses |
| Dataset | `KNW-DAT-XXX` | Budget extractions, project data, economic indicators |
| Evidence Item | `KNW-EVD-XXX` | Primary source references, verified facts, stakeholder inputs |
| Ministry Profile | `KNW-MIN-XXX` | Ministry capability assessments, budget histories, key personnel |
| Organisation Profile | `KNW-ORG-XXX` | DFI profiles, company profiles, PPP participant profiles |
| Source Document | `KNW-SRC-XXX` | Raw government documents, legislation, reports |

### 5.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | Intelligence methodology and products | Analytical quality | Intelligence products |
| Chief Governance Officer | Full | Structure, metadata, compliance | Evidence classification and compliance | Metadata standards |
| Chief Engineering Officer | Full | Raw data extractions, scripts | Data quality | Data pipelines |
| Founder | Full | Full | Full | **Final authority on all intelligence** |

### 5.5 Lifecycle

- **Active accumulation.** This repository grows continuously as new intelligence is produced.
- Source documents are immutable once ingested (VF-grade extraction).
- Intelligence products are versioned. New versions may supersede older ones.
- Evidence Gaps (EG-classified items) are tracked and resolved over time.

### 5.6 Quality Rules

- Every factual assertion must carry an evidence classification tag (VF, AF, SH, SR, EG, CW).
- Every dataset must include a data dictionary and provenance metadata.
- Intelligence products must reference their evidence basis.
- Evidence Gaps must be explicitly recorded and tracked.

### 5.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-02-Knowledge/
    â”œâ”€â”€ Research/
    â”‚   â””â”€â”€ KNW-RES-001-v0.1.md
    â”œâ”€â”€ Intelligence/
    â”‚   â””â”€â”€ KNW-INT-001-v0.1.md
    â”œâ”€â”€ Data/
    â”‚   â”œâ”€â”€ Budget/
    â”‚   â”‚   â”œâ”€â”€ KNW-DAT-001-v0.1-FY2026-27-Macro-Fiscal.json
    â”‚   â”‚   â”œâ”€â”€ KNW-DAT-002-v0.1-FY2026-27-Ministry-Allocations.json
    â”‚   â”‚   â””â”€â”€ ...
    â”‚   â”œâ”€â”€ Projects/
    â”‚   â””â”€â”€ Economic-Indicators/
    â”œâ”€â”€ Evidence/
    â”‚   â””â”€â”€ KNW-EVD-001-v1.0.md
    â”œâ”€â”€ Ministries/
    â”‚   â””â”€â”€ KNW-MIN-001-v0.1-Ministry-of-Finance.md
    â”œâ”€â”€ Organisations/
    â”‚   â”œâ”€â”€ KNW-ORG-001-v0.1-World-Bank.md
    â”‚   â””â”€â”€ ...
    â””â”€â”€ Sources/
        â”œâ”€â”€ KNW-SRC-001-Budget-Speech-FY2026-27.md
        â””â”€â”€ ...
```

---

## 6. R-03 â€” Operations Repository

### 6.1 Purpose

Holds all operational procedures, playbooks, runbooks, and workflow definitions that govern how SCSIC operates day-to-day. These are the "how we work" documents.

### 6.2 Owner

**Role:** Chief Governance Officer (z.ai)
**Approval Authority:** Chief Governance Officer (for SOPs), ARB (for process changes), Founder (for governance process changes)

### 6.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| Standard Operating Procedure | `OPS-SOP-XXX` | Artefact creation, review cycle, Git operations, AI handover, vault backup |
| Playbook | `OPS-PB-XXX` | Intelligence production playbook, budget extraction playbook |
| Workflow Definition | `OPS-WF-XXX` | Review pipeline workflow, approval workflow, data ingestion workflow |
| Runbook | `OPS-RB-XXX` | Incident response, vault recovery, backup restoration |
| Template | `OPS-TPL-XXX` | Document templates (CANON, ADR, Volume, Ministry, Research, Decision, Review) |

### 6.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | No | Architectural consistency | No |
| Chief Governance Officer | Full | Full | N/A | SOPs and templates |
| Chief Engineering Officer | Full | Automation scripts, runbooks | Technical feasibility | Engineering runbooks |
| Founder | Full | Full | Full | **Final authority** |

### 6.5 Lifecycle

- **Evolving.** Operational procedures are updated as the platform matures.
- Versioned when materially changed.
- Superseded procedures are archived (not deleted) for reference.

### 6.6 Quality Rules

- Every SOP must define: purpose, scope, responsible roles, step-by-step procedure, expected outputs, and exception handling.
- Every workflow must define: trigger, steps, execution agent, validator, expected output, success condition (Finding #8).
- Templates must comply with Document Standards (GOV-DOC-STD).

### 6.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-03-Operations/
    â”œâ”€â”€ SOPs/
    â”‚   â”œâ”€â”€ OPS-SOP-001-v0.1-Artefact-Creation.md
    â”‚   â”œâ”€â”€ OPS-SOP-002-v0.1-Review-Cycle.md
    â”‚   â”œâ”€â”€ OPS-SOP-003-v0.1-Git-Operations.md
    â”‚   â”œâ”€â”€ OPS-SOP-004-v0.1-AI-Handover.md
    â”‚   â””â”€â”€ OPS-SOP-005-v0.1-Vault-Backup.md
    â”œâ”€â”€ Playbooks/
    â”‚   â””â”€â”€ OPS-PB-001-v0.1-Intelligence-Production.md
    â”œâ”€â”€ Workflows/
    â”‚   â”œâ”€â”€ OPS-WF-001-v0.1-Review-Pipeline.md
    â”‚   â””â”€â”€ OPS-WF-002-v0.1-Approval-Workflow.md
    â”œâ”€â”€ Runbooks/
    â”‚   â””â”€â”€ OPS-RB-001-v0.1-Vault-Recovery.md
    â””â”€â”€ Templates/
        â”œâ”€â”€ OPS-TPL-001-v1.0-CANON.md
        â”œâ”€â”€ OPS-TPL-002-v1.0-ADR.md
        â”œâ”€â”€ OPS-TPL-003-v1.0-Volume.md
        â”œâ”€â”€ OPS-TPL-004-v1.0-Ministry.md
        â”œâ”€â”€ OPS-TPL-005-v1.0-Research.md
        â”œâ”€â”€ OPS-TPL-006-v1.0-Decision.md
        â””â”€â”€ OPS-TPL-007-v1.0-Review.md
```

---

## 7. R-04 â€” AI Repository

### 7.1 Purpose

Holds all artefacts related to the AI operating model â€” how AI entities are governed, what roles they occupy, how they interact, and what constraints apply to their operation.

### 7.2 Owner

**Role:** Chief Enterprise Architect (ChatGPT)
**Approval Authority:** Founder

### 7.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| AI Operating Model | `AI-OM-XXX` | AI role definitions, interaction protocols, quality standards |
| Prompt Specification | `AI-PRM-XXX` | System prompts, review prompts, extraction prompts |
| AI Governance Policy | `AI-GOV-XXX` | AI permission boundaries, data handling, output validation |
| AI Capability Assessment | `AI-CAP-XXX` | Per-AI capability evaluations, fitness-for-purpose assessments |
| Integration Specification | `AI-INT-XXX` | API integrations, tool configurations, workflow automations |

### 7.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | Full | N/A | Recommends |
| Chief Governance Officer | Full | AI governance policies | Constitutional compliance | N/A |
| Chief Engineering Officer | Full | Integration specs, automation configs | Technical feasibility | Engineering implementations |
| Founder | Full | Full | Full | **Final authority** |

### 7.5 Lifecycle

- **Evolving with AI capability.** As new AI entities join, this repository grows.
- Versioned when AI operating model changes materially.
- Historical AI role assignments are retained for audit trail.

### 7.6 Quality Rules

- AI roles must reference constitutional role definitions, not product names (CD-3, ADR-0007).
- Every AI integration must specify: provider, model, purpose, data boundaries, output validation.
- AI governance policies must be consistent with Volume 0 AI Reference Model.

### 7.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-04-AI/
    â”œâ”€â”€ Operating-Model/
    â”‚   â””â”€â”€ AI-OM-001-v0.1-SCSIC-AI-Operating-Model.md
    â”œâ”€â”€ Prompts/
    â”‚   â””â”€â”€ AI-PRM-001-v0.1.md
    â”œâ”€â”€ Governance/
    â”‚   â””â”€â”€ AI-GOV-001-v0.1-AI-Permission-Boundaries.md
    â””â”€â”€ Integration/
        â””â”€â”€ AI-INT-001-v0.1-Local-REST-API-Specification.md
```

---

## 8. R-05 â€” Products Repository

### 8.1 Purpose

Holds all artefacts related to SCSIC's output products â€” primarily BNIPIP and future intelligence products. This is where institutional intelligence becomes deliverable value.

### 8.2 Owner

**Role:** Chief Enterprise Architect (ChatGPT) for product architecture; Founder for product direction
**Approval Authority:** Founder

### 8.3 Content Types

| Content Type | COID Pattern | Examples |
|---|---|---|
| Product Specification | `PRD-SPC-XXX` | BNIPIP product specification, feature specifications |
| Product Roadmap | `PRD-RDM-XXX` | Release plans, feature prioritisation, milestone definitions |
| User Story | `PRD-US-XXX` | Feature requirements, acceptance criteria |
| Demo / Showcase | `PRD-DMO-XXX` | Demonstrable capabilities, stakeholder presentations |
| Release Notes | `PRD-REL-XXX` | Release documentation, change logs |

### 8.4 AI Permissions

| Role | Read | Create (Draft) | Review | Approve |
|---|---|---|---|---|
| Chief Enterprise Architect | Full | Full | N/A | Product architecture |
| Chief Governance Officer | Full | No | Constitutional compliance | N/A |
| Chief Engineering Officer | Full | Technical specifications | Feasibility | Engineering specs |
| Founder | Full | Full | Full | **Final authority** |

### 8.5 Lifecycle

- **Product-lifecycle managed.** Products evolve through discovery, development, release, and maintenance phases.
- Versioned by release.
- Deprecated product specifications are archived with deprecation rationale.

### 8.6 Quality Rules

- Product specifications must trace to constitutional capabilities and architectural decisions.
- Every feature must have defined acceptance criteria.
- Demo artefacts must use real data (not synthetic) wherever possible.

### 8.7 Founder Phase Physical Mapping

```
Obsidian Vault Root/
â””â”€â”€ R-05-Products/
    â”œâ”€â”€ BNIPIP/
    â”‚   â”œâ”€â”€ Specifications/
    â”‚   â”‚   â””â”€â”€ PRD-SPC-001-v0.1-BNIPIP-MVP-Specification.md
    â”‚   â”œâ”€â”€ Roadmap/
    â”‚   â”‚   â””â”€â”€ PRD-RDM-001-v0.1-BNIPIP-Roadmap.md
    â”‚   â””â”€â”€ Demos/
    â”‚       â””â”€â”€ PRD-DMO-001-v0.1-BNIPIP-MVP-Demo.md
    â””â”€â”€ Future-Products/
        â””â”€â”€ (reserved)
```

---

## 9. Cross-Repository Rules

### 9.1 Inter-Repository References

Artefacts in one repository may reference artefacts in another repository. References must use the COID_BASE (not COID_VERSIONED) to remain stable across version updates. Example:

```yaml
references:
  constitutional: CAN-001  # Not CAN-001-v2.0
  architecture: EA-MM-001
  knowledge: KNW-DAT-001
```

The current version of any referenced artefact is resolved at read time by checking the `status: current` metadata.

### 9.2 Artefact Promotion

Artefacts are created in the `draft` state within their repository. The promotion path is:

```
draft â†’ review â†’ approved â†’ current
```

- **draft:** Work in progress. May be edited freely by the creating role.
- **review:** Under independent review. Edits require reviewer approval.
- **approved:** Passed review. Awaiting Founder ratification.
- **current:** Founder-approved. This is the authoritative version.
- **deprecated:** Superseded but retained.

### 9.3 AI Cross-Repository Access Matrix

| Repository | CEA (ChatGPT) | CGO (z.ai) | CEngO (DeepSeek) | Founder |
|---|---|---|---|---|
| R-00 Constitution | Read/Write | Read/Write (gov) | Read | Full |
| R-01 Enterprise Architecture | Read/Write | Read | Read | Full |
| R-02 Knowledge | Read/Write | Read/Write (structure) | Read/Write (data) | Full |
| R-03 Operations | Read | Read/Write | Read/Write (runbooks) | Full |
| R-04 AI | Read/Write | Read/Write (gov) | Read/Write (integration) | Full |
| R-05 Products | Read/Write | Read | Read/Write (technical) | Full |

### 9.4 Retention Policy

| Repository | Retention | Rationale |
|---|---|---|
| R-00 Constitution | Permanent, immutable versions | Constitutional audit trail |
| R-01 Enterprise Architecture | Permanent, versioned | Architecture evolution record |
| R-02 Knowledge | Permanent, versioned products; append-only evidence | Intelligence value accumulates |
| R-03 Operations | Permanent, versioned | Operational continuity |
| R-04 AI | Permanent, versioned | AI governance audit trail |
| R-05 Products | Permanent, versioned | Product history |

All repositories follow the principle: **nothing is deleted, only deprecated or superseded.**

---

## 10. Programme Backlog Specification

### 10.1 Purpose

The Programme Backlog is the single source of truth for all work across the three streams (Architecture, Governance, Engineering). It replaces chat-based task management with a structured, queryable, and auditable backlog.

### 10.2 Backlog Artefact

The backlog is itself a governance artefact:

- **COID_BASE:** `OPS-BKL-001`
- **COID_VERSIONED:** `OPS-BKL-001-v0.1`
- **Location:** R-03 Operations Repository, root level
- **Owner:** Chief Governance Officer (z.ai)
- **Format:** Markdown with YAML front matter, supported by Dataview queries for dashboard views

### 10.3 Backlog Item Schema

Each backlog item is a Markdown note with the following YAML front matter:

```yaml
---
task_id: TASK-XXXX
title: [Short task title]
description: [What needs to be done]
owner_role: [Chief Enterprise Architect | Chief Governance Officer | Chief Engineering Officer | Founder]
owner_entity: [ChatGPT | z.ai | DeepSeek | Founder]
stream: [Architecture | Governance | Engineering]
status: [backlog | ready | in-progress | review | done | blocked]
priority: [critical | high | medium | low]
dependencies: [TASK-XXXX, ...]
blocks: [TASK-XXXX, ...]
deliverable: [Output artefact COID or description]
acceptance_criteria:
  - [Criterion 1]
  - [Criterion 2]
evidence_required: [yes | no]
constitutional_reference: [COID_BASE if applicable]
created_date: YYYY-MM-DD
due_date: YYYY-MM-DD
completed_date: YYYY-MM-DD
---

# [Task Title]

## Context
[Why this task exists, what it enables]

## Approach
[How the task will be executed]

## Notes
[Additional information, blockers, decisions made during execution]
```

### 10.4 Task ID Convention

Task IDs are sequential within each stream prefix:

| Stream | ID Range | Example |
|---|---|---|
| Architecture | TASK-A001 â€” TASK-A999 | TASK-A001 |
| Governance | TASK-G001 â€” TASK-G999 | TASK-G001 |
| Engineering | TASK-E001 â€” TASK-E999 | TASK-E001 |
| Founder | TASK-F001 â€” TASK-F999 | TASK-F001 |
| Cross-stream | TASK-X001 â€” TASK-X999 | TASK-X001 |

### 10.5 Dataview Dashboard Queries

The following Dataview queries provide real-time programme visibility from the backlog:

**Programme Status Board:**
```dataview
TABLE task_id, owner_entity, status, priority, due_date
FROM "R-03-Operations/Backlog"
WHERE status != "done"
SORT priority ASC, due_date ASC
```

**Stream Workload:**
```dataview
TABLE length(rows) AS "Open Tasks"
FROM "R-03-Operations/Backlog"
WHERE status != "done"
GROUP BY stream
```

**Blocked Items:**
```dataview
TABLE task_id, title, dependencies, owner_entity
FROM "R-03-Operations/Backlog"
WHERE status = "blocked"
```

**Due This Week:**
```dataview
TABLE task_id, title, owner_entity, stream
FROM "R-03-Operations/Backlog"
WHERE due_date <= date(today) + dur(7 days) AND status != "done"
SORT due_date ASC
```

### 10.6 Backlog Governance

- The Chief Governance Officer maintains the backlog structure and schema.
- Each stream owner creates and updates their own tasks.
- Dependencies and blocking relationships must be kept current.
- The backlog is reviewed at each governance gate synchronisation.
- Completed tasks remain in the backlog (status: done) for programme history.

---

## 11. Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial specification. Six repositories defined with governance rules, AI permissions, Founder Phase physical mapping, and programme backlog specification. |

---

## 12. Open Items for Future Versions

- **v0.2:** Add repository dependency map (which repositories depend on which).
- **v0.2:** Add automated compliance checking rules per repository.
- **v0.2:** Define repository-level quality metrics and dashboards.
- **v1.0:** Refine based on operational experience with the Founder Phase implementation.
- **v1.0:** Add multi-implementation repository mapping (e.g., Neo4j graph store, API-backed repository).
