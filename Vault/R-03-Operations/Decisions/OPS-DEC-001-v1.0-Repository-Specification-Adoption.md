---
coid_base: OPS-DEC-001
coid_versioned: OPS-DEC-001-v1.0
title: Repository Specification Adoption
status: current
owner_role: Chief Enterprise Architect
produced_by: Codex
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder
repository: R-03 Operations
artefact_type: Operational Decision
version: 1.0
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - GOV-REP-SPEC-v0.1
  - GOV-DOC-STD-v0.1
supersedes: null
superseded_by: null
---

# Repository Specification Adoption

## Decision

Engineering shall adopt `GOV-REP-SPEC-v0.1` and `GOV-DOC-STD-v0.1` as the authoritative baseline for SCSIC Platform Foundation implementation.

## Implementation Rules

1. Repository names, ownership and logical boundaries shall be taken from `GOV-REP-SPEC-v0.1`.
2. Vault folders must not introduce alternative repository naming conventions.
3. YAML front matter must conform to `GOV-DOC-STD-v0.1`.
4. Raw ChatGPT exports remain archive provenance, not governed vault content.
5. Implementation ambiguity must be logged as backlog or review work, not silently resolved in engineering.
6. Engineering may proceed without waiting for CANON-001 v2.0 unless a constitutional conflict is identified.

## Notes

The informal label `AID-001` is not used as a COID because `AID` is not yet defined in the approved prefix table. A backlog item records whether an `AID` prefix should be added later.
