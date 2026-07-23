---
id: SCSIC-OPS-DOC-000001
version: 1.0
status: Draft
repository: R-03
owner: Enterprise Architecture
reviewer: Antigravity
parent: PB-001
children: []
adr: ADR-0001, ADR-0002, ADR-0003, ADR-0008
tags: [implementation, phase-1, obsidian, automation, constitutional-os]
created_date: 2026-07-06
last_updated: 2026-07-06
evidence_classification: SR
constitutional_alignment: "Volume 0 Part VII (Operating Model), Part VIII (Governance), Part IX (Enterprise Reference Architecture)"
---

# SCSIC Phase 1 Implementation Plan

## Constitutional Operating System — Obsidian, ChatGPT & Antigravity Linking

**Programme**: Saad Capital Strategic Intelligence Centre (SCSIC)
**Phase**: 1 — Constitutional Operating System
**Baseline**: PB-001 (July 2026)
**Author**: z.ai (Acting as Enterprise Architect, continuing from Antigravity)
**Status**: Draft v1.0 — Pending Review

---

## 1. Executive Overview

### 1.1 Purpose

This implementation plan specifies the complete configuration, integration, and operational procedures for the SCSIC Constitutional Operating System during Phase 1. It defines how Obsidian, ChatGPT, Antigravity, and supplementary AI platforms (including z.ai) interact to produce, review, and govern institutional knowledge.

This document picks up from the work Antigravity was producing when credits expired. It incorporates all approved ADRs, the CANON-001 Constitutional Operating Specification (v0.1), the Programme Baseline (PB-001), and the ChatGPT-defined enterprise architecture.

### 1.2 Scope

Phase 1 covers the following capabilities:

| Capability | Description | ADR Reference |
|---|---|---|
| Obsidian Vault Operations | Complete plugin stack configuration | ADR-0001, ADR-0002 |
| Git Version Control | Immutable history, branching, commit conventions | ADR-0001 |
| AI Integration | ChatGPT (Copilot) + Antigravity (Local REST API) | ADR-0006 |
| Template System | Templater configuration, folder-template mappings | ADR-0008 |
| Metadata Repository | Dataview as zero-cost enterprise CMDB | ADR-0008 |
| Automation Foundation | QuickAdd macros, validation scripts | ADR-0001 |
| Knowledge Graph | Smart Connections semantic search | ADR-0002 |
| Quality Pipeline | Review workflow, AI peer-review protocol | PB-001 |

### 1.3 Out of Scope

The following are deferred to Phase 2:

- n8n workflow automation
- Neo4j / graph database migration
- BNIPIP platform development
- Multi-tenant architecture implementation
- External API development

### 1.4 Success Criteria

Phase 1 is complete when:

1. All 10 recommended plugins are installed, configured, and operational.
2. Volume 0 Constitution is migrated into the vault and validated.
3. At least one complete AI production cycle (ChatGPT produces → Antigravity reviews → revision integrated) has been executed end-to-end through the vault.
4. Dataview dashboards display live registers (Decisions, ADRs, Risks, Evidence Gaps).
5. Git history contains at least 10 meaningful commits with constitutional messages.
6. CANON-001 v0.2 (with all 8 gap remediations) is produced through the new pipeline.

---

## 2. Plugin Configuration Specifications

### 2.1 Plugin Installation Priority

Install plugins in this exact order. Each plugin's configuration may depend on previously installed plugins.

| Order | Plugin | Purpose | Priority |
|---|---|---|---|
| 1 | Git | Version control | ★★★★★ |
| 2 | Local REST API | Antigravity filesystem access | ★★★★★ |
| 3 | Templater | Template automation | ★★★★★ |
| 4 | Dataview | Enterprise metadata repository | ★★★★★ |
| 5 | Copilot | ChatGPT integration | ★★★★★ |
| 6 | Linter | Markdown quality for Git | ★★★★☆ |
| 7 | QuickAdd | One-click workflow macros | ★★★★☆ |
| 8 | Smart Connections | Semantic graph search | ★★★★☆ |
| 9 | Omnisearch | Enhanced search | ★★★☆☆ |
| 10 | Excalidraw | Architecture diagrams | ★★★☆☆ |

### 2.2 Git Plugin — Configuration

**Settings (Obsidian → Settings → Community Plugins → Git):**

```yaml
auto_backup_interval: 30          # Auto-commit every 30 minutes
auto_pull_interval: 10            # Auto-pull every 10 minutes
backup_on_close: true             # Commit on vault close
push_on_backup: true              # Push to remote on backup
pull_on_open: true                # Pull on vault open
auto_push_interval: 60            # Push every 60 minutes
commit_message: "SCSIC auto-backup"
show_status_bar: true
```

**Branching Strategy:**

```
main (protected)
  │
  ├── draft/        — Active drafting work
  ├── review/       — Under AI or human review
  ├── approved/     — Constitutionally approved content
  └── archive/      — Superseded content (never deleted)
```

**Commit Message Convention:**

```
<COID_PREFIX> <action>: <summary>

<constitutional_reference>
```

Examples:

```
CANON-001 created: Constitutional Operating Specification v0.1
Ref: Volume 0 Part V, ADR-0001

ADR-0009 approved: COID Immutability Split
Ref: CANON-001 GAP-1 remediation

VOL-0-P6 revised: Enterprise Capability Model v1.1
Ref: Antigravity Review Cycle 01, GAP-5
```

**SR**: Use the `main` branch only for approved content. All active work occurs in `draft/` or `review/` branches. This enforces constitutional publication control.

### 2.3 Local REST API — Configuration

**Purpose**: Enables Antigravity to read and write vault files directly without human copy-paste.

**Installation:**

1. Settings → Community Plugins → Browse → Search "Local REST API" → Install → Enable
2. The plugin starts a local HTTP server on port `27124` (default)

**Security Configuration:**

```yaml
API_KEY: "<generate-a-32-character-random-string-here>"
  # Store this in G:\SCSIC\Scripts\api-key.txt (not in the vault)
  # Add api-key.txt to .gitignore
```

**Antigravity Connection:**

Antigravity accesses the vault via the Local REST API endpoint:

```
POST http://localhost:27124/
Authorization: Bearer <API_KEY>
Content-Type: application/json

{
  "command": "read_note",
  "filename": "R-00 Constitution/Volume-00/Volume_0_Master_Constitution.md"
}
```

**Available API Commands for Antigravity:**

| Command | Purpose | Example Use |
|---|---|---|
| `read_note` | Read a markdown file | Review CANON-001 before review cycle |
| `create_note` | Create a new note | Produce review document in R-03 Operations/QA/Reviews/ |
| `update_note` | Overwrite an existing note | ChatGPT integrates accepted review feedback |
| `append_note` | Append content to a note | Add new decision to Decision Register |
| `delete_note` | Delete a note | Remove superseded draft (use sparingly) |
| `search` | Search vault content | Find all references to a specific COID |
| `list_notes` | List notes in a folder | Enumerate all ADRs |
| `get_vault_info` | Vault metadata | Verify vault structure integrity |

**EG**: Antigravity's specific API integration syntax (whether it uses the REST API natively or requires a wrapper script) depends on Gemini's filesystem/HTTP capabilities. This should be validated during first connection test.

### 2.4 Copilot Plugin — Configuration

**Purpose**: Direct ChatGPT integration within Obsidian. No browser. No copy-paste.

**Settings:**

```yaml
model: "gpt-4o"
api_key: "<your-openai-api-key>"
  # Store in G:\SCSIC\Scripts\openai-key.txt
  # Add to .gitignore
default_system_prompt: |
  You are an architectural contributor to SCSIC.
  Read and comply with Volume 0 Constitution.
  Use British English. McKinsey-grade quality.
  Evidence classification: VF, AF, SH, SR, EG, CW.
  Never fabricate information.
  Every output must be a reusable organisational asset.
```

**Workflow:**

```
1. User selects text in Obsidian (e.g., Antigravity review notes)
2. User invokes Copilot (Ctrl+J or command palette)
3. User provides instruction: "Incorporate accepted recommendations. Update CANON-001. Produce v0.2."
4. Copilot sends selected text + system prompt to ChatGPT API
5. Response is inserted directly into the active note
6. User reviews, then Git commit
```

**SR**: For the Founder Phase, the Copilot plugin provides the primary ChatGPT integration. The ChatGPT browser interface remains available for longer, context-heavy workstreams where the full project context is needed.

### 2.5 Templater Plugin — Configuration

**Purpose**: Automatic template application when creating new notes. Ensures every artifact has correct YAML front matter.

**Settings:**

```yaml
template_folder: "Templates"
trigger_on_file_creation: true
auto_trigger_new_file: true
enable_system_commands: false
```

**Folder-Template Mapping:**

Create a `templates.json` mapping (place in `G:\SCSIC\Scripts\templates.json`):

```json
{
  "folder_template_pairs": [
    ["R-00 Constitution/ADR", "ADR-Template.md"],
    ["R-00 Constitution/CANON", "CANON-Template.md"],
    ["R-00 Constitution/Volume-00", "Volume-Template.md"],
    ["R-00 Constitution/Volume-I", "Volume-Template.md"],
    ["R-00 Constitution/Volume-II", "Volume-Template.md"],
    ["R-02 Knowledge/Ministries", "Ministry-Template.md"],
    ["R-02 Knowledge/Research", "Research-Template.md"],
    ["R-03 Operations/Decision Register", "Decision-Template.md"],
    ["R-03 Operations/QA/Reviews", "Review-Template.md"]
  ]
}
```

**EG**: Templater's folder mapping may require a community script (e.g., `Templater Community Scripts` plugin) for automatic folder-based template application. Verify during setup.

### 2.6 Dataview — Configuration

**Purpose**: Turns YAML front matter into a queryable enterprise metadata repository. Zero cost. No database required.

**Dataview queries replace the need for Airtable, Notion databases, or custom CMDBs during the Founder Phase.**

**Key Dashboard Queries:**

#### Master Decision Register View

```dataview
TABLE WITHOUT ID
  file.link AS "Decision",
  id AS "ID",
  version AS "Version",
  status AS "Status",
  owner AS "Owner",
  dateformat(last_updated, "yyyy-MM-dd") AS "Last Updated"
FROM "R-03 Operations/Decision Register"
WHERE id
SORT last_updated DESC
```

#### ADR Registry

```dataview
TABLE WITHOUT ID
  file.link AS "ADR",
  id AS "ID",
  status AS "Status",
  dateformat(last_updated, "yyyy-MM-dd") AS "Date"
FROM "R-00 Constitution/ADR"
WHERE id AND status = "Active"
SORT id ASC
```

#### Active Evidence Gaps

```dataview
TABLE WITHOUT ID
  file.link AS "Source Document",
  tags AS "Tags",
  dateformat(last_updated, "yyyy-MM-dd") AS "Last Updated"
FROM ""
WHERE contains(tags, "evidence-gap") OR contains(tags, "EG")
SORT last_updated DESC
```

#### Constitutional Compliance Check

```dataview
TABLE WITHOUT ID
  file.link AS "Document",
  id AS "ID",
  status AS "Status",
  repository AS "Repository",
  evidence_classification AS "Evidence Class"
FROM ""
WHERE id AND repository
SORT repository ASC, id ASC
```

#### Programme Completeness Dashboard

```dataview
TABLE WITHOUT ID
  file.link AS "Volume",
  status AS "Status",
  completeness AS "Completeness",
  mvp_critical AS "MVP Critical"
FROM "R-00 Constitution"
WHERE contains(tags, "volume")
SORT id ASC
```

#### Review Pipeline Status

```dataview
TABLE WITHOUT ID
  file.link AS "Review",
  reviewer AS "Reviewer",
  status AS "Status",
  dateformat(last_updated, "yyyy-MM-dd") AS "Date"
FROM "R-03 Operations/QA/Reviews"
WHERE reviewer
SORT last_updated DESC
```

**SR**: Create a dedicated dashboard note at `G:\SCSIC\00-Inbox\Dashboard.md` containing all Dataview queries. This becomes the Founder's operational command centre.

### 2.7 QuickAdd — Configuration

**Purpose**: One-click creation of new vault artifacts without manual template selection.

**Macro Configuration:**

| Macro Name | Action | Template | Destination Folder |
|---|---|---|---|
| New ADR | Create note from template | ADR-Template.md | R-00 Constitution/ADR/ |
| New CANON | Create note from template | CANON-Template.md | R-00 Constitution/CANON/ |
| New Decision | Create note from template | Decision-Template.md | R-03 Operations/Decision Register/ |
| New Review | Create note from template | Review-Template.md | R-03 Operations/QA/Reviews/ |
| New Ministry | Create note from template | Ministry-Template.md | R-02 Knowledge/Ministries/ |
| New Research | Create note from template | Research-Template.md | R-02 Knowledge/Research/ |
| New Volume | Create note from template | Volume-Template.md | (User selects) |

### 2.8 Smart Connections — Configuration

**Purpose**: AI-powered semantic search across the vault. Enables natural-language queries over constitutional documents.

**Settings:**

```yaml
embedding_model: "local"
  # Uses local embeddings — no API cost
  # Alternative: "openai" (requires API key, higher quality)
max_results: 20
chunk_size: 500
overlap: 50
```

**Use Cases:**

- "Show every constitutional article affecting PPP procurement"
- "What decisions relate to vendor independence?"
- "List all evidence gaps in transport infrastructure"

### 2.9 Linter — Configuration

**Purpose**: Enforces consistent Markdown formatting. Critical for Git readability.

**Settings:**

```yaml
rule_configs:
  header-style:
    style: "atx"
  emphasis-style:
    style: "consistent"
  strong-style:
    style: "consistent"
  bullet_list_marker:
    marker: "-"
  yaml_key:
    quoting: "double"
  yaml_title:
    key: "title"
  trailing_spaces:
    two_space_line_break: true
```

### 2.10 Excalidraw — Configuration

**Purpose**: Enterprise architecture diagrams within the vault. Stored as Markdown (knowledge as code).

**Use Cases:**

- Enterprise Reference Architecture diagrams
- Constitutional dependency graphs
- CANON-001 entity relationship diagrams
- Programme phase transition diagrams
- AI orchestration workflow diagrams

---

## 3. .gitignore Configuration

Create `G:\SCSIC\.gitignore`:

```
# Obsidian
.obsidian/workspace.json
.obsidian/workspace-mobile.json

# Security — NEVER commit secrets
Scripts/api-key.txt
Scripts/openai-key.txt
Scripts/antigravity-key.txt

# OS
.DS_Store
Thumbs.db
desktop.ini

# Temporary
00-Inbox/*.tmp
*.tmp
```

---

## 4. AI Operating Model — Phase 1

### 4.1 Role Assignments

| Platform | Role | Produces | Reviews |
|---|---|---|---|
| ChatGPT | Lead Enterprise Architect | Volumes, CANON, Standards | — |
| Antigravity (Gemini) | Independent Constitutional Reviewer | — | Architecture, Consistency, Red Team |
| z.ai | Production Engine (Document/Data) | Structured data, formatted documents | — |
| Human (Founder) | Constitutional Authority | Final decisions, approvals | Strategic direction |

### 4.2 AI Peer-Review Protocol

This protocol governs all production workstreams during Phase 1:

```
Step 1: PRODUCTION
  ChatGPT (or z.ai) produces draft → saves to vault

Step 2: REVIEW
  Antigravity reads draft via Local REST API
  Produces review document → saves to R-03 Operations/QA/Reviews/

Step 3: INTEGRATION
  ChatGPT reads review via Copilot
  Incorporates accepted recommendations
  Produces revised version
  Updates registers if needed

Step 4: VALIDATION
  Dataview queries verify:
  - YAML front matter is complete
  - COID is assigned
  - Status is updated
  - Constitutional references are valid

Step 5: PUBLICATION
  Git commit with constitutional message
  Git push to remote
  Status updated to APPROVED or ACTIVE
```

### 4.3 z.ai Integration Model

z.ai serves a distinct role in the AI workforce:

| Task Type | Primary Platform | z.ai Role |
|---|---|---|
| Constitutional drafting | ChatGPT | Backup / continuation |
| Document production (DOCX/PDF) | z.ai | Primary |
| Data extraction (JSON/CSV) | z.ai | Primary |
| Chart/diagram generation | z.ai | Primary |
| Constitutional review | Antigravity | Not assigned |
| Web research | z.ai | Primary |
| Budget/tariff data extraction | z.ai | Primary |

z.ai outputs are downloaded and placed into the appropriate vault folder manually by the Founder during Phase 1. In Phase 2, automation can handle this transfer.

---

## 5. Standard Operating Procedures

### 5.1 SOP-001: Creating a New Constitutional Document

```
1. Press Ctrl+P → "QuickAdd: New Volume" (or relevant macro)
2. System creates file with correct YAML front matter in target folder
3. Author drafts content in Obsidian (or ChatGPT via Copilot)
4. Author updates YAML fields: id, version, status, owner, tags
5. Author saves file
6. Git auto-commits (or manual: Ctrl+P → "Git: Create backup")
7. If review required: notify Antigravity via Local REST API
```

### 5.2 SOP-002: AI Review Cycle

```
1. Author marks document status as "Review" in YAML
2. Antigravity polls vault (or is triggered) and reads the document
3. Antigravity produces review:
   - Saves to: R-03 Operations/QA/Reviews/<DOC_ID>-Review-<N>.md
   - Uses Review-Template.md front matter
4. Author reads review in Obsidian
5. Author selects review text → invokes Copilot with integration instruction
6. ChatGPT produces revised content
7. Author reviews revision → updates YAML status
8. Git commit: "<COID> revised: v<X.Y> — Integrated Review Cycle <N>"
9. Update Dataview dashboard to confirm review closure
```

### 5.3 SOP-003: Making an Architectural Decision (ADR)

```
1. Press Ctrl+P → "QuickAdd: New ADR"
2. Complete ADR template:
   - Issue (what decision is needed?)
   - Options considered (at least 2)
   - Final decision
   - Constitutional impact
   - Rationale
3. Set status to "Draft"
4. If ChatGPT is the architect: produce via Copilot
5. If Antigravity is reviewing: produce review
6. Founder approves → set status to "Active"
7. Git commit: "ADR-<N> approved: <title>"
8. Update any dependent documents to reference new ADR
```

### 5.4 SOP-004: Evidence Gap Management

```
1. When drafting, any missing information is tagged (EG)
2. Evidence Gap is recorded in YAML front matter: tags: ["evidence-gap"]
3. Dataview dashboard automatically surfaces all open EGs
4. Periodically review EG dashboard
5. Assign research tasks (can be delegated to AI)
6. When evidence is found: update document, remove EG tag, update evidence_classification
```

### 5.5 SOP-005: Context Transfer Between AI Platforms

```
When transferring work between ChatGPT, Antigravity, and z.ai:

1. Current AI produces Context Transfer Summary:
   - Objective of the session
   - What was produced
   - What was decided
   - What remains outstanding
   - Key assumptions made
   - Files created/modified

2. Summary is saved to: R-04 AI/Memory/

3. Receiving AI reads:
   - Latest Volume 0 (Constitution)
   - Latest CANON-001 (Operating Spec)
   - Relevant Context Transfer Summary
   - Any active reviews

4. Receiving AI explicitly states understanding before proceeding
```

---

## 6. Vault Population Plan

### 6.1 Immediate Migration (Already Done)

| File | Source | Destination | Status |
|---|---|---|---|
| Volume 0 Master Constitution | ChatGPT export | R-00 Constitution/Volume-00/ | ✅ Migrated |
| 6 Templates | ChatGPT/Antigravity | Templates/ | ✅ Created |

### 6.2 Pending Migration (From ChatGPT Project)

| Content | Target Location | Priority |
|---|---|---|
| CANON-001 v0.1 (full text) | R-00 Constitution/CANON/CANON-001.md | High |
| Volume 0 Appendices A–E | R-00 Constitution/Volume-00/Appendices/ | High |
| Programme Baseline PB-001 | R-03 Operations/SOP/PB-001.md | High |
| Strategic Prospectus FY2026-27 | R-05 Products/BNIPIP/Strategic-Prospectus-FY2627.md | High |
| Budget Research Iterations 1–3 | R-02 Knowledge/Research/Budget-Research/ | Medium |
| Executive Summary (GovOS Charter) | R-00 Constitution/Volume-00/GovOS-Executive-Summary.md | Medium |
| Volumes I–V drafts | R-00 Constitution/Volume-I/ through Volume-V/ | Medium |
| AI Handover Manual (Appendix B) | R-04 AI/Memory/AI-Handover-Manual.md | Medium |

### 6.3 New Content (To Be Produced)

| Content | Target Location | Producer | Priority |
|---|---|---|---|
| CANON-001 v0.2 (8 gap remediations) | R-00 Constitution/CANON/ | ChatGPT + Antigravity | High |
| Phase 1 Implementation Plan (this document) | R-03 Operations/SOP/ | z.ai | High |
| Budget FY2026-27 Structured Data | R-02 Knowledge/ + Scripts/ | z.ai | High |
| Dataview Dashboard | 00-Inbox/Dashboard.md | Founder | Medium |
| Review Templates | Templates/Review-Template.md | z.ai | Medium |
| Obsidian Setup Validation Script | Scripts/validate-vault.py | z.ai | Medium |

---

## 7. CANON-001 Remediation Plan

### 7.1 Summary of Approved Gaps

| Gap | Description | Resolution | CANON-001 Chapter |
|---|---|---|---|
| GAP-1 | COID mutability — version/status in identifier | Split into COID_BASE (immutable) + COID_VERSIONED (artifact) | Ch 5 |
| GAP-2 | Metadata/graph data duplication | Remove relationships from node metadata; store only in edges | Ch 8, 11 |
| GAP-3 | Missing ADR-0002 (Obsidian) in repository architecture | Specify Markdown-Native Vaults for R-01, R-02 | Ch 9 |
| GAP-4 | API RPC anti-pattern | Enforce RESTful resource architecture | Ch 17 |
| GAP-5 | JSON schema bloat (history in objects) | Move history to separate append-only audit log | Ch 24 |
| GAP-6 | ADR-0003 violation (data flow direction) | Reverse to JSON → Markdown → Git | Ch 22 |
| GAP-7 | Roadmap ignores MVP scope | Insert Strategic Prospectus MVP into Phase 2 | Ch 28 |
| GAP-8 | Non-executable YAML workflow profiles | Add execution_agent/script_path/api_endpoint per step | Ch 25 |

### 7.2 Remediation Approach

**For ChatGPT (when producing CANON-001 v0.2):**

1. Read CANON-001 v0.1 from vault
2. Read both Antigravity Review Cycles 01 and 02 from `R-03 Operations/QA/Reviews/`
3. Address each gap systematically
4. Produce revised sections
5. Update version to v0.2
6. Submit for Antigravity review

**For the Founder:**

1. Export CANON-001 v0.1 from ChatGPT project to `G:\SCSIC\R-00 Constitution\CANON\CANON-001.md`
2. Export both review cycles to `R-03 Operations/QA/Reviews/`
3. Provide to ChatGPT via Copilot with integration instruction
4. Review v0.2 output before approval

---

## 8. Phase Gate Criteria

### 8.1 Phase 1 → Phase 2 Transition Requirements

Phase 1 is complete when ALL of the following are satisfied:

| # | Criterion | Verification Method |
|---|---|---|
| 1 | All 10 plugins installed and operational | Manual verification |
| 2 | Git remote repository connected and syncing | `git log` shows remote commits |
| 3 | Local REST API accessible and authenticated | Antigravity test connection |
| 4 | Copilot connected to ChatGPT API | Test query produces response in vault |
| 5 | Volume 0 in vault with complete YAML front matter | Dataview query returns result |
| 6 | CANON-001 v0.2 approved (all 8 gaps remediated) | Antigravity review: PASS |
| 7 | At least one complete AI review cycle executed | Review document exists in vault |
| 8 | Dataview dashboard operational with live data | Dashboard queries return results |
| 9 | Strategic Prospectus in vault | File exists in R-05 Products/ |
| 10 | Budget FY2026-27 structured data in vault | JSON/CSV files in R-02 Knowledge/ |

### 8.2 Phase 2 Preview

Upon Phase 1 completion, Phase 2 will deliver:

- Budget/Tariff data fully extracted into BNIPIP-compatible databases
- Obsidian semantic graph validated with real BNIPIP data (ADR-0007)
- n8n automation workflows for review pipelines
- First commercial MVP (Strategic Prospectus + Intelligence Database POC)
- Additional CANON specifications (002-004)

---

## 9. Risk Register (Phase 1 Specific)

| Risk | Probability | Impact | Mitigation |
|---|---|---|---|
| Local REST API incompatibility with Antigravity | Medium | High | Test connection early; fallback to manual file export |
| Context fragmentation across AI platforms | High | Critical | Strict Context Transfer SOP; AI Handover Manual in vault |
| Git merge conflicts between AI platforms | Medium | Medium | Branch-per-AI-platform strategy; Founder resolves conflicts |
| Obsidian plugin breaking changes | Low | Medium | Pin plugin versions; test before updating |
| Founder time bottleneck (manual steps) | High | High | Automate incrementally; prioritise QuickAdd macros and scripts |

---

## 10. Automation Backlog (Phase 1)

| ID | Manual Task | Automation Candidate | Priority | Phase |
|---|---|---|---|---|
| AUTO-001 | YAML front matter validation | Python validation script | High | 1 |
| AUTO-002 | COID format validation | Dataview query + Linter rule | High | 1 |
| AUTO-003 | New workstream folder scaffolding | QuickAdd macro | Medium | 1 |
| AUTO-004 | Review status tracking | Dataview dashboard | Medium | 1 |
| AUTO-005 | Evidence gap surfacing | Dataview query | High | 1 |
| AUTO-006 | Git commit message linting | Git hook script | Low | 2 |
| AUTO-007 | AI review trigger | n8n workflow | Medium | 2 |
| AUTO-008 | Budget data auto-ingestion | Python + n8n | Medium | 2 |
| AUTO-009 | Constitutional compliance scanning | Python script | Low | 2 |
| AUTO-010 | Cross-platform context transfer | API orchestration | Low | 3 |

---

## 11. Next Immediate Actions

| # | Action | Owner | Dependency |
|---|---|---|---|
| 1 | Install all 10 Obsidian plugins | Founder | None |
| 2 | Configure Git plugin + remote repository | Founder | Plugin installed |
| 3 | Configure Local REST API + generate API key | Founder | Plugin installed |
| 4 | Test Antigravity connection to vault | Antigravity + Founder | API configured |
| 5 | Configure Copilot + ChatGPT API key | Founder | Plugin installed |
| 6 | Configure Templater folder mappings | Founder | Plugin installed |
| 7 | Build Dataview dashboard in 00-Inbox/Dashboard.md | Founder | Dataview installed |
| 8 | Configure QuickAdd macros | Founder | Plugin installed |
| 9 | Export CANON-001 + reviews from ChatGPT to vault | Founder | Steps 1-5 |
| 10 | Validate vault with AUTO-001 script | z.ai | Step 9 |

---

*End of Phase 1 Implementation Plan v1.0*
*Constitutional Authority: Volume 0 (Supreme)*
*Operating Specification: CANON-001 v0.1*
*Programme Baseline: PB-001*
*Next Review: Upon Phase 1 gate completion*