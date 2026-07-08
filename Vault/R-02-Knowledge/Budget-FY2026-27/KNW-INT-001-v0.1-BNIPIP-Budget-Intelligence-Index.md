---
coid_base: KNW-INT-001
coid_versioned: KNW-INT-001-v0.1
title: BNIPIP Budget Intelligence Index FY2026-27
status: current
owner_role: Chief Enterprise Architect
produced_by: Codex
reviewed_by: ChatGPT
review_artefact: REV-001-v1.0
approved_by: Founder
repository: R-02 Knowledge
artefact_type: Intelligence Product
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: VF
constitutional_references:
  - GOV-DOC-STD-v0.1
  - OPS-DEC-001-v1.0
supersedes: null
superseded_by: null
---

# BNIPIP Budget Intelligence Index FY2026-27

## Current Dataset

| Dataset | Location | Evidence |
|---|---|---|
| Extraction summary | `Extracted-Data/00-extraction-summary.json` | VF |
| Macro-fiscal data | `Extracted-Data/01-macro-fiscal-data.json` | VF |
| Ministry allocations | `Extracted-Data/02-ministry-allocations.csv` | VF/AF |
| Prior budget index | `Extracted-Data/BNIPIP-Budget-FY2026-27-Index.md` | SR |

## Traceability Samples

| Intelligence Object | Type | Value | Source | Evidence |
|---|---|---|---|---|
| Ministry of Health and Family Welfare | Ministry | Tk. 69,409 crore; 95.6% increase | `02-ministry-allocations.csv`; `01-macro-fiscal-data.json` | VF |
| Biman fleet modernisation | Project / opportunity | Tk. 45,408 crore; 14 Boeing aircraft | `01-macro-fiscal-data.json` | VF |
| PPP project pipeline | PPP opportunity | 80 proposed PPP projects | `01-macro-fiscal-data.json` | VF |
| Hospital PPPs and diagnostic centres | Sector opportunity | Health PPP and health tourism opportunities | `02-ministry-allocations.csv` | VF/AF |
| DFI coordination | Institutional opportunity | ERD coordinates external financing and development partner engagement | `02-ministry-allocations.csv` | AF |

## Evidence Gaps

| Gap ID | Gap | Action |
|---|---|---|
| EG-BUD-001 | Extraction summary lists JSON datasets that are not currently present in `G:\SCSIC\Z.AI outputs`. | Locate or regenerate `02-ministry-allocations.json` through `08-health-sector.json`. |
| EG-BUD-002 | Budget Speech Table 5 ministry/division allocation matrix is not fully extracted. | Extract exact figures from the source budget annex. |
| EG-BUD-003 | Customs Tariff source requires dedicated structured extraction. | Create batch extraction process for 44K+ lines. |
| EG-BUD-004 | DFI partner dataset is referenced in the summary but not present as a file. | Locate or regenerate `05-dfi-alignment.json`. |

## Demo Proof

This index proves the first BNIPIP live demo at minimum viable scope:

- product value: budget intelligence surfaces ministries, projects, PPP/DFI opportunities and gaps;
- governance value: every demo claim traces to a governed dataset, source reference or evidence gap.

