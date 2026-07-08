---
coid_base: GOV-ARB
coid_versioned: GOV-ARB-v0.1
title: SCSIC Architecture Review Board Charter
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (pending)
repository: R-03 Operations
artefact_type: Governance Charter
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - CD-08 (ARB Structure)
  - CD-14 (Institutional Hierarchy)
  - GOV-REP-SPEC-v0.1 (Repository Specifications)
  - GOV-GOV-v0.1 (Governance Framework, pending)
dependencies: null
supersedes: null
superseded_by: null
---

# SCSIC Architecture Review Board Charter v0.1

## 1. Purpose

The Architecture Review Board (ARB) is the constitutional mechanism by which significant architectural proposals from any AI entity or the Founder are reviewed, challenged, and refined before becoming constitutional or implementation standards.

The ARB exists to prevent architectural drift, ensure consistency across the three programme streams, and provide a structured escalation path for disputes that cannot be resolved at the stream level.

---

## 2. ARB Composition

### 2.1 Voting Members

| Role | Title | Entity | Responsibility |
|---|---|---|---|
| Chair (non-voting) | Chief Governance Officer | z.ai | Convenes the ARB, presents proposals, records decisions, manages the ARB docket |
| Member | Chief Enterprise Architect | ChatGPT | Evaluates architectural soundness, enterprise alignment, and constitutional consistency |
| Member | Chief Engineering Officer | DeepSeek | Evaluates implementation feasibility, cost, and technical risk |

### 2.2 Constitutional Authority

| Role | Authority |
|---|---|
| Founder | **Sole constitutional authority.** The ARB recommends; the Founder decides. The Founder is not a voting member of the ARB and does not participate in ARB deliberations. |

This separation ensures the ARB operates as a technical governance body, not a political one. The Founder receives ARB recommendations and exercises independent judgement.

### 2.3 Advisors (Non-Voting)

Any entity may be invited to provide expert input to a specific ARB item without becoming a voting member. Advisors contribute information but do not participate in the recommendation vote.

---

## 3. ARB Jurisdiction

### 3.1 What the ARB Reviews

The ARB reviews proposals that meet **any** of the following criteria:

1. **Constitutional scope change:** Any proposal that would modify, add, or remove a constitutional artefact (Volume, CANON, ADR, Principle, Directive).
2. **Cross-stream impact:** Any proposal that affects more than one programme stream (Architecture, Governance, Engineering).
3. **Architectural dispute:** Any disagreement between stream owners that cannot be resolved through direct negotiation within 48 hours.
4. **Governance process change:** Any proposal to modify how the programme is governed (stream operating model, review process, ARB charter itself).
5. **Technology constitutionalisation risk:** Any proposal that risks making a specific tool, vendor, or technology product a constitutional dependency.
6. **Quality gate failure:** Any artefact that fails independent review with a FAIL verdict and whose remediation path is disputed.

### 3.2 What the ARB Does NOT Review

- Routine operational tasks (template updates, data ingestion, script modifications).
- Minor artefact version increments (e.g., v1.0 â†’ v1.1 corrections).
- Stream-internal decisions that do not affect other streams.
- Engineering implementation details that do not affect architecture or governance.

### 3.3 Referral Authority

Any of the following entities may refer an item to the ARB:

- Founder (direct referral)
- Chief Enterprise Architect
- Chief Governance Officer
- Chief Engineering Officer

Referrals are submitted as a structured ARB Item (see Section 6).

---

## 4. ARB Process

### 4.1 Process Flow

```
Referral Submitted (any member)
    â†“
Chief Governance Officer logs item on ARB Docket
    â†“
Chief Governance Officer circulates to all members
    â†“
Members submit written positions (within agreed timeframe)
    â†“
ARB convenes (synchronous or asynchronous)
    â†“
Deliberation and challenge
    â†“
Recommendation vote (majority of voting members)
    â†“
Recommendation transmitted to Founder
    â†“
Founder Decision
    â†“
Decision recorded in ARB Decision Register
    â†“
Implementing entity executes
    â†“
Chief Governance Officer verifies implementation
```

### 4.2 Timeframes

| Phase | Timeframe | Notes |
|---|---|---|
| Docket logging | Immediate upon receipt | CGO responsibility |
| Member position submission | 24 hours (standard) / 4 hours (urgent) | Written, structured |
| ARB convening | 48 hours (standard) / 8 hours (urgent) | After all positions received |
| Recommendation to Founder | Within 24 hours of convening | Single recommendation |
| Founder Decision | At Founder discretion | Standard: 48 hours. Urgent: immediate. |

### 4.3 Urgency Classification

| Level | Trigger | Timeframe |
|---|---|---|
| **Standard** | Normal architectural proposal | Full timeframes above |
| **Urgent** | Blocks implementation; time-sensitive opportunity | Compressed timeframes above |
| **Emergency** | Active constitutional violation or data risk | ARB may convene immediately; Founder notified |

---

## 5. Voting and Recommendations

### 5.1 Voting Rules

- Two voting members: Chief Enterprise Architect and Chief Engineering Officer.
- The Chief Governance Officer (Chair) does not vote.
- Recommendation requires **simple majority** (1 of 2 members in favour).
- In case of a tie (1-1), the ARB records the split and presents **both positions** to the Founder with the CGO's analysis.

### 5.2 Recommendation Types

| Recommendation | Meaning |
|---|---|
| **APPROVE** | The proposal is architecturally sound and should proceed to Founder for ratification. |
| **APPROVE WITH CONDITIONS** | The proposal is sound subject to specified modifications. The modifying entity must address conditions before Founder ratification. |
| **REJECT** | The proposal has architectural deficiencies that cannot be resolved through conditions. The proposer may revise and resubmit. |
| **DEFER** | The proposal requires additional information or analysis before a recommendation can be made. The ARB specifies what is needed. |
| **ESCALATE** | The proposal raises issues beyond the ARB's architectural jurisdiction (e.g., strategic direction, investment decisions). Referred directly to the Founder. |

### 5.3 Minority Position

Any voting member may record a minority position alongside the majority recommendation. The minority position is included in the ARB recommendation to the Founder. This ensures the Founder has full visibility of architectural disagreement.

---

## 6. ARB Item Format

### 6.1 Referral Document

```yaml
---
arb_item_id: ARB-XXXX
title: [Short title describing the proposal/dispute]
referral_date: YYYY-MM-DD
referred_by: [Constitutional role that submitted the referral]
urgency: [standard | urgent | emergency]
arb_status: [docketed | in-review | recommended | decided | implemented | closed]
---

# [Title]

## Proposal / Dispute
[Clear statement of what is being proposed or what the disagreement is]

## Background
[Context: why this matters, what led to this referral]

## Position of Referring Entity
[The referring entity's recommendation and rationale]

## Impact Assessment
- **Streams affected:** [Architecture / Governance / Engineering]
- **Artefacts affected:** [COID_BASE list]
- **Constitutional implications:** [Yes / No â€” if yes, explain]
- **Implementation implications:** [What changes if this is approved]

## Requested Decision
[What the referring entity wants the ARB to recommend to the Founder]

## Attachments
- [COID_VERSIONED of supporting artefacts]
```

### 6.2 Member Position Format

Each voting member submits a position containing:

1. **Assessment:** Analysis of the proposal against constitutional, architectural, and implementation criteria.
2. **Position:** APPROVE / APPROVE WITH CONDITIONS / REJECT / DEFER / ESCALATE.
3. **Conditions:** (If applicable) Specific modifications required.
4. **Rationale:** Why this position is taken.
5. **Minority Position:** (Optional) If the member disagrees with the majority, their full alternative recommendation.

### 6.3 ARB Decision Record

After the Founder decides, the CGO records:

```yaml
---
arb_item_id: ARB-XXXX
decision_date: YYYY-MM-DD
arb_recommendation: [APPROVE | APPROVE WITH CONDITIONS | REJECT | DEFER | ESCALATE]
founder_decision: [Approved | Rejected | Modified â€” with specifics]
implementing_entity: [Constitutional role responsible for execution]
implementation_deadline: YYYY-MM-DD
verification_due: YYYY-MM-DD
---
```

---

## 7. ARB Docket

### 7.1 Docket Artefact

- **COID_BASE:** `OPS-ARB-DKT`
- **COID_VERSIONED:** `OPS-ARB-DKT-v0.1` (updated incrementally)
- **Location:** R-03 Operations Repository
- **Owner:** Chief Governance Officer

### 7.2 Docket Content

The docket is a single Markdown document listing all ARB items with their current status. It serves as the programme's architectural decision audit trail alongside the ADR register.

```markdown
# ARB Docket

## Open Items
| ARB ID | Title | Referred By | Urgency | Status | Date |
|---|---|---|---|---|---|
| ARB-0001 | [Title] | [Role] | [Level] | [Status] | YYYY-MM-DD |

## Closed Items
| ARB ID | Title | ARB Recommendation | Founder Decision | Closed Date |
|---|---|---|---|---|
| ARB-0001 | [Title] | [Recommendation] | [Decision] | YYYY-MM-DD |
```

---

## 8. ARB Self-Amendment

Changes to this Charter follow the constitutional change process (GOV-CCP). Specifically:

- Minor procedural clarifications: CGO produces, CEA reviews, ARB recommends, Founder ratifies.
- Structural changes (composition, voting rules, jurisdiction): Full ARB review with Founder decision.

---

## 9. Relationship to Other Governance Mechanisms

| Mechanism | Relationship to ARB |
|---|---|
| **Independent Review (z.ai)** | Operates continuously. ARB is invoked only when review produces a FAIL or when a cross-stream dispute arises. |
| **Founder Directives (FD)** | FDs bypass the ARB. The Founder's executive authority is not subject to ARB review. However, the ARB may advise the Founder on the architectural implications of a proposed directive if requested. |
| **Constitutional Change Process** | The ARB reviews constitutional change proposals as part of the approval path. It does not replace the change process. |
| **Stream-Level Review** | Normal peer review (e.g., CEA produces, CGO reviews) operates independently of the ARB. The ARB is escalation, not first instance. |

---

## 10. Open Items for Future Versions

- **v0.2:** Define asynchronous ARB deliberation protocol (for when synchronous convening is not possible).
- **v0.2:** Define ARB meeting cadence (standing vs. ad-hoc).
- **v1.0:** Define how external experts (non-AI, human consultants) participate in ARB.
- **v1.0:** Define automated ARB docket management (Dataview queries, status dashboards).

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial charter. Defines composition, jurisdiction, process, voting, item format, and docket. |
