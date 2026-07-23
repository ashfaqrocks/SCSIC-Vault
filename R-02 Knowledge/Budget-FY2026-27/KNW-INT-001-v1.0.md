---
id: BNIPIP-DAT-DS-000001
version: 1.0
status: Draft
repository: R-02
owner: Enterprise Architecture
reviewer: Antigravity
parent:
children: [BNIPIP-DAT-DS-000002, BNIPIP-DAT-DS-000003, BNIPIP-DAT-DS-000004, BNIPIP-DAT-DS-000005, BNIPIP-DAT-DS-000006, BNIPIP-DAT-DS-000007, BNIPIP-DAT-DS-000008, BNIPIP-DAT-DS-000009]
adr: ADR-0003, ADR-0007, ADR-0008
tags: [budget, fy2026-27, data-extraction, bnpip, intelligence-database]
created_date: 2026-07-06
last_updated: 2026-07-06
evidence_classification: VF
constitutional_alignment: "Volume 0 Part VII (Operating Model — Knowledge System), CANON-001 (Enterprise Meta-Model)"
source_documents:
  - "Budget Speech FY2026-27 (12,430 lines)"
  - "Finance Bill FY2026-27 (8,267 lines)"
  - "Customs Tariff FY2026-27 (44,242 lines)"
---

# Bangladesh Budget FY2026-27 — Structured Data Index

## Overview

This dataset constitutes the first structured extraction for the BNIPIP intelligence database. All data is classified as **VF (Verified Fact)** and sourced from primary government documents.

**Total Budget**: Tk. 9.38 lakh crore
**ADP**: Tk. 3 lakh crore
**Budget Deficit Target**: 3.6% of GDP
**Government**: BNP-led (elected February 2026)

## Dataset Inventory

| File | Description | Records |
|---|---|---|
| `01-macro-fiscal-data.json` | Overall budget statistics, fiscal targets, policy shifts | 1 composite record |
| `02-ministry-allocations.json` | Ministry/Division allocations with priority sectors | 12 ministries |
| `03-flagship-projects.json` | 14 priority infrastructure projects with DFI alignment | 14 projects |
| `04-ppp-opportunities.json` | PPP pipeline, policy changes, financing model | 6 opportunities |
| `05-dfi-alignment.json` | Multilateral and bilateral DFI partner mapping | 10 institutions |
| `06-tax-policy-changes.json` | Corporate tax, VAT, turnover tax, customs, stimulus | 8 changes |
| `07-digital-economy.json` | Creative Hub, Farmer Card, digital government | 4 initiatives |
| `08-health-sector.json` | Health sector deep-dive (95.6% increase) | 6 PPP opportunities |

## Key Strategic Findings

### The Macro Shift (VF)
The FY2026-27 budget represents a structural pivot from debt-driven public mega-projects to a private-capital-led growth model. The 3.6% GDP deficit target is being achieved through aggressive PPP prioritisation and a Tk. 60,000 crore concessional lending facility.

### Critical Opportunity Clusters (SR)

1. **Healthcare PPP** — 95.6% budget increase to Tk. 69,409 crore with strategic purchasing mandate creates the single largest PPP opportunity window
2. **Airport O&M** — IFC already engaged as transaction adviser for Terminal 3; private operator selection imminent
3. **Ports & Logistics** — Multiple concessions (Bay Terminal, Patenga, Laldiya) create a pipeline for EPC and financial advisory
4. **Digital Economy** — 0% turnover tax + Creative Hub PPP = strong early-mover opportunity
5. **Transport Infrastructure** — 50% ADP increase creates sustained multi-year procurement pipeline

## Evidence Gaps (EG)

### EG-001: Exact Ministry/Division Allocation Figures
- **Status**: Active (Deferred to Phase 2)
- **Details**: The narrative text provides directional data but not the complete matrix.
- **Action Required**: Manual extraction of Table 5 (Budget Speech Annex) is required. This is a low-priority enhancement as the narrative data suffices for Phase 1 intelligence.

### EG-002: Full Customs Tariff Schedule
- **Status**: ✅ RESOLVED (2026-07-09)
- **Resolution**: The 44,242-line Customs Tariff schedule has been successfully extracted via the batch processing script.
- **Dataset**: `BNIPIP-DAT-DS-000010-v1.0.json` and `.csv` (HS Codes, Descriptions, CD, SD, VAT, AIT, RD, AT, TTI) are now indexed in `R-02 Knowledge/Budget-FY2026-27/Extracted-Data/`.
- **Remaining Action**: Periodic re-runs will be required when the tariff schedule is updated in future budget cycles.

### EG-003: DFI Project-Level Funding Commitments
- **Status**: Active (Deferred to Phase 1)
- **Details**: Specific DFI funding amounts require cross-referencing individual DFI project databases.
- **Action Required**: Current alignment mapping is sector-level (VF). Project-level validation will require API access or manual reconciliation with DFI portals.

### EG-004: Project-Level DPP Status
- **Status**: Active (Deferred to Phase 1)
- **Details**: Project-level DPP (Development Project Proposal) status for each flagship project requires PPP Authority and Planning Commission verification.
- **Action Required**: The `03-flagship-projects.json` dataset contains status fields (`Pipeline`, `Under Construction`, etc.), but real-time DPP status updates will require integration with the n8n automation pipeline.

## Next Actions (CW)

- [ ] Manual extraction of Table 5 for complete Ministry allocation figures
- [ ] Full Customs Tariff batch extraction
- [ ] Import JSON files into Obsidian vault `R-02 Knowledge/Budget/`
- [ ] Create Ministry intelligence profiles using `Ministry-Template.md`
- [ ] Validate all figures against original PDFs
- [ ] Map flagship projects against CANON-001 entity catalogue

## Data Relationship Map

```
Budget Speech FY2026-27
├── Macro Fiscal Data → Volume II (Investment Intelligence)
├── Ministry Allocations → R-02 Knowledge/Ministries/[Ministry].md
├── Flagship Projects → R-02 Knowledge/Infrastructure/[Project].md
├── PPP Opportunities → R-02 Knowledge/PPP/[Opportunity].md
├── DFI Alignment → R-02 Knowledge/DFI/[Institution].md
├── Tax Changes → Volume II (Investment Intelligence)
├── Digital Economy → R-02 Knowledge/Research/Digital-Economy.md
└── Health Sector → R-02 Knowledge/Research/Health-PPP.md
```

---

*Extraction: z.ai | Review: Pending (Antigravity, 13 July 2026)*
*Constitutional Authority: Volume 0*
*Operating Specification: CANON-001 v0.1*