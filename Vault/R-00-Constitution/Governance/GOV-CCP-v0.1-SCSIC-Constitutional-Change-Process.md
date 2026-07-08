---
coid_base: GOV-CCP
coid_versioned: GOV-CCP-v0.1
title: SCSIC Constitutional Change Process
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (pending)
repository: R-00 Constitution
artefact_type: Governance Procedure
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - CD-02 (Living ADRs)
  - CD-14 (Institutional Hierarchy)
  - CD-15 (Progressive Elaboration)
  - GOV-REP-SPEC-v0.1 (Repository Specifications)
  - GOV-ARB-v0.1 (ARB Charter)
dependencies:
  - GOV-ARB-v0.1
supersedes: null
superseded_by: null
---

# SCSIC Constitutional Change Process v0.1

## 1. Purpose

This process defines how every constitutional artefact in SCSIC is created, modified, deprecated, and superseded. It applies to all artefacts in R-00 (Constitution) and, where specified, to specification-level artefacts in R-01 (Enterprise Architecture).

The process implements the principle that *the Constitution is a living governance system* while ensuring that every change is traceable, reviewed, and approved through the correct authority tier.

---

## 2. Decision Tiers

Changes are classified into four tiers based on their scope and constitutional impact. Each tier has a different approval path.

### Tier 1: Constitutional

**Scope:** Changes to the Enterprise Constitution, Volume 0, and new CANONs.

| Step | Action | Responsible |
|---|---|---|
| 1 | Propose change (structured change request) | Any member may propose |
| 2 | Produce or revise artefact | Chief Enterprise Architect |
| 3 | Independent Review | Chief Governance Officer |
| 4 | ARB Review (if cross-stream impact or dispute) | ARB |
| 5 | Founder Ratification | **Founder â€” sole authority** |
| 6 | Merge to constitutional repository | Chief Engineering Officer |
| 7 | Record in Change Log | Chief Governance Officer |

### Tier 2: Specification

**Scope:** ADR versions, CANON version increments, Enterprise Architecture specifications.

| Step | Action | Responsible |
|---|---|---|
| 1 | Propose change | Stream owner (CEA for architecture, CGO for governance) |
| 2 | Produce or revise artefact | Producing entity |
| 3 | Peer Review | Counterpart stream owner (CEA reviews CGO outputs; CGO reviews CEA outputs) |
| 4 | ARB Review (if cross-stream impact) | ARB (optional) |
| 5 | Founder Approval | Founder |
| 6 | Merge | Chief Engineering Officer |
| 7 | Record in Change Log | Chief Governance Officer |

### Tier 3: Governance

**Scope:** ARB decisions, policies, standards, procedures, templates.

| Step | Action | Responsible |
|---|---|---|
| 1 | Propose or produce artefact | Chief Governance Officer |
| 2 | Architectural Consistency Review | Chief Enterprise Architect |
| 3 | ARB Recommendation | ARB |
| 4 | Founder Ratification | Founder |
| 5 | Merge | Chief Engineering Officer |
| 6 | Record in Change Log | Chief Governance Officer |

### Tier 4: Operational

**Scope:** Templates, SOPs, scripts, data, dashboards, backlog items.

| Step | Action | Responsible |
|---|---|---|
| 1 | Produce artefact | Stream owner or delegate |
| 2 | Peer Review | Any other stream member |
| 3 | Stream Owner Approval | Producing stream owner |
| 4 | Merge | Chief Engineering Officer |
| 5 | Record | Automated or manual |

**Note:** Tier 4 changes do not require Founder approval. Stream owners have authority to approve operational artefacts within their stream's domain.

---

## 3. Change Request Format

### 3.1 When a Change Request Is Required

A formal Change Request is required for:

- Any new constitutional artefact (Tier 1â€“3).
- Any version increment of an existing artefact (Tier 1â€“3).
- Any deprecation or supersession of an existing artefact (Tier 1â€“3).

Tier 4 changes do not require a Change Request â€” they follow normal stream production workflow.

### 3.2 Change Request Document

```yaml
---
change_request_id: CR-XXXX
title: [Short description of the change]
request_date: YYYY-MM-DD
requested_by: [Constitutional role]
tier: [1-Constitutional | 2-Specification | 3-Governance | 4-Operational]
change_type: [create | amend | deprecate | supersede]
target_artefact: [COID_VERSIONED being changed, or "new" for creation]
repository: [R-00 | R-01 | R-03]
urgency: [standard | urgent]
cr_status: [submitted | in-review | approved | implemented | closed]
---

# [Change Title]

## Rationale
[Why this change is needed. What problem does it solve? What opportunity does it enable?]

## Proposed Change
[Clear description of what will change. For amendments: what specifically changes. For creation: what the new artefact contains.]

## Impact Assessment
- **Artefacts affected:** [COID_BASE list of artefacts impacted by this change]
- **Streams affected:** [Architecture / Governance / Engineering]
- **Constitutional consistency:** [Does this change conflict with any existing constitutional artefact? If so, how is the conflict resolved?]
- **Implementation effort:** [Low / Medium / High]

## Proposed Approver
[Tier-appropriate approval path per Section 2]

## Dependencies
[What must exist or be completed before this change can proceed]

## Evidence
[Evidence supporting the rationale. References to intelligence, architectural analysis, or operational experience.]
```

### 3.3 Change Request ID Convention

Change Requests are sequential: `CR-0001`, `CR-0002`, etc. The Chief Governance Officer maintains the CR register.

---

## 4. Version Increment Rules

### 4.1 When to Increment MAJOR Version (x.0 â†’ y.0)

- Material scope change (adding or removing entire sections, chapters, or capabilities).
- Constitutional effect (the artefact now governs something it did not govern before, or no longer governs something it did).
- Structural reorganisation that changes how the artefact is referenced by other artefacts.

### 4.2 When to Increment MINOR Version (x.0 â†’ x.1)

- Corrections of errors or ambiguities.
- Addition of clarifying content that does not change scope.
- Updates to reflect decisions made in other artefacts (e.g., an ADR reference update).
- Formatting and metadata corrections.

### 4.3 Version Increment Process

1. The producing entity determines the appropriate version increment.
2. The reviewer validates the version increment is correct.
3. A new COID_VERSIONED is created (e.g., `CAN-001-v1.0` â†’ `CAN-001-v2.0`).
4. The new version's YAML front matter includes:
   - `coid_versioned`: the new version identifier.
   - `supersedes`: the previous COID_VERSIONED.
   - `status`: `draft` (initially).
5. The previous version's YAML front matter is updated:
   - `superseded_by`: the new COID_VERSIONED.
   - `status`: changed to `superseded` (after the new version reaches `current`).
6. Both versions remain in the repository. Neither is deleted.

### 4.4 ADR Versioning (CD-11)

ADRs follow the same COID_VERSIONED pattern but with specific semantics:

- `ADR-XXXX-v1.0`: Original decision.
- `ADR-XXXX-v2.0`: Material amendment to the decision (changed context, changed consequence, or revised decision).
- `ADR-XXXX-v1.1`: Clarification or correction that does not change the substance of the decision.

Each ADR version must include a section explaining what changed from the previous version and why.

---

## 5. Deprecation and Supersession

### 5.1 Deprecation

An artefact is **deprecated** when it is no longer current but is retained for historical reference.

Process:
1. Change Request submitted (Tier 2 or above).
2. Rationale recorded (why is this artefact being deprecated?).
3. Founder approves.
4. Artefact status changed to `deprecated`.
5. Artefact remains in the repository. YAML front matter updated with `deprecated_date` and `deprecation_rationale`.

### 5.2 Supersession

An artefact is **superseded** when a new artefact replaces it.

Process:
1. The new artefact is produced through the normal change process.
2. The new artefact's YAML front matter includes `supersedes: [old COID_VERSIONED]`.
3. Upon Founder approval of the new artefact, the old artefact's status changes to `superseded`.
4. The old artefact's YAML front matter is updated with `superseded_by: [new COID_VERSIONED]`.
5. Both artefacts remain in the repository.

### 5.3 No Deletion

No constitutional artefact is ever deleted. This is a non-negotiable rule. The constitutional audit trail must be complete and unbroken.

---

## 6. Emergency Changes

### 6.1 Definition

An emergency change is one required to address an active constitutional violation, a data integrity risk, or a security vulnerability.

### 6.2 Emergency Process

1. Any member may declare an emergency and notify all other members and the Founder immediately.
2. The producing entity implements the minimum necessary fix.
3. The artefact proceeds through the normal change process in parallel with implementation.
4. If the Founder has not ratified the change within the standard timeframe, the emergency fix remains in place but cannot be referenced as constitutional authority until ratified.

### 6.3 Emergency Limitation

Emergency changes are limited to the minimum scope necessary to address the emergency. Broader changes triggered by the emergency follow the normal process.

---

## 7. Change Log

### 7.1 Change Log Artefact

- **COID_BASE:** `OPS-CHG-LOG`
- **COID_VERSIONED:** `OPS-CHG-LOG-v0.1` (updated incrementally)
- **Location:** R-03 Operations Repository
- **Owner:** Chief Governance Officer

### 7.2 Change Log Format

The Change Log is a chronological record of all Tier 1â€“3 changes:

```markdown
# Constitutional Change Log

| Date | CR ID | Artefact | Change Type | Version | Tier | Requested By | Approved By | Status |
|---|---|---|---|---|---|---|---|---|
| 2026-07-07 | CR-0001 | CAN-001 | Amend | v1.0 â†’ v2.0 | 1 | CEA | Founder | In Review |
```

---

## 8. Founder Directives

### 8.1 Relationship to This Process

Founder Directives (FD) are executive instructions that express the Founder's strategic intent. They are not subject to the constitutional change process â€” the Founder's authority to issue directives is inherent in the institutional hierarchy (CD-14).

However:

- FDs are recorded as constitutional artefacts (in R-00, with COID_BASE `FD-XXXX`).
- FDs that require architectural or constitutional changes trigger Change Requests for those changes through the normal process.
- The FD itself is the triggering authority; the Change Request implements the FD's intent.

### 8.2 FD Lifecycle

```
Founder issues directive (verbal or written)
    â†“
Recorded as FD-XXXX-v1.0 by CGO
    â†“
If directive requires artefact changes â†’ Change Requests created
    â†“
Change Requests proceed through normal tiers
    â†“
FD status: current
    â†“
FD may be superseded by subsequent FD or by constitutional evolution
```

---

## 9. Open Items for Future Versions

- **v0.2:** Define automated change impact analysis (which artefacts are affected by a proposed change).
- **v0.2:** Define change notification protocol (how stream owners are informed of changes that affect their work).
- **v1.0:** Define automated compliance checking against the Change Log.
- **v1.0:** Define change rollback process (how to revert a change that causes unintended consequences).

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial process. Defines four decision tiers, change request format, version increment rules, deprecation/supersession, emergency changes, change log, and Founder Directive relationship. |
