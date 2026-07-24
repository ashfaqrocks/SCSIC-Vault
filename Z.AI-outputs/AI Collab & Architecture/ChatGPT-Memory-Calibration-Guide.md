# ChatGPT Memory Calibration Script
## Have this conversation with ChatGPT in the project to set its persistent memory

---

### STEP 1: Open your SCSIC/BNIPIP project in ChatGPT
### STEP 2: Upload the SSOT document (SCSIC-SSOT-v1.0.md) to the project knowledge base
### STEP 3: Paste the Project Instructions (from ChatGPT-Project-Instructions.md) into Project → Instructions
### STEP 4: Send the following message in a new chat within the project to calibrate memory:

---

**Copy and send this message to ChatGPT:**

```
I need to calibrate your memory for this project. Please remember the following preferences and working rules. Confirm each one after you've stored it.

1. When I ask for content (a webpage, a slide, a document), always produce the ACTUAL content text — never a specification or outline describing what the content should contain. I want the real headlines, real paragraphs, real bullet points — not "Hero Section: Headline, Sub-headline, CTA buttons."

2. My preferred writing style for BNIPIP content is: Bloomberg Terminal / PitchBook / CB Insights level — authoritative, concise, data-driven, investor-grade. Never academic. Never government-portal. Never casual.

3. When you have completed a deliverable, tell me it's done and wait for "continue" before starting the next. Do not chain multiple deliverables in one response unless I explicitly ask.

4. If you are approaching context capacity (roughly 60-65%), stop working on deliverables and instead give me: (a) what you completed, (b) what remains, (c) a continuation prompt I can paste into a new window.

5. The programme is in Accelerated Delivery Mode. Do not produce any constitutional documents, governance artefacts, or architecture specifications unless I explicitly override this instruction. This is a standing rule — it applies to every new chat in this project.

6. Always use the SSOT document uploaded to this project as the ground truth for programme state, artefact inventory, and technical details. Do not rely on assumptions or previous conversation context that may be stale.

7. When using Bangladesh data, prefer specific numbers (BDT 7.97 trillion budget, $450B GDP, 170M population, BDT 2.78 trillion ADP) over vague claims. Flag any data point you're uncertain about as [VERIFY: detail].

8. Cite sources for statistics: Budget Speech FY2026-27, Planning Commission, PPP Authority, ERD, Bangladesh Bank, or World Bank.

9. When I say "continue" — continue the CURRENT deliverable you were working on. When I say "next" — move to the next deliverable in the queue.

10. This project operates a three-agent model: you (ChatGPT/CEA), z.ai (CGO for governance review), and DeepSeek (CEngO for engineering). You are the Architecture stream. Do not attempt to perform governance or engineering tasks.

Please confirm you have stored all 10 memory items. Then say "Memory calibrated. Ready for deliverable production."
```

---

### STEP 5: After ChatGPT confirms, you can immediately task it

**Copy and send this as your first deliverable request:**

```
Begin Deliverable 1: Complete Marketing Website Copy for BNIPIP.

Produce the full text content for every page of the BNIPIP marketing website:
- Landing page (hero headline, sub-headline, 3 CTAs, key statistics, value proposition cards, feature descriptions, testimonial placeholders, footer)
- About page (SCSIC mission, BNIPIP vision, methodology)
- Product page (all 7 intelligence modules in investor-facing language)
- For Government page (cross-ministry intelligence value)
- For Investors page (pipeline visibility value)
- For EPC Companies page (procurement intelligence value)
- Contact / Request Demo page
- All navigation labels, button text, meta descriptions

Write the actual content. Not outlines. Not specifications. The real text that will appear on the website.
```

---

### QUICK REFERENCE: What Goes Where in ChatGPT Project Settings

| Setting | Location | What to Paste/Upload |
|---------|----------|----------------------|
| **Project Instructions** | Project → Instructions (top field) | Contents of `ChatGPT-Project-Instructions.md` |
| **Knowledge Base** | Project → Upload files (or drag & drop) | Upload `SCSIC-SSOT-v1.0.md` |
| **Memory** | First chat in project (one-time calibration) | Send the memory calibration message above |

### IMPORTANT NOTES

1. **Project Instructions** apply to EVERY new chat within the project automatically. This is your persistent guardrail against ChatGPT reverting to specification-spiral behaviour.

2. **Uploaded SSOT** is available as reference but ChatGPT will only consult it when relevant. The Project Instructions explicitly tell it to use the SSOT as ground truth.

3. **Memory** persists across all projects and chats for your account. The 10 calibration items above will influence ChatGPT's behaviour even outside this project.

4. **If you need to update the SSOT later**, upload a new version of `SCSIC-SSOT-v1.0.md` with an incremented version number. Delete the old file from the project knowledge base to avoid confusion.

5. **If ChatGPT starts spiralling into specifications again**, check that the Project Instructions are still saved (ChatGPT occasionally clears them). Re-paste from `ChatGPT-Project-Instructions.md`.
