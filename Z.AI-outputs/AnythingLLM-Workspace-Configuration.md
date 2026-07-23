# AnythingLLM Workspace Configuration — SCSIC

**System:** SCSIC (Saad Capital Strategic Intelligence Centre)
**Date:** 2026-07-07
**Purpose:** Exact folder paths and file lists for three AnythingLLM workspaces
**Classification:** Constitutional Reference Document

---

## Prerequisite: Local Folder Structure

Before configuring AnythingLLM, create this folder structure on your local machine. Adjust the base path `D:\SCSIC\` to wherever you want to store SCSIC files.

```
D:\SCSIC\
├── 00-Constitution\
│   ├── Volume-0\
│   ├── CANON-001\
│   ├── ADRs\
│   ├── Templates\
│   ├── ChatGPT-Architecture-Exports\
│   ├── Antigravity-Reviews\
│   ├── Phase-Plans\
│   └── SSOT-Definitions\
├── 01-Intelligence\
│   ├── Budget-FY2026-27\
│   │   ├── Source-Texts\
│   │   └── Extracted-Data\
│   ├── Research\
│   └── Future-Cycles\
└── 02-Implementation\
    ├── Scripts\
    ├── Workflows\
    └── AnythingLLM-Codebase\
```

### Files to Move from z.ai Downloads

Download all files from the z.ai session to a temporary folder (e.g., `D:\SCSIC\_z-ai-import\`), then distribute them as listed below.

---

## WORKSPACE A — "Constitution"

**AnythingLLM Workspace Name:** `Constitution`
**Directory to Index:** `D:\SCSIC\00-Constitution\`
**Description:** Governance, rules, structural definitions — the system's "law."

### Complete File List

#### A1. Volume 0 — Master Constitution
| # | Source File | Destination Path |
|---|---|---|
| 1 | `Volume_0_Master_Constitution.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Volume-0\Volume-0-Master-Constitution.md` |
| 2 | `Volume_0_Full_Extracted.txt` (from z.ai upload) | `D:\SCSIC\00-Constitution\Volume-0\Volume-0-Full-Extracted.txt` |
| 3 | `Volume_0_Full.rtf` (from z.ai upload) | `D:\SCSIC\00-Constitution\Volume-0\Volume-0-Full.rtf` |

#### A2. CANON-001 — Machine-Readable Constitutional Operating Specification
| # | Source File | Destination Path |
|---|---|---|
| 4 | `CANON_001_Full.txt` (from z.ai upload) | `D:\SCSIC\00-Constitution\CANON-001\CANON-001-v0.1-Full.txt` |

#### A3. ADRs — Architectural Decision Records (Templates Only — ADR content lives in ChatGPT exports below)
| # | Source File | Destination Path |
|---|---|---|
| 5 | `ADR-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\ADRs\ADR-Template.md` |

#### A4. Templates — All 7 Approved Templates
| # | Source File | Destination Path |
|---|---|---|
| 6 | `CANON-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Templates\CANON-Template.md` |
| 7 | `ADR-Template.md` (copy of #5) | `D:\SCSIC\00-Constitution\Templates\ADR-Template.md` |
| 8 | `Volume-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Templates\Volume-Template.md` |
| 9 | `Ministry-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Templates\Ministry-Template.md` |
| 10 | `Research-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Templates\Research-Template.md` |
| 11 | `Decision-Template.md` (from z.ai upload) | `D:\SCSIC\00-Constitution\Templates\Decision-Template.md` |
| 12 | `Review-Template.md` (from z.ai download) | `D:\SCSIC\00-Constitution\Templates\Review-Template.md` |

#### A5. ChatGPT Architecture Exports — Bulk Conversation Content
These files contain the full ChatGPT conversation exports including architecture decisions, CANON-001 review cycles, ADR definitions, PB-001, appendices, and all structural work.

| # | Source File | Destination Path | Notes |
|---|---|---|---|
| 13 | `Pasted Content_1783341995367.txt` | `D:\SCSIC\00-Constitution\ChatGPT-Architecture-Exports\ChatGPT-Export-01-Architecture-Decisions.txt` | 6,543 lines — Volume 0 status, CANON-001 reviews, ADRs, appendices |
| 14 | `Pasted Content_1783342624688.txt` | `D:\SCSIC\00-Constitution\ChatGPT-Architecture-Exports\ChatGPT-Export-02-Architecture-Decisions.txt` | 6,543 lines — appears identical to #13, verify and keep only one |
| 15 | `Pasted Content_1783343227724.txt` | `D:\SCSIC\00-Constitution\ChatGPT-Architecture-Exports\ChatGPT-Export-03-Architecture-Decisions.txt` | 6,543 lines — appears identical to #13, verify and keep only one |

#### A6. Antigravity Independent Reviews
| # | Source File | Destination Path | Notes |
|---|---|---|---|
| 16 | `Antigravity Project Preview Review Asessment.txt` | `D:\SCSIC\00-Constitution\Antigravity-Reviews\Antigravity-Project-Review.txt` | 14,689 lines — independent constitutional review |
| 17 | `Pasted Content_1783345312631.txt` | `D:\SCSIC\00-Constitution\Antigravity-Reviews\Antigravity-Review-Continuation.txt` | 8,141 lines — continuation of Antigravity review, includes ChatGPT link access failure |

#### A7. Phase Plans & Implementation Specifications
| # | Source File | Destination Path |
|---|---|---|
| 18 | `SCSIC-Phase-1-Implementation-Plan.md` (from z.ai download) | `D:\SCSIC\00-Constitution\Phase-Plans\SCSIC-Phase-1-Implementation-Plan.md` |

#### A8. SSOT Definitions & Project Instructions
| # | Source File | Destination Path |
|---|---|---|
| 19 | `SCSIC – Project Instructions.docx` (from z.ai upload) | `D:\SCSIC\00-Constitution\SSOT-Definitions\SCSIC-Project-Instructions.docx` |
| 20 | `SCSIC Master Source of Truth (SSOT).docx` (from z.ai upload) | `D:\SCSIC\00-Constitution\SSOT-Definitions\SCSIC-SSOT-Master.docx` |
| 21 | `SCSIC WORKSTREAM INITIALISATION.docx` (from z.ai upload) | `D:\SCSIC\00-Constitution\SSOT-Definitions\SCSIC-Workstream-Initialisation.docx` |
| 22 | `SCSIC – Saad Capital Strategic Intelligence Centre - SCSIC Build Order.docx` (from z.ai upload) | `D:\SCSIC\00-Constitution\SSOT-Definitions\SCSIC-Build-Order.docx` |
| 23 | `User_Prompts_Dump.txt` (from z.ai upload) | `D:\SCSIC\00-Constitution\SSOT-Definitions\User-Prompts-Dump.txt` |

#### A9. Files to EXCLUDE from this workspace
The following files are **NOT constitutional** and must NOT be indexed here:
- Any `.json`, `.csv` data files (go to Workspace B)
- Any `.py` scripts (go to Workspace C)
- Budget source texts (go to Workspace B)
- AnythingLLM codebase files (go to Workspace C)

---

## WORKSPACE B — "Intelligence"

**AnythingLLM Workspace Name:** `Intelligence`
**Directory to Index:** `D:\SCSIC\01-Intelligence\`
**Description:** BNIPIP operational data, research outputs, extracted intelligence — the system's "fuel."

### Complete File List

#### B1. BNIPIP Budget FY2026-27 — Extracted Data
| # | Source File | Destination Path |
|---|---|---|
| 1 | `BNIPIP-Budget-FY2026-27-Index.md` (from z.ai download) | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\BNIPIP-Budget-FY2026-27-Index.md` |
| 2 | `00-extraction-summary.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\00-extraction-summary.json` |
| 3 | `01-macro-fiscal-data.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\01-macro-fiscal-data.json` |
| 4 | `02-ministry-allocations.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\02-ministry-allocations.json` |
| 5 | `02-ministry-allocations.csv` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\02-ministry-allocations.csv` |
| 6 | `03-flagship-projects.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\03-flagship-projects.json` |
| 7 | `03-flagship-projects.csv` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\03-flagship-projects.csv` |
| 8 | `04-ppp-opportunities.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\04-ppp-opportunities.json` |
| 9 | `05-dfi-alignment.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\05-dfi-alignment.json` |
| 10 | `06-tax-policy-changes.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\06-tax-policy-changes.json` |
| 11 | `06-tax-policy-changes.csv` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\06-tax-policy-changes.csv` |
| 12 | `07-digital-economy.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\07-digital-economy.json` |
| 13 | `08-health-sector.json` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data\08-health-sector.json` |

#### B2. BNIPIP Budget FY2026-27 — Source Texts
| # | Source File | Destination Path |
|---|---|---|
| 14 | `BudgetSpeech.txt` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\BudgetSpeech-FY2026-27.txt` |
| 15 | `FinanceBill.txt` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\FinanceBill-FY2026-27.txt` |
| 16 | `CustomsTariff.txt` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\CustomsTariff-FY2026-27.txt` |

#### B3. Research & Analysis Documents
| # | Source File | Destination Path |
|---|---|---|
| 17 | `Executive Summary.md` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Research\Executive-Summary.md` |
| 18 | `Executive Summary.docx` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Research\Executive-Summary.docx` |
| 19 | `Strategic Prospectus_ Navigating the FY2026-27 Bangladesh Infrastructure Pipeline.docx` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Research\Strategic-Prospectus-FY2026-27.docx` |
| 20 | `SCSIC – Saad Capital Strategic Intelligence Centre - Branch · Bangladesh Budget Research.docx` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Research\SCSIC-Budget-Research-Branch.docx` |
| 21 | `SCSIC – Saad Capital Strategic Intelligence Centre - Bangladesh Budget Research.docx` (from z.ai upload) | `D:\SCSIC\01-Intelligence\Research\SCSIC-Budget-Research-Main.docx` |

#### B4. Source PDFs (Optional — for reference lookups)
| # | Source File | Destination Path | Notes |
|---|---|---|---|
| 22 | `BudgetSpeech_2026_2027_E.pdf` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\BudgetSpeech-FY2026-27.pdf` | Include only if AnythingLLM supports PDF indexing in this workspace |
| 23 | `Finance-BILL-2026-2027-Final-Vetted-Pdf-Copy.pdf` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\FinanceBill-FY2026-27.pdf` | Same as above |
| 24 | `Customs-Tariff-2026-2027(11-06-2026) (Copy).pdf` | `D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts\CustomsTariff-FY2026-27.pdf` | Same as above |
| 25 | `Executive Summary.pdf` | `D:\SCSIC\01-Intelligence\Research\Executive-Summary.pdf` | Same as above |

#### B5. Files to EXCLUDE from this workspace
- Any constitutional documents (Volume 0, CANON-001, ADRs, templates) — go to Workspace A
- Any scripts or code — go to Workspace C
- AnythingLLM codebase — go to Workspace C

---

## WORKSPACE C — "Implementation"

**AnythingLLM Workspace Name:** `Implementation`
**Directories to Index:** TWO directories
1. `D:\SCSIC\02-Implementation\` (SCSIC scripts and workflows)
2. `D:\Programs\AnythingLLM\` (AnythingLLM's own codebase)

**Description:** Tooling, scripts, automation configs, and AnythingLLM internals — the system's "machinery."

### Complete File List

#### C1. SCSIC Automation Scripts
| # | Source File | Destination Path |
|---|---|---|
| 1 | `budget-extraction.py` (from z.ai scripts) | `D:\SCSIC\02-Implementation\Scripts\budget-extraction.py` |

#### C2. Future Scripts (Placeholder — Create Empty Folder Structure Now)
```
D:\SCSIC\02-Implementation\Scripts\
├── budget-extraction.py          (existing)
├── customs-tariff-parser.py      (planned — Phase 2)
├── data-validator.py             (planned — Phase 2)
├── obsidian-api-client.py        (planned — Phase 1)
└── coid-generator.py             (planned — Phase 1)
```

#### C3. Future Workflows (Placeholder)
```
D:\SCSIC\02-Implementation\Workflows\
├── n8n\
│   ├── budget-ingestion-workflow.json      (planned)
│   ├── constitutional-validation.json      (planned)
│   └── git-sync-automation.json            (planned)
└── obsidian\
    ├── plugin-configs\                      (planned)
    └── rest-api-endpoints.md               (planned)
```

#### C4. AnythingLLM Codebase
| # | Directory | Path |
|---|---|---|
| 2 | Entire AnythingLLM installation | `D:\Programs\AnythingLLM\` |

**Important:** Index the entire `D:\Programs\AnythingLLM\` directory. This includes:
- Source code (`/server/`, `/frontend/`, `/collector/`)
- Configuration files
- Documentation (`/storage/`, `/README.md` if present)
- API endpoint definitions
- Environment configuration templates

#### C5. Files to EXCLUDE from this workspace
- All constitutional documents — go to Workspace A
- All intelligence data — go to Workspace B
- `node_modules/` directory inside AnythingLLM (if present — exclude to avoid noise)
- Binary/executable files
- Log files

---

## AnythingLLM Workspace Setup Instructions

### Step 1: Create the folder structure
Run the following in PowerShell (or create manually):

```powershell
# Base structure
New-Item -Path "D:\SCSIC\00-Constitution\Volume-0" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\CANON-001" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\ADRs" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\Templates" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\ChatGPT-Architecture-Exports" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\Antigravity-Reviews" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\Phase-Plans" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\00-Constitution\SSOT-Definitions" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\01-Intelligence\Budget-FY2026-27\Source-Texts" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\01-Intelligence\Budget-FY2026-27\Extracted-Data" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\01-Intelligence\Research" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\01-Intelligence\Future-Cycles" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\02-Implementation\Scripts" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\02-Implementation\Workflows\n8n" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\02-Implementation\Workflows\obsidian" -ItemType Directory -Force
New-Item -Path "D:\SCSIC\02-Implementation\AnythingLLM-Codebase" -ItemType Directory -Force
```

### Step 2: Move files from z.ai downloads
1. Download all files from the z.ai session to `D:\SCSIC\_z-ai-import\`
2. Distribute each file to its destination path per the tables above
3. Rename files as specified in the "Destination Path" column
4. Delete the `_z-ai-import\` folder after verification

### Step 3: Verify duplicate files
**CRITICAL:** Files #13, #14, #15 (Pasted Content_1783341995367.txt and duplicates) appear to be identical (all 6,543 lines, same opening). Before indexing:
1. Compare file hashes in PowerShell: `Get-FileHash "file1.txt" -Algorithm SHA256`
2. Keep only ONE copy if they are identical
3. This prevents RAG from returning duplicate/confusing results

### Step 4: Configure AnythingLLM Workspaces

**Workspace A — "Constitution":**
- Name: `Constitution`
- Directory: `D:\SCSIC\00-Constitution\`
- Allowed file types: `.md`, `.txt`, `.docx`, `.rtf`
- System prompt suggestion: *"You are a constitutional governance assistant for SCSIC. Answer only from the indexed constitutional documents (Volume 0, CANON-001, ADRs, Templates, Phase Plans). Never reference operational data or code. Cite your source document and section number."*

**Workspace B — "Intelligence":**
- Name: `Intelligence`
- Directory: `D:\SCSIC\01-Intelligence\`
- Allowed file types: `.md`, `.txt`, `.json`, `.csv`, `.docx`, `.pdf`
- System prompt suggestion: *"You are an investment intelligence analyst for BNIPIP. Answer from the indexed budget data, research documents, and source texts. Use evidence classification tags (VF, AF, SH, SR, EG, CW) when citing sources. Provide specific figures and citations."*

**Workspace C — "Implementation":**
- Name: `Implementation`
- Directories: `D:\SCSIC\02-Implementation\` AND `D:\Programs\AnythingLLM\`
- Allowed file types: `.py`, `.js`, `.json`, `.md`, `.yaml`, `.yml`, `.txt`
- System prompt suggestion: *"You are a technical implementation assistant for SCSIC. Answer from the indexed scripts, workflow configs, and AnythingLLM codebase. Provide code snippets, API endpoints, and configuration details. Never reference constitutional rules or intelligence data."*

### Step 5: API Access for Cline/n8n

For programmatic access via Cline or n8n, you will need AnythingLLM's API. The API is typically accessible at:
- Base URL: `http://localhost:3001/api/v1`
- Each workspace has a unique slug (e.g., `constitution`, `intelligence`, `implementation`)
- Authentication: API key generated in AnythingLLM admin settings

API endpoint pattern for workspace queries:
```
POST http://localhost:3001/api/v1/workspace/{workspace-slug}/chat
Authorization: Bearer {your-api-key}
Content-Type: application/json

{
  "message": "What does ADR-0007 say about vendor lock-in?",
  "mode": "chat"
}
```

---

## Obsidian Vault Integration (Future — Phase 1)

When the Obsidian vault is set up (per the Phase 1 Implementation Plan), the vault directory itself becomes the live source:

```
D:\SCSIC-Vault\              <-- Obsidian vault root
├── 00-Constitution\         <-- Workspace A source (symlink or same files)
├── 01-Intelligence\         <-- Workspace B source
├── 02-Implementation\       <-- Workspace C source
└── .obsidian\               <-- Obsidian config (NEVER index this)
```

AnythingLLM workspaces should point to the vault subdirectories. The `.obsidian\` folder must be excluded from all workspaces — it contains plugin configs and cache, not knowledge content.

---

## Summary Table

| Workspace | Directory | File Count | Primary File Types | Primary Use |
|---|---|---|---|---|
| **A: Constitution** | `D:\SCSIC\00-Constitution\` | ~23 files | .md, .txt, .docx, .rtf | Governance queries, compliance checks |
| **B: Intelligence** | `D:\SCSIC\01-Intelligence\` | ~25 files | .md, .txt, .json, .csv, .docx, .pdf | Budget analysis, investment queries, research |
| **C: Implementation** | `D:\SCSIC\02-Implementation\` + `D:\Programs\AnythingLLM\` | ~1 file + entire codebase | .py, .js, .json, .md, .yaml | Script development, API queries, debugging |