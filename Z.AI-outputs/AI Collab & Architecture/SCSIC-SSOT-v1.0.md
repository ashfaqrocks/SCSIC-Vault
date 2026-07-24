# SCSIC/BNIPIP — Single Source of Truth (SSOT)
## Upload this file to: ChatGPT → Project → Knowledge (as a project reference document)
## Classification: OPERATIONAL — Programme Reference Document
## COID: OPS-SSOT-v1.0 | Last Updated: 2026-07-24

---

## SECTION 1 — PROGRAMME IDENTITY

**Parent Institution:** Saad Capital Strategic Intelligence Centre (SCSIC)
**Flagship Product:** Bangladesh National Investment & Project Intelligence Platform (BNIPIP)
**Product Tagline:** "Bangladesh's Investment Intelligence Platform"
**Product URL:** [To be deployed via Cloudflare Tunnel]
**Operating Model:** Hybrid Equal — Three AI Agent Streams + Human Founder
**Founder:** Saad (human, sole decision authority)

---

## SECTION 2 — EXECUTIVE STRUCTURE

| Role | Agent | Stream | Responsibility |
|------|-------|--------|-----------------|
| Founder | Saad (human) | — | Final authority, investor presentations, strategic direction |
| CEA | ChatGPT | Architecture | Product specifications, marketing content, architectural guidance |
| CGO | z.ai | Governance | Quality review, compliance, programme context, feedback |
| CEngO | DeepSeek/Codex | Engineering | Platform build, deployment, data integration, automation |

**Decision Authority:**
- Product content and copy: ChatGPT produces → Founder approves
- Technical implementation: DeepSeek builds → Founder approves
- Governance and quality: z.ai reviews → Founder arbitrates
- Scope changes: Founder (sole authority)
- Constitutional changes: Founder + ARB (per GOV-CCP-v0.1)

---

## SECTION 3 — CURRENT PROGRAMME MODE

**Mode:** Accelerated Delivery Mode (FD-0001 — Founder Directive)
**Sprint cadence:** 48-hour cycles
**Primary objective:** Investor-grade BNIPIP showcase for marketing, investor demos, and government engagement
**Paused:** All constitutional engineering, governance expansion, enterprise architecture artefacts
**Active:** Product content production, marketing materials, showcase website build

---

## SECTION 4 — COMPLETE ARTEFACT INVENTORY

### 4A. Governance Artefacts (by z.ai — ALL COMPLETE, PASS REVIEWED)

| COID | Title | Status | Description |
|------|-------|--------|-------------|
| GOV-REP-SPEC-v0.1 | Repository Specifications | Complete | Defines R-00 through R-05 repository structure, folder mappings, permissions |
| GOV-DOC-STD-v0.1 | Document Standards | Complete | COID prefix table, YAML front matter requirements, format standards |
| GOV-ARB-v0.1 | ARB Charter | Complete | Architectural Review Board composition, jurisdiction, verdict types |
| GOV-CCP-v0.1 | Constitutional Change Process | Complete | 4-tier change process, CR format, emergency provisions |
| GOV-REV-STD-v0.1 | Review Standards | Complete | Review pipeline, verdict criteria, maximum 3 review cycles |
| GOV-GOV-v0.1 | Governance Framework | Complete | Three-stream model, sync protocol, accelerated delivery mode |
| GOV-QA-v0.1 | Quality Assurance Framework | Complete (stub) | Defers automation QA to v0.2 |
| GOV-CMP-v0.1 | Compliance Framework | Complete (stub) | Defers external compliance to v0.2 |

**Review:** REV-001-v1.0 (Governance Baseline Review) — Verdict: **PASS**

### 4B. Platform Engineering Artefacts (by DeepSeek/Codex)

| COID | Title | Status |
|------|-------|--------|
| OPS-IDX-001-v0.1 | Vault Operating Index | Complete |
| OPS-DEC-001-v1.0 | Docker Platform Decision | Complete |
| OPS-DEC-002-v1.0 | n8n Automation Decision | Complete |
| OPS-DEC-003-v1.0 | AnythingLLM Knowledge Base Decision | Complete |
| OPS-DEC-004-v1.0 | Cloudflare Tunnel Decision | Complete |
| OPS-BKL-001-v0.1 | Programme Backlog | Complete |
| OPS-DSH-001-v0.1 | Foundation Status Dashboard | Complete |

### 4C. Knowledge & Product Artefacts

| COID | Title | Status |
|------|-------|--------|
| KNW-INT-001-v0.1 | BNIPIP Budget Intelligence Index FY2026-27 | Complete |
| PRD-DMO-001-v0.1 | BNIPIP Budget Intelligence Demo PRD | Complete |
| PRD-SPC-001-v0.1 | BNIPIP Showcase Product Specification | Parts 1-3 complete (adequate for engineering) |

### 4D. Pending ChatGPT Deliverables (NOT YET STARTED — ALL PAUSED)

| Artefact | Status |
|----------|--------|
| Enterprise Constitution v0.1 | PAUSED per Founder directive |
| CANON-001 v2.0 | PAUSED |
| CANON-002 v0.1 (Enterprise Asset Specification) | PAUSED |
| Enterprise Meta-Model v0.1 | PAUSED |
| Enterprise Object Catalogue v0.1 | PAUSED |

---

## SECTION 5 — TECHNICAL PLATFORM STATE

| Component | Technology | Status | Notes |
|-----------|------------|--------|-------|
| AI Gateway | LiteLLM | Running | Docker container |
| Workflow Automation | n8n | Running | Docker container, vault sync workflows active |
| Knowledge Base | AnythingLLM | Running | Docker container |
| Version Control | GitHub | Active | Code and configuration |
| External Access | Cloudflare Tunnel | Active | Public URL for demonstrations |
| Data Sync | n8n → rsync | Working | Mirrors vault content to Docker volumes |
| Source of Truth | Obsidian Vault (G:\SCSIC\) | Operational | Hybrid AI + human shared access |

**Engineering constraints for showcase:**
- Use existing JSON/CSV data files as primary data source
- No new database for showcase MVP
- Open-source web framework (Next.js recommended)
- Cloudflare Tunnel for external access
- Read-only demonstration layer over knowledge assets

---

## SECTION 6 — DATA ASSETS AVAILABLE FOR SHOWCASE

### Bangladesh FY2026-27 Budget Intelligence
- National Budget: ~BDT 7.97 trillion (~$67 billion equivalent)
- ADP Allocation: ~BDT 2.78 trillion
- Revenue and expenditure breakdowns
- Sector allocation data
- Ministry-level allocations
- Tax measures and customs tariff intelligence
- Priority programmes and flagship initiatives

### Priority Sectors
Transport, Energy, ICT, Agriculture, Health, Water, Manufacturing

### Flagship Projects (examples)
- Dhaka Metro Rail
- Matarbari Power Plant
- Padma Bridge Rail Link
- Rooppur Nuclear Power Plant
- Bangabandhu Tunnel (Karnaphuli)

### Active Development Finance Institutions
World Bank, Asian Development Bank (ADB), AIIB, JICA, Islamic Development Bank (IsDB)

### PPP Pipeline
Multiple mega-projects in transport, energy, ports, and economic zones

### Macro Indicators
- GDP: ~$450 billion (FY2025)
- Population: ~170 million
- Growth rate: ~6-7%

---

## SECTION 7 — BNIPIP PRODUCT STRUCTURE (from PRD-SPC-001)

### Seven Intelligence Modules
1. **National Intelligence Dashboard** — Macro overview, KPI cards, investment landscape snapshot
2. **Budget Intelligence** — FY2026-27 exploration, sector/ministry allocations, revenue analysis, tax measures
3. **Ministry Intelligence** — Individual ministry profiles with budget, projects, PPP, DFI, investment potential
4. **Project Intelligence** — Interactive project explorer with filters (sector, district, status, investment, PPP, funding)
5. **PPP Intelligence** — Dedicated PPP dashboard showing pipeline, status, investment value, tender stage
6. **DFI Intelligence** — Development partner profiles: projects, funding, priority sectors, co-financing
7. **AI Intelligence Assistant** — Natural language search returning charts, links, project cards, source references

### Navigation Structure
Home → Dashboard → Budget → Ministries → Projects → PPP → DFIs → Reports → AI Search → About

### Platform Layers
- **Executive Layer:** Dashboard, KPI cards, alerts, national indicators
- **Intelligence Layer:** Ministry, budget, project, PPP, sector, DFI intelligence
- **Evidence Layer:** Source documents, budget references, policy references, downloadable datasets

### Design References
Bloomberg Terminal, PitchBook, CB Insights, Palantir Foundry, World Bank Data Portal
Design personality: Professional, Minimal, Modern, Data-centric

---

## SECTION 8 — REPOSITORY STRUCTURE

| Repository | Prefix | Purpose |
|------------|--------|---------|
| R-00 Constitution | CON-* | Enterprise constitution, charter, principles |
| R-01 Architecture | ARC-* | System architecture, decisions (ADRs) |
| R-02 Knowledge | KNW-* | Domain intelligence, budget data, sector analysis |
| R-03 Operations | OPS-* | Platform decisions, backlog, dashboards, processes |
| R-04 AI | AID-* | AI model configurations, prompt libraries |
| R-05 Products | PRD-* | Product specifications, demos, marketing materials |

### Approved COID Prefixes
GOV, KNW, OPS, PRD, REV, ARC, CON, CAN, FDR

### Non-Standard Prefixes (Backlogged — Do Not Use)
FGR-*, BNIPIP-DAT-DS-*

---

## SECTION 9 — BACKLOG (Non-Showcase — Deferred)

| Item | Owner | Priority |
|------|-------|----------|
| Enterprise Constitution v0.1 | ChatGPT | PAUSED |
| CANON-001 v2.0 | ChatGPT | PAUSED |
| CANON-002 v0.1 | ChatGPT | PAUSED |
| Enterprise Meta-Model v0.1 | ChatGPT | PAUSED |
| Enterprise Object Catalogue v0.1 | ChatGPT | PAUSED |
| COID prefix reconciliation | z.ai | LOW |
| REV-001 metadata fix | z.ai | LOW |
| n8n workflow export/versioning | DeepSeek | LOW |
| Email alerts on sync failure | DeepSeek | LOW |
| Split ministry profiles into individual COIDs | z.ai | LOW |

---

## SECTION 10 — SHOWCASE READINESS DEFINITION

The showcase is "ready" when ALL of the following exist:

1. A working marketing website (landing page + content pages) accessible via Cloudflare Tunnel
2. An investor pitch deck (10-12 slides) with real Bangladesh data
3. A demo script for a 10-15 minute investor walkthrough
4. The platform displaying real FY2026-27 budget intelligence (not placeholder data)
5. Interactive visualizations (charts, maps, tables) responding to user interaction
6. AI search answering natural language questions about Bangladesh investment
7. Executive-level visual design (Bloomberg/PitchBook standard, not academic)

---

*End of SSOT Document — OPS-SSOT-v1.0*
