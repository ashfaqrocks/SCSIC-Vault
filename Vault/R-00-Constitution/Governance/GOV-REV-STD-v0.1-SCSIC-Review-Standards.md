---
coid_base: GOV-REV-STD
coid_versioned: GOV-REV-STD-v0.1
title: SCSIC Review Standards
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (pending)
repository: R-03 Operations
artefact_type: Governance Standard
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - GOV-REP-SPEC-v0.1 (Repository Specifications)
  - GOV-DOC-STD-v0.1 (Document Standards)
  - GOV-CCP-v0.1 (Constitutional Change Process)
  - GOV-ARB-v0.1 (ARB Charter)
dependencies:
  - GOV-DOC-STD-v0.1
supersedes: null
superseded_by: null
---

# SCSIC Review Standards v0.1

## 1. Purpose

This standard defines how artefacts are reviewed within SCSIC. It specifies the review pipeline, verdict criteria, evidence requirements, and the roles and responsibilities of reviewers and producers throughout the review cycle.

The review system is a core governance mechanism. It ensures that every artefact entering the constitutional or operational baseline meets SCSIC's quality, consistency, and evidence standards before it is approved for use.

---

## 2. Review Pipeline

### 2.1 Standard Review Flow

```
Producer creates artefact (status: draft)
    â†“
Producer submits for review (status: review)
    â†“
Reviewer assigned (per review authority matrix)
    â†“
Reviewer conducts review
    â†“
Review artefact produced (OPS-TPL-007 Review template)
    â†“
Verdict issued
    â†“
â”Œâ”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”
â”‚ PASS â†’ status: approved â†’ Founder/Authority approves â†’ status: current     â”‚
â”‚ CONDITIONAL PASS â†’ Producer remediates â†’ Re-review â†’ (cycle)              â”‚
â”‚ FAIL â†’ Producer revises fundamentally â†’ New review â†’ (cycle)               â”‚
â””â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”˜
```

### 2.2 Review Authority Matrix

| Producer | Reviewer | Review Type |
|---|---|---|
| Chief Enterprise Architect | Chief Governance Officer | Constitutional compliance, governance consistency, document quality |
| Chief Governance Officer | Chief Enterprise Architect | Architectural consistency, enterprise alignment |
| Chief Engineering Officer | Chief Enterprise Architect | Architectural compliance; CGO for governance compliance if Tier 3+ |
| Founder | ARB (if requested) or self | Founder may self-approve or request ARB advisory review |

### 2.3 Review Timeframes

| Artefact Tier | Review Completion Target | Notes |
|---|---|---|
| Tier 1 (Constitutional) | 48 hours | Full constitutional compliance review |
| Tier 2 (Specification) | 24 hours | Architectural and consistency review |
| Tier 3 (Governance) | 24 hours | Governance and architectural review |
| Tier 4 (Operational) | 8 hours | Peer review, quality check |

---

## 3. Verdict Criteria

### 3.1 PASS

The artefact is approved for progression to the next status (approved â†’ current).

**Requirements for PASS:**

1. **Document Standards Compliance:** The artefact passes all items in the Document Standards quality checklist (GOV-DOC-STD, Section 8).
2. **Constitutional Consistency:** The artefact does not contradict any current constitutional artefact (Enterprise Constitution, Volume 0, current CANONs, current ADR versions).
3. **Evidence Adequacy:** All factual assertions carry appropriate evidence classification tags. No EG (Evidence Gap) assertions are used as if they were verified facts.
4. **Structural Integrity:** The artefact is internally consistent â€” no contradictions between sections, no undefined references, no circular dependencies.
5. **Scope Alignment:** The artefact's stated scope matches its actual content. No scope creep beyond the declared purpose.
6. **Repository Correctness:** The artefact is located in the correct Enterprise Repository per Repository Specifications (GOV-REP-SPEC).

### 3.2 CONDITIONAL PASS

The artefact has merit but requires specific, identifiable remediation before it can be approved.

**When to issue CONDITIONAL PASS:**

- Minor factual errors that can be corrected without restructuring.
- Missing evidence classification tags on a small number of assertions.
- Formatting or structural issues that do not affect content substance.
- Minor inconsistencies with other artefacts that can be resolved by updating references or adding clarifying text.
- YAML front matter gaps or errors.

**Requirements for CONDITIONAL PASS:**

1. All conditions must be listed in the Gap Register (see Section 5).
2. Each condition must specify: what is wrong, what the correct state should be, and which section/artefact is affected.
3. Conditions must be **actionable** â€” the producer must be able to address each condition without ambiguity.
4. The review must include an assessment of whether the conditions, once addressed, would result in a PASS.

### 3.3 FAIL

The artefact has fundamental deficiencies that cannot be resolved through minor remediation.

**When to issue FAIL:**

- Constitutional contradiction that cannot be resolved without restructuring the artefact or amending the constitutional reference.
- The artefact violates an approved ADR or constitutional principle in a way that conditional remediation cannot fix.
- The artefact's scope fundamentally misaligns with its declared purpose.
- Evidence classification is absent or systematically misused (not just missing tags, but wrong tags applied).
- The artefact would introduce architectural drift if approved.
- The artefact lacks sufficient substance to serve its declared purpose (e.g., a CANON specification that is primarily placeholder text).

**Requirements for FAIL:**

1. The review must clearly state why a PASS or CONDITIONAL PASS is not achievable.
2. The review must recommend whether the artefact should be revised and resubmitted, or whether the approach should be fundamentally reconsidered.
3. If the FAIL verdict is disputed, the matter is referred to the ARB per the ARB Charter (GOV-ARB).

---

## 4. Review Artefact

### 4.1 Template

All reviews use the Review template (OPS-TPL-007-v1.0). The review is itself an artefact with its own COID.

### 4.2 Review Artefact Metadata

```yaml
---
coid_base: REV-XXX
coid_versioned: REV-XXX-v1.0
title: Review of [Target Artefact COID_VERSIONED]
status: current
owner_role: Chief Governance Officer
produced_by: [Reviewer entity]
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder (if Tier 1) or stream owner (if Tier 2-4)
repository: R-03 Operations
artefact_type: Review
version: 1.0
created_date: YYYY-MM-DD
modified_date: YYYY-MM-DD
evidence_classification: SR
constitutional_references:
  - GOV-REV-STD-v0.1
  - [COID_BASE of target artefact]
target_artefact: [COID_VERSIONED of the artefact being reviewed]
review_verdict: [PASS | CONDITIONAL PASS | FAIL]
---
```

### 4.3 Review Body Structure

```markdown
# Review of [Target Artefact]

## 1. Review Summary
[One-paragraph summary of the review finding and verdict]

## 2. Verdict
**[PASS / CONDITIONAL PASS / FAIL]**

### 2.1 Justification
[Why this verdict was reached]

## 3. Constitutional Compliance Checklist
[Per-item assessment against constitutional references]

| # | Check | Status | Notes |
|---|---|---|---|
| 1 | [Check description] | [Pass / Fail / N/A] | [Details] |

## 4. Gap Register
[CONDITIONAL PASS only â€” list of required remediations]

| # | GAP ID | Severity | Location | Description | Required Action |
|---|---|---|---|---|---|
| 1 | GAP-1 | [High / Medium / Low] | [Section/line] | [What's wrong] | [What to do] |

## 5. Evidence Assessment
[Assessment of evidence classification quality]

## 6. Recommendations
[Constructive suggestions for improvement beyond minimum requirements]

## 7. Reviewer Attestation
I confirm this review was conducted against the current constitutional baseline and Review Standards.

Reviewer: [Entity]
Date: [YYYY-MM-DD]
```

---

## 5. Gap Register

### 5.1 Purpose

The Gap Register is the structured list of required remediations for a CONDITIONAL PASS verdict. It serves as the contract between the reviewer and the producer: if all gaps are addressed, the artefact should receive a PASS on re-review.

### 5.2 GAP ID Convention

Gaps are numbered within each review: `GAP-1`, `GAP-2`, etc.

### 5.3 Severity Levels

| Severity | Definition | Example |
|---|---|---|
| **High** | Must be fixed. The artefact cannot be approved without addressing this. | Constitutional contradiction, missing mandatory metadata, wrong evidence tag on a key assertion. |
| **Medium** | Should be fixed. The artefact would be stronger if addressed. | Missing cross-reference, unclear wording in a specification, incomplete evidence for a secondary assertion. |
| **Low** | Nice to fix. Improvement suggestion that does not affect approval. | Formatting inconsistency, minor stylistic improvement, alternative wording suggestion. |

### 5.4 Re-Review After Remediation

When the producer has addressed the gaps:

1. The producer updates the artefact and creates a new COID_VERSIONED.
2. The producer notifies the reviewer with a summary of how each gap was addressed.
3. The reviewer conducts a re-review focused on the addressed gaps.
4. The re-review does not need to repeat the full compliance checklist â€” only gaps and any new issues introduced by the remediation.

### 5.5 Maximum Review Cycles

To prevent infinite review loops:

- An artefact may undergo a maximum of **3 review cycles** (initial review + 2 re-reviews) for the same version increment.
- If a PASS has not been achieved after 3 cycles, the matter is escalated to the ARB for resolution.
- The ARB may: approve with directive, send back for fundamental revision, or cancel the artefact.

---

## 6. Evidence Assessment in Review

### 6.1 What the Reviewer Checks

For each factual assertion in the artefact, the reviewer verifies:

1. **An evidence tag is present.** Untagged assertions should be flagged.
2. **The tag is appropriate.** VF/AF for verified facts, SR for synthesised reasoning, EG for unverified claims, CW for common knowledge.
3. **The evidence reference exists.** If the assertion references a COID, that COID should exist in the repository.
4. **EG assertions are flagged, not treated as facts.** Evidence Gaps should not be the basis for decisions without acknowledgment of their unverified status.

### 6.2 Evidence Quality Indicators

| Indicator | Good | Bad |
|---|---|---|
| Evidence density | Most assertions tagged | Few or no tags |
| Evidence specificity | References specific COID and section | Vague references ("government data") |
| EG transparency | EG items listed, research required | EG items treated as VF |
| Source chain | Clear provenance from source to assertion | Assertion without traceable source |

---

## 7. Review Metrics (For Future v0.2+)

The following metrics should be tracked per stream and reported at governance gate synchronisations:

| Metric | Definition |
|---|---|
| First-pass rate | Percentage of artefacts receiving PASS on first review |
| Average review cycles | Mean number of review cycles per artefact |
| Gap severity distribution | Count of High / Medium / Low gaps |
| Review turnaround time | Average time from submission to verdict |
| Review backlog | Number of artefacts awaiting review |

These metrics are for operational improvement and are not governance requirements at v0.1.

---

## 8. Open Items for Future Versions

- **v0.2:** Define automated review checks (YAML front matter validation, COID format, evidence tag presence).
- **v0.2:** Define review-of-review process (when the producer disputes the review).
- **v1.0:** Define automated compliance dashboard using Dataview.
- **v1.0:** Define external review process (for human stakeholders or third-party reviewers).

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial standard. Defines review pipeline, verdict criteria (PASS/CONDITIONAL PASS/FAIL), review artefact format, gap register, evidence assessment, and review cycle limits. |
