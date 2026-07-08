---
coid_base: GOV-GOV
coid_versioned: GOV-GOV-v0.1
title: SCSIC Governance Framework
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (pending)
repository: R-03 Operations
artefact_type: Governance Framework
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - CD-09 (Three Streams)
  - CD-13 (Governance Stream Authority)
  - CD-14 (Institutional Hierarchy)
  - FD-0001 (Accelerated Delivery Programme)
  - GOV-REP-SPEC-v0.1 (Repository Specifications)
  - GOV-DOC-STD-v0.1 (Document Standards)
  - GOV-ARB-v0.1 (ARB Charter)
  - GOV-CCP-v0.1 (Constitutional Change Process)
  - GOV-REV-STD-v0.1 (Review Standards)
dependencies:
  - GOV-ARB-v0.1
  - GOV-CCP-v0.1
  - GOV-REV-STD-v0.1
supersedes: null
superseded_by: null
---

# SCSIC Governance Framework v0.1

## 1. Purpose

This framework defines how the three programme streams (Architecture, Governance, Engineering) operate, coordinate, and deliver value. It is the operating model for the SCSIC programme itself â€” distinct from the institutional governance defined in Volume 0 and the Enterprise Constitution.

Volume 0 governs the Institution. This framework governs the programme that builds the Institution.

---

## 2. Programme Structure

### 2.1 Executive Team

| Constitutional Role | Title | Entity | Accountability |
|---|---|---|---|
| Founder | Founder & CEO | The user | Strategic direction, constitutional authority, final approval, investment decisions |
| Chief Enterprise Architect | Chief Enterprise Architect | ChatGPT | Architectural decisions, CANON production, enterprise specifications, architectural quality |
| Chief Governance Officer | Chief Governance Officer | z.ai | Governance design, constitutional consistency, compliance, review pipeline, ARB secretariat, standards |
| Chief Engineering Officer | Chief Engineering Officer | DeepSeek | Platform implementation, tooling, automation, APIs, scripts, infrastructure, deployment |

### 2.2 Three Streams

```
                    Founder & CEO
                        â”‚
         â”Œâ”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”¼â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”
         â”‚              â”‚              â”‚
         â–¼              â–¼              â–¼
   Architecture    Governance     Engineering
      Stream         Stream         Stream
         â”‚              â”‚              â”‚
    ChatGPT          z.ai          DeepSeek
```

Each stream has:
- A **stream owner** (the entity listed above).
- A **backlog** of deliverables and tasks.
- **Milestones** and **deliverables**.
- **Authority boundaries** (what it can decide without escalation).

No stream owns the programme. No stream waits for another. Synchronisation happens at governance gates.

---

## 3. Stream Definitions

### 3.1 Architecture Stream

**Owner:** Chief Enterprise Architect (ChatGPT)

**Mandate:** Define what SCSIC should become. Produce all architectural specifications, meta-models, ontologies, and the constitutional documents that define the enterprise's target state.

**Deliverables (current sprint):**
- Enterprise Constitution v0.1
- CANON-001 v2.0
- Enterprise Meta-Model v0.1
- Enterprise Object Catalogue v0.1

**Authority Boundaries:**
- May decide: architectural patterns, specification structures, design approaches.
- May not decide: governance processes, engineering implementations, constitutional change process (without ARB).
- Escalates to ARB: cross-stream architectural disputes, constitutional scope changes.

**Review Relationship:**
- Produces artefacts â†’ CGO reviews for constitutional compliance.
- Reviews CGO outputs for architectural consistency.

### 3.2 Governance Stream

**Owner:** Chief Governance Officer (z.ai)

**Mandate:** Define how SCSIC governs itself. Produce all governance frameworks, standards, procedures, and operate the review pipeline and ARB. Ensure constitutional consistency across all streams.

**Deliverables (current sprint):**
- Repository Specifications v0.1 âœ“
- Document Standards v0.1 âœ“
- ARB Charter v0.1 âœ“
- Constitutional Change Process v0.1 âœ“
- Review Standards v0.1 âœ“
- Governance Framework v0.1 âœ“ (this document)
- QA Framework v0.1 (stub)
- Compliance Framework v0.1 (stub)

**Authority Boundaries:**
- May decide: governance procedures, document standards, review processes, compliance rules, template structures.
- May not decide: architectural specifications, engineering implementations, constitutional content (without CEA review).
- Escalates to ARB: governance process disputes, constitutional compliance failures.

**Review Relationship:**
- Produces artefacts â†’ CEA reviews for architectural consistency.
- Reviews CEA outputs for constitutional compliance.
- Reviews CEO outputs for governance compliance (if requested).

### 3.3 Engineering Stream

**Owner:** Chief Engineering Officer (DeepSeek)

**Mandate:** Build and operate the SCSIC platform. Implement the architecture and governance specifications in running software, automation, and infrastructure.

**Deliverables (current sprint):**
- Obsidian vault configured and populated
- Git repository configured with branching strategy
- VS Code workspace configured
- Python environment configured
- Local REST API operational
- n8n workflows operational
- Automation scripts operational
- Initial dashboards operational

**Authority Boundaries:**
- May decide: implementation approaches, tool configurations, script designs, deployment procedures.
- May not decide: architectural patterns (follows CEA specifications), governance processes (follows CGO specifications).
- Escalates to ARB: implementation feasibility issues, architectural specifications that are not implementable.

**Review Relationship:**
- Produces artefacts â†’ CEA reviews for architectural compliance.
- CGO reviews for governance compliance (if Tier 3+).

### 3.4 Founder Role

The Founder does not operate a stream. The Founder:

- Issues Founder Directives (FD) that set programme direction.
- Approves Tier 1â€“3 artefacts.
- Receives ARB recommendations and decides.
- Validates outputs against strategic intent.
- Loads source datasets and conducts business analysis.
- Resolves disputes that the ARB cannot resolve.

---

## 4. Synchronisation Protocol

### 4.1 Governance Gates

The three streams synchronise at governance gates. A governance gate is a checkpoint where all streams confirm their current status, identify dependencies, and resolve cross-stream issues.

### 4.2 Gate Schedule

| Gate | Frequency | Purpose |
|---|---|---|
| **Daily Sync** | Daily | Status check. Each stream reports: what was completed, what is in progress, what is blocked. Dependencies identified. |
| **Weekly Gate** | Weekly | Formal milestone review. Deliverables assessed. Backlog reprioritised. ARB items addressed. |
| **Phase Gate** | Per phase completion | Formal assessment against phase exit criteria. Founder decision to proceed. |

### 4.3 Daily Sync Format

Each stream owner provides a brief status update:

```
Stream: [Architecture / Governance / Engineering]
Completed: [What was delivered since last sync]
In Progress: [What is being worked on]
Blocked: [What is blocked and why, what is needed to unblock]
Requires: [What is needed from other streams]
```

### 4.4 Weekly Gate Format

Each stream owner provides:

1. **Deliverables completed this week** (COID_VERSIONED list).
2. **Deliverables planned next week** (backlog task IDs).
3. **Open issues and blockers**.
4. **ARB items requiring attention**.

The CGO consolidates and presents to the Founder.

### 4.5 Dependency Management

When Stream A depends on a deliverable from Stream B:

1. The dependency is recorded in the backlog task (both the dependent task and the blocking task).
2. Stream A notifies Stream B of the dependency.
3. If the dependency is at risk (Stream B's deliverable is delayed), Stream A escalates to the CGO.
4. The CGO coordinates a resolution or escalates to the ARB if the delay impacts constitutional or programme milestones.

### 4.6 Conflict Resolution Hierarchy

```
Level 1: Direct negotiation between stream owners
    â†“ (unresolved after 48 hours)
Level 2: ARB review and recommendation
    â†“ (if disputed)
Level 3: Founder decision
```

---

## 5. Communication Protocol

### 5.1 Current Phase (Pre-Platform)

Until the platform is operational, communication flows through the Founder:

| From | To | Via |
|---|---|---|
| CEA (ChatGPT) | CGO (z.ai) | Founder relays |
| CGO (z.ai) | CEA (ChatGPT) | Founder relays |
| CEA (ChatGPT) | CEngO (DeepSeek) | Founder relays |
| CGO (z.ai) | CEngO (DeepSeek) | Founder relays |
| CEngO (DeepSeek) | CEA (ChatGPT) | Founder relays |
| CEngO (DeepSeek) | CGO (z.ai) | Founder relays |

### 5.2 Future Phase (Post-Platform)

When the platform is operational with Git, APIs, and automation:

| From | To | Via |
|---|---|---|
| Any | Any | Git repository (artefact exchange) |
| Any | Any | Local REST API (programmatic) |
| Streams | Streams | n8n workflows (automated) |
| ARB | Founder | ARB docket (structured) |
| Daily Sync | All | Obsidian dashboard / Dataview |

### 5.3 File Sharing

All files produced in any session must:
- Follow Document Standards (GOV-DOC-STD).
- Include complete YAML front matter.
- Be placed in the correct Enterprise Repository directory.
- Be committed to Git with a descriptive commit message referencing the COID_VERSIONED.

---

## 6. Quality Assurance Model

### 6.1 Three-Layer Quality

| Layer | Owner | Mechanism |
|---|---|---|
| **Constitutional Quality** | CGO | Independent review against constitutional baseline |
| **Architectural Quality** | CEA | Review for architectural consistency and enterprise alignment |
| **Implementation Quality** | CEngO | Testing, validation, operational verification |

### 6.2 Quality Gates Per Artefact Tier

| Artefact Tier | Constitutional Review | Architectural Review | Implementation Review | Founder Approval |
|---|---|---|---|---|
| Tier 1 (Constitutional) | CGO | CEA (built-in as producer) | N/A | Required |
| Tier 2 (Specification) | CGO | Peer (CEA reviews CGO; CGO reviews CEA) | If applicable | Required |
| Tier 3 (Governance) | CGO (built-in as producer) | CEA | N/A | Required |
| Tier 4 (Operational) | If applicable | If applicable | Peer | Stream owner |

---

## 7. Accelerated Delivery Mode

### 7.1 Current Status

Per Founder Directive FD-0001, the programme is in **Accelerated Delivery Mode**. This mode has the following governance implications:

### 7.2 Accelerated Mode Rules

1. **Parallel execution is mandatory.** Sequential work is prohibited unless dependencies require it.
2. **v0.1 scope only.** Every artefact is produced at minimum viable scope. Perfection is explicitly prohibited (CD-15).
3. **Operational capability over architectural completeness.** Every new constitutional decision is tested against: *Does this enable the platform to become operational within the next few weeks?*
4. **48-hour sprint cadence.** Each sprint produces at least one operational capability per stream.
5. **Backlog-driven.** All work is tracked in the programme backlog (OPS-BKL-001). No work exists outside the backlog.
6. **Governance overhead is minimised.** Tier 4 artefacts do not require Founder approval. Tier 3 artefacts follow a streamlined review.

### 7.3 Accelerated Mode Review

In Accelerated Delivery Mode, review timeframes are compressed:

| Tier | Standard Review | Accelerated Review |
|---|---|---|
| Tier 1 | 48 hours | 24 hours |
| Tier 2 | 24 hours | 12 hours |
| Tier 3 | 24 hours | 8 hours |
| Tier 4 | 8 hours | 4 hours |

---

## 8. Programme Metrics

### 8.1 Weekly Reporting

At each Weekly Gate, the CGO reports:

| Metric | Definition | Target |
|---|---|---|
| Constitutional artefacts produced | New artefacts reaching `current` status | â‰¥ 2 per week |
| Engineering capabilities operational | New platform capabilities working | â‰¥ 3 per week |
| Business value delivered | Intelligence or product capability usable by Founder | â‰¥ 1 per week |
| Review backlog | Artefacts awaiting review | 0 (same-day turnaround) |
| Blocked items | Tasks blocked by dependencies | â‰¤ 2 at any time |
| ARB items open | Unresolved ARB referrals | 0 (resolve within gate) |

### 8.2 Sprint Questions

Every week, the programme answers three questions (per the Lead Architect's recommendation):

1. **What constitutional capability did we complete?**
2. **What engineering capability is now operational?**
3. **What business capability can the Founder use immediately?**

If a week's work does not improve at least one, it was not the highest priority.

---

## 9. Relationship to Constitutional Governance

### 9.1 Distinction

This framework governs the **programme** (how we work together to build SCSIC). It is distinct from:

- **Volume 0 / Enterprise Constitution:** Governs the **institution** (what SCSIC is, its principles, its charter).
- **CANON-001:** Governs the **constitutional operating system** (how the institution's knowledge and governance are technically implemented).
- **CANON-002:** Will govern **enterprise assets** (what every artefact is, its metadata, lifecycle, relationships).

### 9.2 Hierarchy

```
Enterprise Constitution â†’ governs the institution
    â†“
CANON-001 â†’ governs the constitutional OS
    â†“
CANON-002 â†’ governs enterprise assets
    â†“
This Framework â†’ governs the programme that produces all of the above
    â†“
SOPs â†’ governs specific operational activities
```

This framework sits below the constitutional layer. It can be amended by the CGO (producing) and CEA (reviewing) without requiring Founder approval for Tier 4 operational changes. However, changes to the stream structure, authority boundaries, or synchronisation protocol are Tier 3 and require Founder ratification.

---

## 10. Open Items for Future Versions

- **v0.2:** Define onboarding protocol for new AI entities joining the programme.
- **v0.2:** Define knowledge transfer protocol between AI entities.
- **v1.0:** Define programme risk management framework.
- **v1.0:** Define programme budget and resource governance.
- **v1.0:** Define stakeholder engagement protocol (for non-AI stakeholders).

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial framework. Defines executive team, three streams, synchronisation protocol, communication protocol, quality model, accelerated delivery mode, programme metrics, and relationship to constitutional governance. |
