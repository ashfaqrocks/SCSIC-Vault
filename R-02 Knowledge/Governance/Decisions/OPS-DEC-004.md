---
decision-id: OPS-DEC-004
title: Cloudflare Tunnel for n8n & Webhook Security
date: 2026-07-23
status: Accepted
owner: Engineering Stream (DeepSeek)
---

## Decision
n8n is exposed to the internet via a permanent Cloudflare Tunnel (`n8n-a7f2.saadcapital.uk`). A GitHub push webhook triggers the mirror sync. Webhook access is protected by a shared secret validated in n8n via an IF node.

## Rationale
- Enables automatic mirror sync from GitHub without manual polling.
- Cloudflare provides SSL/TLS, DDoS protection, and bot mitigation.
- The webhook endpoint is protected by a custom secret header, preventing unauthorised triggers.

## Security Measures
- Cloudflare security level: Full (strict), HSTS, TLS 1.2 minimum.
- Bot Fight Mode bypass rule for the webhook path.
- n8n IF node validates `X-Webhook-Secret` header before executing sync.
- The webhook URL is not easily guessable; further Zero Trust Access could be added later.

## Implications
- If the secret is compromised, the webhook could be invoked maliciously (triggers only a read‑only mirror sync, not a write to the vault).
- Future hardening: implement GitHub HMAC validation for integrity.