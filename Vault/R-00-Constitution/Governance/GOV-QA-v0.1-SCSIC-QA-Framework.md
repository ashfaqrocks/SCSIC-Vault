---
coid_base: GOV-QA
coid_versioned: GOV-QA-v0.1
title: SCSIC QA Framework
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
  - GOV-DOC-STD-v0.1 (Document Standards)
  - GOV-REV-STD-v0.1 (Review Standards)
dependencies: null
supersedes: null
superseded_by: null
---

# SCSIC QA Framework v0.1 (Stub)

## 1. Purpose

This framework defines the quality assurance processes for SCSIC artefacts and platform capabilities. It complements the Review Standards (GOV-REV-STD) by addressing quality beyond the review cycle: automated validation, continuous compliance checking, and platform quality assurance.

This is a **stub** (v0.1 minimum scope). The full framework will be developed at v0.2 after operational experience with the platform.

---

## 2. Quality Dimensions

### 2.1 Document Quality (Immediate â€” GOV-DOC-STD and GOV-REV-STD)

- **Standards compliance:** YAML front matter, COID, evidence tags, file naming.
- **Constitutional consistency:** No contradictions with current baseline.
- **Evidence integrity:** Appropriate classification, traceable references.
- **Structural integrity:** Internal consistency, valid cross-references.

These are enforced by the Review Standards and Document Standards. No additional QA mechanism is needed at v0.1.

### 2.2 Platform Quality (Post-Platform â€” v0.2+)

- **Vault integrity:** All files in correct repository directories, no orphans.
- **Git integrity:** Branching strategy compliance, commit hygiene.
- **API quality:** Endpoint availability, response validation.
- **Automation quality:** Workflow execution success rate.
- **Data quality:** Schema validation, evidence provenance.

These will be specified at v0.2 when the platform is operational and testable.

### 2.3 Intelligence Quality (Operational â€” v0.2+)

- **Source verification:** VF-grade assertions traceable to primary sources.
- **Evidence gap tracking:** EG items tracked and progressively resolved.
- **Intelligence freshness:** Time-sensitive intelligence flagged for update.
- **Analytical rigour:** SR assertions grounded in multiple sources.

---

## 3. Automated Validation (v0.2+)

The following automated checks are deferred to v0.2 when the platform supports them:

- YAML front matter schema validation (Python script).
- COID format and uniqueness validation.
- Evidence tag presence check.
- File location vs. repository mapping validation.
- Broken cross-reference detection.

The Chief Engineering Officer will produce these as Python scripts that can be run against the vault.

---

## 4. QA Metrics (v0.2+)

| Metric | Definition | Target |
|---|---|---|
| Standards compliance rate | % of artefacts passing automated checks | 100% |
| Evidence coverage | % of factual assertions with evidence tags | â‰¥ 95% |
| Review first-pass rate | % of artefacts passing review first time | â‰¥ 70% |
| Evidence gap resolution rate | % of EG items resolved per month | â‰¥ 50% |
| Platform uptime | % of time APIs and automation are operational | â‰¥ 99% |

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Stub. Defines quality dimensions and defers automated validation and metrics to v0.2. |
