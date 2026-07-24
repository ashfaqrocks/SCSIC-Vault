---
decision-id: OPS-DEC-003
title: Activation of GitHub Remote Repository
date: 2026-07-23
status: Accepted
owner: Engineering Stream (DeepSeek)
---

## Decision
The authoritative SCSIC vault (`G:\SCSIC`) has been pushed to a private GitHub repository (`ashfaqrocks/SCSIC-Vault`). A push‑triggered webhook automatically updates the RAG mirror.

## Rationale
- Enables off‑premise backup and auditability.
- The immutable ledger (Git history) is now distributed.
- Webhook automation reduces manual sync steps.

## Implications
- Sensitive files (API keys, LiteLLM config, sync configs) **must** be excluded via `.gitignore`; verified as of this decision.
- The repository is private; access control follows the SCSIC access policy.

## Verification
- `.gitignore` excludes `Engineering/litellm_config.yaml`, `Scripts/anythingllm-document-sync/config-constitution.yaml`, and `config-intelligence.yaml`.
- Example templates are committed for reference.