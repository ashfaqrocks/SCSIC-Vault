# SCSIC/BNIPIP Programme — Context Handover for New Agent Window

**Generated:** 2026-07-24  
**Produced by:** z.ai (CGO) — Governance & Strategy Stream  
**Classification:** OPERATIONAL — Programme Context Transfer  
**COID:** OPS-CTX-TRANSFER-v1.0  

---

## 0. WHY THIS HANDOVER EXISTS

The previous ChatGPT window has reached approximately 70-80% context capacity. It has consumed this context primarily on **specification writing** rather than **deliverable production**. This document provides the complete, accurate programme state so the new window can **immediately begin producing actual deliverables** without repeating the specification spiral.

**CRITICAL DIRECTIVE:** The new window must NOT continue writing specifications. It must produce actual content assets: website copy, pitch deck content, demo scripts, and marketing materials.

---

## 1. PROGRAMME IDENTITY

| Field | Value |
|-------|-------|
| **Parent Institution** | Saad Capital Strategic Intelligence Centre (SCSIC) |
| **Flagship Product** | Bangladesh National Investment & Project Intelligence Platform (BNIPIP) |
| **Product Tagline** | "Bangladesh's Investment Intelligence Platform" |
| **Operating Model** | Hybrid Equal — Three AI Agent Streams + Human Founder |
| **Founder** | Saad (human, final authority on all decisions) |
| **Current Mode** | Accelerated Delivery Mode (FD-0001) — 48-hour sprints |
| **Primary Objective** | Investor-grade BNIPIP showcase for marketing, investor demos, government engagement |

---

## 2. THREE-STREAM OPERATING MODEL

| Stream | Agent | Role | Current Status |
|--------|-------|------|----------------|
| **Architecture** | ChatGPT | Chief Enterprise Architect (CEA) | Producing PRD-SPC-001 (spec spiral — needs correction) |
| **Governance** | z.ai | Chief Governance Officer (CGO) | Reviewing, producing feedback, managing programme context |
| **Engineering** | DeepSeek/Codex | Chief Engineering Officer (CEngO) | Platform built (Docker/n8n/AnythingLLM), ready for web layer |

**Executive Model:** Founder → CEA (Architecture) + CGO (Governance) + CEngO (Engineering)

---

## 3. WHAT HAS ACTUALLY BEEN BUILT (Ground Truth)

### 3A. Governance Baseline (9 artefacts — COMPLETE, by z.ai)
All stored in Obsidian vault at `G:\SCSIC\`

| COID | Title | Status |
|------|-------|--------|
| GOV-REP-SPEC-v0.1 | Repository Specifications (R-00 to R-05) | Complete |
| GOV-DOC-STD-v0.1 | Document Standards (COID, YAML, formats) | Complete |
| GOV-ARB-v0.1 | Architectural Review Board Charter | Complete |
| GOV-CCP-v0.1 | Constitutional Change Process | Complete |
| GOV-REV-STD-v0.1 | Review Standards (pipeline, verdict criteria) | Complete |
| GOV-GOV-v0.1 | Governance Framework (3-stream model, sync) | Complete |
| GOV-QA-v0.1 | Quality Assurance Framework (stub) | Complete |
| GOV-CMP-v0.1 | Compliance Framework (stub) | Complete |

**Review Status:** REV-001-v1.0 — Governance Baseline Review: **PASS**

### 3B. Platform Engineering (by DeepSeek/Codex — OPERATIONAL)

| Component | Technology | Status |
|-----------|------------|--------|
| AI Gateway | LiteLLM (Docker) | Running |
| Workflow Automation | n8n (Docker) | Running, vault sync active |
| Knowledge Base | AnythingLLM (Docker) | Running |
| Version Control | GitHub | Active |
| External Access | Cloudflare Tunnel | Active |
| Data Sync | n8n → rsync → Obsidian vault (G:\SCSIC\) | Working |
| Source of Truth | Obsidian vault (G:\SCSIC\) | Hybrid (AI + human shared) |

### 3C. Knowledge Assets (Structured Data for Showcase)

| COID | Content | Status |
|------|---------|--------|
| KNW-INT-001-v0.1 | BNIPIP Budget Intelligence Index FY2026-27 | Complete |
| PRD-DMO-001-v0.1 | BNIPIP Budget Intelligence Demo | Complete |
| OPS-DSH-001-v0.1 | Foundation Status Dashboard | Complete |
| OPS-BKL-001-v0.1 | Programme Backlog | Complete |

### 3D. What ChatGPT Produced in Previous Window

**PRD-SPC-001 v0.1 — BNIPIP Showcase Product Specification** (4 parts, INCOMPLETE)

| Part | Content | Assessment |
|------|---------|------------|
| Part 1 | Product Vision, Users, 7 Modules, Navigation, Design Principles | ADEQUATE for engineering to begin |
| Part 2 | Functional Spec, 6 Capabilities, 5 Personas, User Journeys, Landing Page, Dashboard | ADEQUATE — outlines screens and interactions |
| Part 3 | Information Architecture, Entity Model, 8 Screen Specs, UX Principles | ADEQUATE — enough to build from |
| Part 4 | Visual Design System (STARTED — only design vision + personality) | STOPPED HERE — incomplete, but unnecessary to continue |

**ChatGPT also acknowledged it will NOT produce:**
- Enterprise Constitution
- CANON revisions
- ADR/CD expansion
- Governance framework revisions
- New constitutional artefacts

---

## 4. CRITICAL PROBLEM: SPECIFICATION SPIRAL

### Diagnosis
ChatGPT spent ~70-80% of its context window writing increasingly detailed specifications ABOUT the product rather than producing the product itself. The output is:
- ~2,000 lines of conversation
- 4 parts of PRD-SPC-001 (still incomplete)
- Primarily bullet-point lists with 1-3 word items (low information density)
- **ZERO actual deliverables** (no website code, no marketing copy, no pitch deck, no demo script)

### Root Cause
ChatGPT defaulted to its most comfortable behaviour — producing structured text — rather than pivoting to the harder task of producing actual commercial content assets.

### Impact
- Context window nearly exhausted with no usable marketing deliverables
- Engineering (DeepSeek) has been waiting for specs that are already sufficient to start building
- The showcase deadline is not being served

---

## 5. WHAT THE NEW WINDOW MUST DO IMMEDIATELY

### STOP
- ❌ Do NOT continue PRD-SPC-001 Parts 4+
- ❌ Do NOT write more specifications
- ❌ Do NOT produce constitutional/governance artefacts
- ❌ Do NOT ask for more "continue" prompts to write more outline bullet points

### START (In This Order)
1. **Actual Website Copy** — Write the real text content for:
   - Landing page (hero, value proposition, CTAs, feature descriptions)
   - About BNIPIP / About SCSIC page
   - Product features page
   - Contact / Request Demo page
   - Footer content

2. **Investor Pitch Deck Content** (text + slide structure):
   - 10-12 slide narrative
   - Problem → Solution → Market → Product → Traction → Ask
   - Use real Bangladesh FY2026-27 data points

3. **Demo Script** (for 10-15 min investor demonstration):
   - Step-by-step walkthrough of the showcase platform
   - What to show, what to say, what to click
   - Key data points to highlight

4. **Government Prospectus Content**:
   - Value proposition for PMO, Planning Commission, ERD
   - How BNIPIP serves cross-ministry intelligence needs

5. **EPC Company Value Proposition**:
   - Why EPC companies need BNIPIP
   - What they can discover (pipelines, procurement, PPP opportunities)

---

## 6. TECHNICAL CONTEXT FOR CONTENT PRODUCTION

### Platform Stack (What the website will run on)
- **Framework:** Open-source web framework (Next.js recommended by engineering)
- **Data:** Static JSON/CSV files (no database for showcase)
- **Hosting:** Cloudflare Tunnel (already operational)
- **Access:** Read-only demonstration layer

### Showcase Data Sources Available
- Bangladesh FY2026-27 Budget intelligence (structured)
- Ministry allocations (by sector)
- PPP pipeline opportunities
- Flagship projects
- DFI alignment data (World Bank, ADB, AIIB, JICA, IsDB)
- Tax measures and customs tariff intelligence
- Priority sectors: Transport, Energy, ICT, Agriculture, Health, Water, Manufacturing

### Target Audience for ALL Content
- **Primary:** Investors (infrastructure funds, PE, sovereign wealth, family offices)
- **Secondary:** Government (PMO, Planning Commission, ERD, Ministries)
- **Tertiary:** DFIs (World Bank, ADB, AIIB, JICA, IsDB), EPC companies, Banks

### Design References
- Bloomberg Terminal, PitchBook, CB Insights, Palantir Foundry, World Bank Data Portal
- Personality: Professional, Minimal, Modern, Data-centric
- Must project: Authority, Accuracy, Professionalism, Simplicity, Trust

---

## 7. PENDING BACKLOG (Non-Showcase — Park Until After Demo)

| Item | Owner | Priority |
|------|-------|----------|
| Enterprise Constitution v0.1 | ChatGPT | PAUSED |
| CANON-001 v2.0 | ChatGPT | PAUSED |
| CANON-002 v0.1 | ChatGPT | PAUSED |
| Enterprise Meta-Model v0.1 | ChatGPT | PAUSED |
| Enterprise Object Catalogue v0.1 | ChatGPT | PAUSED |
| COID prefix reconciliation (FGR-0001, BNIPIP-DAT-DS-*) | z.ai | LOW |
| REV-001 metadata fix | z.ai | LOW |
| n8n workflow export/versioning | DeepSeek | LOW |
| Email alerts on sync failure | DeepSeek | LOW |
| Split ministry profiles into individual COIDs | z.ai | LOW |

---

## 8. WHAT "SHOWCASE READY" MEANS CONCRETELY

The showcase is "ready" when ALL of the following exist:

1. ✅ A working marketing website (landing page + key content pages) accessible via Cloudflare Tunnel
2. ✅ An investor pitch deck (10-12 slides) with real data
3. ✅ A demo script that a presenter can follow for 10-15 minutes
4. ✅ The platform shows real FY2026-27 budget intelligence (not placeholder data)
5. ✅ Interactive visualizations (charts, maps, tables) that respond to user interaction
6. ✅ AI search that can answer natural language questions about Bangladesh investment
7. ✅ Executive-level visual design (not academic, not government-portal style)

---

## 9. DECISION AUTHORITY & ESCALATION

| Decision Type | Authority |
|---------------|----------|
| Product content & copy | ChatGPT (produce) → Founder (approve) |
| Technical implementation | DeepSeek (build) → Founder (approve) |
| Governance & quality | z.ai (review) → Founder (arbitrate) |
| Scope changes | Founder (sole authority) |
| Constitutional changes | Founder + ARB (per GOV-CCP) |

---

## 10. KEY CONTACTS / AGENT ROLES

| Role | Agent | Responsibility in Showcase Sprint |
|------|-------|-------------------------------------|
| Founder | Saad (human) | Final approval, investor presentations |
| CEA | ChatGPT | Product copy, pitch deck, demo script, marketing content |
| CGO | z.ai | Quality review, programme context management, feedback |
| CEngO | DeepSeek | Website build, data integration, deployment, Cloudflare |

---

*End of Handover Document*
