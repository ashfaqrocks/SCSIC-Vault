---
coid_base: GOV-DOC-STD
coid_versioned: GOV-DOC-STD-v0.1
title: SCSIC Document Standards
status: draft
owner_role: Chief Governance Officer
produced_by: z.ai
reviewed_by: ChatGPT (pending)
approved_by: Founder (pending)
repository: R-00 Constitution
artefact_type: Governance Standard
version: 0.1
created_date: 2026-07-07
modified_date: 2026-07-07
evidence_classification: SR
constitutional_references:
  - ADR-0003 (JSON as Canonical Data)
  - ADR-0007 (Vendor Independence)
  - ADR-0008 (Knowledge as Code)
  - CD-10 (Enterprise Asset — CANON-002 direction)
  - GOV-REP-SPEC-v0.1 (Repository Specifications)
dependencies:
  - CAN-002-v0.1 (Enterprise Asset Specification, pending)
supersedes: null
superseded_by: null
---

# SCSIC Document Standards v0.1

## 1. Purpose

This standard defines the mandatory formatting, identification, classification, and lifecycle rules for all artefacts produced within SCSIC. It applies to all AI entities, the Founder, and any future contributors.

Every artefact in SCSIC is a **Digital Constitutional Asset** (formalised in CANON-002). This standard specifies the metadata, structure, and quality requirements that make every artefact a compliant Enterprise Asset.

---

## 2. Canonical Formats

### 2.1 Format Hierarchy (ADR-0003, ADR-0008)

| Layer | Format | Purpose |
|---|---|---|
| Human Authoring | Markdown (.md) | All narrative, procedural, and specification content |
| Machine Configuration | YAML (.yaml) | Configuration, workflow definitions, front matter |
| Machine Data | JSON (.json) | Structured data, datasets, API payloads, schemas |
| Tabular Data | CSV (.csv) | Tabular data for human review and spreadsheet use |
| Visual | Mermaid / Excalidraw (.md embedded) | Diagrams, architecture views, flowcharts |

All formats are plain text. No binary document formats (DOCX, PDF, XLSX) are constitutional artefacts. They may be produced as *exports* for stakeholder delivery, but the canonical version is always text.

### 2.2 Encoding

- UTF-8 for all files.
- Line endings: LF (Unix-style).
- Indentation: 2 spaces (YAML), 4 spaces (Markdown code blocks), tabs prohibited.

---

## 3. COID System

### 3.1 COID Structure (Finding #1 — Approved Remediation)

Every artefact has two identifiers:

| Identifier | Name | Mutability | Example |
|---|---|---|---|
| COID_BASE | Enterprise Identity | **Immutable. Never changes.** | `VOL-000` |
| COID_VERSIONED | Artefact Identity | **Immutable per version. New version = new COID_VERSIONED.** | `VOL-000-v1.0` |

Status is metadata, not embedded in the identifier.

### 3.2 COID_BASE Format

```
[REPOSITORY-PREFIX]-[TYPE-CODE]-[SEQUENCE]
```

| Component | Description | Examples |
|---|---|---|
| REPOSITORY-PREFIX | Two or three letters from the repository prefix | `CON`, `EA`, `KNW`, `OPS`, `AI`, `PRD`, `GOV` |
| TYPE-CODE | Two or three letters identifying the artefact type | `VOL`, `CAN`, `ADR`, `CPR`, `FD` |
| SEQUENCE | Zero-padded three-digit number | `001`, `002`, `010` |

### 3.3 COID_BASE Prefix Assignments by Repository

**R-00 Constitution:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `VOL` | Volume | `VOL-XXX` | `VOL-000`, `VOL-001` |
| `CAN` | CANON | `CAN-XXX` | `CAN-001`, `CAN-002` |
| `ADR` | Architecture Decision Record | `ADR-XXXX` | `ADR-0001`, `ADR-0015` |
| `CPR` | Constitutional Principle | `CPR-XXX` | `CPR-001` |
| `FD` | Founder Directive | `FD-XXXX` | `FD-0001` |

**R-01 Enterprise Architecture:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `EA-MM` | Enterprise Meta-Model | `EA-MM-XXX` | `EA-MM-001` |
| `EA-OC` | Object Catalogue | `EA-OC-XXX` | `EA-OC-001` |
| `EA-ONT` | Enterprise Ontology | `EA-ONT-XXX` | `EA-ONT-001` |
| `EA-RA` | Reference Architecture | `EA-RA-XXX` | `EA-RA-001` |
| `EA-CAP` | Capability Model | `EA-CAP-XXX` | `EA-CAP-001` |

**R-02 Knowledge:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `KNW-RES` | Research Document | `KNW-RES-XXX` | `KNW-RES-001` |
| `KNW-INT` | Intelligence Product | `KNW-INT-XXX` | `KNW-INT-001` |
| `KNW-DAT` | Dataset | `KNW-DAT-XXX` | `KNW-DAT-001` |
| `KNW-EVD` | Evidence Item | `KNW-EVD-XXX` | `KNW-EVD-001` |
| `KNW-MIN` | Ministry Profile | `KNW-MIN-XXX` | `KNW-MIN-001` |
| `KNW-ORG` | Organisation Profile | `KNW-ORG-XXX` | `KNW-ORG-001` |
| `KNW-SRC` | Source Document | `KNW-SRC-XXX` | `KNW-SRC-001` |

**R-03 Operations:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `OPS-SOP` | Standard Operating Procedure | `OPS-SOP-XXX` | `OPS-SOP-001` |
| `OPS-PB` | Playbook | `OPS-PB-XXX` | `OPS-PB-001` |
| `OPS-WF` | Workflow Definition | `OPS-WF-XXX` | `OPS-WF-001` |
| `OPS-RB` | Runbook | `OPS-RB-XXX` | `OPS-RB-001` |
| `OPS-TPL` | Template | `OPS-TPL-XXX` | `OPS-TPL-001` |
| `OPS-BKL` | Backlog | `OPS-BKL-XXX` | `OPS-BKL-001` |

**R-04 AI:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `AI-OM` | AI Operating Model | `AI-OM-XXX` | `AI-OM-001` |
| `AI-PRM` | Prompt Specification | `AI-PRM-XXX` | `AI-PRM-001` |
| `AI-GOV` | AI Governance Policy | `AI-GOV-XXX` | `AI-GOV-001` |
| `AI-INT` | Integration Specification | `AI-INT-XXX` | `AI-INT-001` |

**R-05 Products:**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `PRD-SPC` | Product Specification | `PRD-SPC-XXX` | `PRD-SPC-001` |
| `PRD-RDM` | Product Roadmap | `PRD-RDM-XXX` | `PRD-RDM-001` |
| `PRD-US` | User Story | `PRD-US-XXX` | `PRD-US-001` |
| `PRD-DMO` | Demo / Showcase | `PRD-DMO-XXX` | `PRD-DMO-001` |

**Governance Artefacts (cross-repository):**

| Type Code | Artefact Type | Pattern | Example |
|---|---|---|---|
| `GOV-REP-SPEC` | Repository Specification | `GOV-REP-SPEC` | `GOV-REP-SPEC-v0.1` |
| `GOV-DOC-STD` | Document Standard | `GOV-DOC-STD` | `GOV-DOC-STD-v0.1` |
| `GOV-REV-STD` | Review Standard | `GOV-REV-STD` | `GOV-REV-STD-v0.1` |
| `GOV-ARB` | ARB Charter | `GOV-ARB` | `GOV-ARB-v0.1` |
| `GOV-CCP` | Constitutional Change Process | `GOV-CCP` | `GOV-CCP-v0.1` |
| `GOV-GOV` | Governance Framework | `GOV-GOV` | `GOV-GOV-v0.1` |
| `GOV-QA` | QA Framework | `GOV-QA` | `GOV-QA-v0.1` |
| `GOV-CMP` | Compliance Framework | `GOV-CMP` | `GOV-CMP-v0.1` |

### 3.4 Version Numbering

```
COID_VERSIONED = COID_BASE + "-v" + MAJOR "." + MINOR
```

| Component | Increment When | Example |
|---|---|---|
| MAJOR | Material change to scope, structure, or constitutional effect | v0.1 → v1.0 |
| MINOR | Corrections, clarifications, additions that do not change scope | v1.0 → v1.1 |

**Initial versions start at 0.1** (CD-15: progressive elaboration, minimum scope).

### 3.5 COID Assignment Rules

1. The Chief Governance Officer maintains the COID register.
2. COID_BASE is assigned at first creation and never reused.
3. COID_VERSIONED is assigned at each version increment.
4. No two artefacts may share the same COID_BASE or COID_VERSIONED.
5. COID assignment requests are made to the CGO via the backlog.

---

## 4. Mandatory YAML Front Matter

### 4.1 Universal Metadata Schema

Every SCSIC artefact (Markdown, JSON, YAML) must include the following metadata. For Markdown files, this is the YAML front matter block at the top of the file. For JSON files, these are top-level keys in the JSON object.

```yaml
---
# === Identification ===
coid_base: [COID_BASE]
coid_versioned: [COID_VERSIONED]
title: [Artefact title]
status: [draft | review | approved | current | deprecated]
owner_role: [Constitutional role name]
produced_by: [Entity that produced this version]
reviewed_by: [Entity that reviewed this version, or "pending"]
approved_by: [Entity that approved this version, or "pending"]

# === Classification ===
repository: [R-00 | R-01 | R-02 | R-03 | R-04 | R-05]
artefact_type: [Type from COID prefix table]
version: [MAJOR.MINOR]

# === Dates ===
created_date: [YYYY-MM-DD, date of COID_VERSIONED creation]
modified_date: [YYYY-MM-DD, date of last modification to this version]

# === Evidence ===
evidence_classification: [VF | AF | SH | SR | EG | CW]

# === Relationships ===
constitutional_references:
  - [COID_BASE of referenced artefacts]
dependencies:
  - [COID_VERSIONED of artefacts this depends on]
supersedes: [COID_VERSIONED if this replaces something, else null]
superseded_by: [COID_VERSIONED if this has been replaced, else null]
---
```

### 4.2 Conditional Metadata (add when applicable)

```yaml
# === Review (for artefacts under review) ===
review_verdict: [PASS | CONDITIONAL PASS | FAIL]
review_artefact: [COID_VERSIONED of the review artefact]
gap_register: [COID_VERSIONED of the gap register, if applicable]

# === ADR-specific ===
decision: [One-sentence statement of the decision]
context: [Why the decision was needed]
alternatives_considered:
  - [Alternative 1]
  - [Alternative 2]
consequences: [Impact of this decision]

# === Knowledge-specific ===
source_documents:
  - [COID_BASE of source material]
evidence_gaps:
  - [EG-XXX identifier and description]

# === Intelligence-specific ===
intelligence_type: [investment_brief | risk_analysis | opportunity_assessment | sector_analysis]
geographic_scope: [Bangladesh | South Asia | Global]
time_period: [FY2026-27 | Q1-2026 | etc.]

# === Product-specific ===
product_name: [BNIPIP | future product name]
release: [MVP | v1.0 | etc.]
acceptance_criteria:
  - [Criterion 1]
  - [Criterion 2]
```

### 4.3 Evidence Classification Tags

Every factual assertion within an artefact body should carry one or more evidence tags:

| Tag | Name | Definition | Usage |
|---|---|---|---|
| **VF** | Verified Fact | Cross-referenced to a primary source with COID | `"The FY2026-27 total budget is Tk. 9.38 lakh crore [VF: KNW-SRC-001]"` |
| **AF** | Authoritative Figure | From an official government or DFI publication | `"ADP allocation is Tk. 3 lakh crore [AF: Budget Speech FY2026-27]"` |
| **SH** | Stakeholder Hearing | Directly from a stakeholder | `"The ministry prioritises digital transformation [SH: Ministry of ICT meeting, 2026-06]"` |
| **SR** | Synthesised Reasoning | Analyst inference from multiple sources | `"PPP opportunities in health are expanding, driven by 95.6% budget increase and 6 identified PPP structures [SR: KNW-DAT-001, KNW-DAT-008]"` |
| **EG** | Evidence Gap | Identified but not yet verified | `"State-owned enterprise allocations require further research [EG-001]"` |
| **CW** | Common Wisdom | Widely accepted but not formally verified | `"Bangladesh's infrastructure investment needs exceed current ADP capacity [CW]"` |

### 4.4 Evidence Tag Format in Text

Within Markdown body text, evidence tags appear as inline references:

```markdown
The total budget allocation for FY2026-27 is Tk. 9.38 lakh crore [VF: KNW-SRC-001, Table 1].
```

For multiple evidence sources:

```markdown
Health sector PPP opportunities are expanding [SR: KNW-DAT-001, KNW-DAT-008].
```

---

## 5. File Naming Convention

### 5.1 Markdown Files

```
[COID_VERSIONED]-[Short-Title-KEBAB-CASE].md
```

Examples:
- `VOL-000-v1.0-Constitutional-Charter.md`
- `CAN-001-v2.0-Constitutional-Operating-Specification.md`
- `ADR-0002-v1.0-Obsidian-as-Knowledge-Graph.md`
- `KNW-DAT-001-v0.1-FY2026-27-Macro-Fiscal.md`

### 5.2 JSON Files

```
[COID_VERSIONED]-[Short-Title-KEBAB-CASE].json
```

Examples:
- `KNW-DAT-001-v0.1-FY2026-27-Macro-Fiscal.json`
- `KNW-DAT-002-v0.1-FY2026-27-Ministry-Allocations.json`

### 5.3 CSV Files

```
[COID_VERSIONED]-[Short-Title-KEBAB-CASE].csv
```

### 5.4 Template Files

Templates follow the same convention but include `template` in the name:

```
OPS-TPL-001-v1.0-template-CANON.md
OPS-TPL-002-v1.0-template-ADR.md
```

### 5.5 Rules

- No spaces in filenames. Use hyphens.
- No special characters except hyphens.
- Maximum filename length: 120 characters (excluding extension).
- The COID_VERSIONED must be the first element of the filename.

---

## 6. Markdown Structure Standards

### 6.1 Heading Hierarchy

| Level | Usage | Example |
|---|---|---|
| `#` (H1) | Document title (one per document) | `# SCSIC Enterprise Repository Specifications v0.1` |
| `##` (H2) | Major sections | `## 3. R-00 — Constitution Repository` |
| `###` (H3) | Subsections | `### 3.1 Purpose` |
| `####` (H4) | Detail within subsections | `#### 3.1.1 Scope` |

Do not skip heading levels (e.g., H1 → H3).

### 6.2 Lists

- Use `-` for unordered lists.
- Use `1.` for ordered lists where sequence matters.
- Do not nest more than 3 levels deep.
- Each list item should be a single sentence or phrase. If elaboration is needed, use a paragraph after the item, not a nested list.

### 6.3 Tables

- Use for structured comparisons, inventories, and matrices.
- Always include a header row.
- Keep tables readable — if a table exceeds 8 columns or 20 rows, consider splitting or using a list format.

### 6.4 Code Blocks

- Use triple backticks with language identifier.
- For YAML front matter, do not use code blocks — it is native YAML.
- For examples and schemas, use code blocks.

### 6.5 Cross-References

- Use COID_BASE for intra-repository and cross-repository references.
- Format: `[COID_BASE]` in text, with full COID_VERSIONED in YAML metadata.
- Do not use Obsidian wiki-links `[[]]` for constitutional references — they are implementation-specific. Use plain text COID references that are implementation-agnostic.

---

## 7. JSON Data Standards

### 7.1 Schema Requirements

- All JSON files must include the universal metadata keys (coid_base, coid_versioned, title, etc.) as top-level keys.
- Data content is placed under a `data` key.
- All keys use snake_case.
- All values are strongly typed (no mixed arrays of strings and objects).

### 7.2 Example JSON Structure

```json
{
  "coid_base": "KNW-DAT-001",
  "coid_versioned": "KNW-DAT-001-v0.1",
  "title": "FY2026-27 Macro Fiscal Data",
  "status": "current",
  "repository": "R-02",
  "artefact_type": "Dataset",
  "version": "0.1",
  "created_date": "2026-07-07",
  "modified_date": "2026-07-07",
  "evidence_classification": "AF",
  "source_documents": ["KNW-SRC-001"],
  "data": {
    "total_budget_tk_crore": 938000,
    "adp_tk_crore": 300000,
    "fiscal_deficit_percent": 3.6,
    "source": "Budget Speech FY2026-27"
  }
}
```

### 7.3 CSV Standards

- First row is always the header.
- All values are strings. Numeric formatting is consistent (no mixed formats).
- Include a `source` column referencing the COID_BASE of the source document.
- Include an `evidence_classification` column.

---

## 8. Quality Checklist

Every artefact must pass this checklist before being submitted for review:

- [ ] COID_BASE and COID_VERSIONED are present and correctly formatted
- [ ] YAML front matter contains all mandatory metadata fields
- [ ] Status is set correctly (draft, review, approved, current, deprecated)
- [ ] Owner role is a defined constitutional role (not a product name)
- [ ] Evidence classification is applied to all factual assertions
- [ ] Constitutional references use COID_BASE (not COID_VERSIONED)
- [ ] Filename follows the naming convention
- [ ] No specific software products are referenced as constitutional requirements
- [ ] Heading hierarchy is correct (no skipped levels)
- [ ] Cross-references are implementation-agnostic
- [ ] File is UTF-8 encoded with LF line endings
- [ ] Artefact is located in the correct repository directory

---

## 9. Version History Block

Every artefact must include a Version History section at the end of the document body (before any appendix):

```markdown
## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial specification. |
```

This section is append-only. Each new version adds a row. Previous rows are never modified.

---

## 10. Open Items for Future Versions

- **v0.2:** Define automated front matter validation script (Chief Engineering Officer deliverable).
- **v0.2:** Add Mermaid diagram standards (layout conventions, colour schemes).
- **v0.2:** Define export formats for stakeholder delivery (PDF, DOCX export rules).
- **v1.0:** Align with CANON-002 (Enterprise Asset Specification) once produced.
- **v1.0:** Define automated compliance checking against this standard.

---

## Version History

| Version | Date | Author | Changes |
|---|---|---|---|
| 0.1 | 2026-07-07 | z.ai | Initial standard. Defines canonical formats, COID system, mandatory YAML front matter, evidence classification, file naming, Markdown structure, JSON/CSV standards, quality checklist. |