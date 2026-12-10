---
layout: default
article: true
author: Mike Hall
date_published: "2026-12-09"
date_modified: "2026-12-09"
title: "Autonomous Accounts: Email-Less Signup, Recovery Codes & LAN Tournament Promotion"
description: "Why Phalanx Duel is removing external email dependencies in favor of handle-first accounts, single-use recovery codes, portable Ed25519 keys, and QR device sign-in."
permalink: /articles/autonomous-identity-and-lan-tournaments/
---

# Autonomous Accounts: Email-Less Signup, Recovery Codes & LAN Tournament Promotion

*By [Mike Hall](https://www.just3ws.com/) · Engine `v1.6.2` · Published December 9, 2026*

Every external dependency in a multiplayer game is friction—and something that can break when you least expect it. Requiring an email sender just to create an account, reset a password, or verify a player blocks instant signups, breaks local LAN servers, and turns simple account recovery into an infrastructure dependency.

Phalanx Duel is consolidating its identity stack into a **zero-external-dependency, cryptographically verifiable account system** built in four incremental phases. **Phase 1 is live in the codebase now.**

---

## Why This Matters for `phalanxduel.com` & LAN Tournaments

- **Zero external service dependencies:** No SMTP/email provider, no third-party OAuth outages, and no blocked verification links.
- **1Password & password-manager native:** Standard `username` + `password` fields plus copyable/downloadable single-use recovery codes work out of the box with 1Password, Apple Passwords, Bitwarden, and Google Password Manager.
- **Built for local LAN tournaments:** Local `http://` LAN servers cannot use domain-bound WebAuthn Passkeys (which require HTTPS and a matching `rpId`). Starting with handle-based accounts and moving to portable **Ed25519 keypairs** lets players register at a local LAN table and later promote that exact cryptographic identity to `https://play.phalanxduel.com` without trusting the LAN server.
- **Controller & CLI ready:** Phase 3 adds a self-contained **QR Device Flow (RFC 8628)** so Xbox, Steam Deck, and `duel-cli` players can scan a QR code on their phone and approve in one tap.

---

## How to Register an Account and Start Playing (Phase 1)

1. **Open [play.phalanxduel.com](https://play.phalanxduel.com)** (or play immediately as a guest—no signup required for casual or bot matches).
2. Click **Authorize / Login** in the top bar, then switch to **REGISTER**.
3. Enter your **Gamertag** (3–20 characters) and a **Password** (minimum 8 characters).
   - *Email is optional.* Leave it collapsed unless you explicitly want email notifications.
4. Click **REGISTER**.
5. **Save your 8 single-use recovery codes** shown immediately after signup:
   - Click **COPY_FOR_1PASSWORD** to paste them into your password manager, or **DOWNLOAD_TXT** to save a local backup.
   - Each code can be used once to reset your password without email.
6. **Log in anytime** using your **Gamertag** (or `Name#suffix` if multiple players share a base name) and password.
7. **Forgot your password?** Click **USE_RECOVERY_CODE?**, enter your Gamertag, one unused recovery code, and a new password.

---

## The 4-Phase Progression

| Phase | Capability | Status | What It Unlocks |
| :--- | :--- | :---: | :--- |
| **Phase 1** | Email-optional signup, handle login, and 8 hashed single-use recovery codes | **Implemented** | Zero-email registration, 1Password autofill, self-service recovery |
| **Phase 2** | Pure-JS `@noble/ed25519` root keypair + `phx_id_...` seed + `/api/auth/promote-lan` | Planned (`TASK-401.02`) | Passwordless keypair auth over `http://` LAN + zero-trust LAN-to-Main promotion |
| **Phase 3** | Self-contained RFC 8628 QR Device Flow (`device_auth_codes`) | Planned (`TASK-401.03`) | 1-scan phone approval for Xbox, consoles, and `duel-cli` |
| **Phase 4** | Optional WebAuthn Passkeys on HTTPS Main (`user_passkeys`) | Planned (`TASK-401.04`) | 1-tap Face ID / Touch ID / 1Password Passkey login on `play.phalanxduel.com` |

---

## Automated Verification & Video Proof

Broken authentication flows are unacceptable in a game built around deterministic replay hashes and verifiable matches. Phase 1 ships with:

- **Database migration** (`0008_email_optional_recovery_codes.sql`): nullable `users.email` and salted `scrypt` `recovery_codes` table.
- **Server integration tests** (`server/tests/auth.test.ts`): verifies email-less signup, handle login, single-use recovery reset, and rejection of reused codes.
- **Playwright video walkthrough** (`pnpm qa:auth:demo`): exercises the full browser flow end to end (signup without email → save 8 recovery codes → disconnect → handle login → disconnect → recovery-code password reset → login with rotated password).

Read the full technical specification in [`docs/architecture/autonomous-identity-spec.md`](https://github.com/phalanxduel/phalanxduel/blob/main/docs/architecture/autonomous-identity-spec.md) or jump straight into a match at **[play.phalanxduel.com](https://play.phalanxduel.com)**.
