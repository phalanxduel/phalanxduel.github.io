---
layout: default
title: Phalanx Duel Deep-Dive Article Series
description: Five-part canonical guide covering Phalanx Duel game design, Rules v3.0 combat cascades, living architecture diagrams, server-authoritative engineering, and the 33-episode video curriculum.
permalink: /articles/
---

# Phalanx Duel Deep-Dive Series

*By [Mike Hall](https://www.just3ws.com/) · Engine `v1.6.0` · Rules Spec `v3.0` · Published November 26, 2026*

This five-part series documents Phalanx Duel from tabletop concept to production multiplayer platform - connecting the rules, live architecture diagrams, engineering discipline, and 33-episode video curriculum across [phalanxduel.com](https://phalanxduel.com) and [just3ws.com](https://www.just3ws.com).

## Series Map & Canonical Ownership

| Part | Title | Focus | Canonical Home | Companion Edition |
| --- | --- | --- | --- | --- |
| **Part 1** | [What Is Phalanx Duel? Game Design & Core Concepts](/articles/what-is-phalanx-duel/) | Origin, 2×4 formation, Fog of War, zero-RNG design | `phalanxduel.com` | [just3ws.com](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-1-the-game-and-concepts.html) |
| **Part 2** | [Canonical Rules v3.0 & The Combat Cascade](/articles/rules-and-combat-cascade/) | 8-phase FSM, overkill arithmetic, 4 suit boundaries, modes | `phalanxduel.com` | [just3ws.com](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-2-rules-and-combat-cascade.html) |
| **Part 3** | [Living Architecture: Diagrams, C4 & Freshness Gates](/articles/living-architecture-and-diagrams/) | Meta-diagram, 12 versioned wiki diagrams, Groma C4, `/library/` | `phalanxduel.com` | [just3ws.com](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-3-living-architecture-and-diagrams.html) |
| **Part 4** | [The Engineering Process: Deterministic Engine & Multi-Client Platform](/articles/engineering-process/) | TypeScript engine, MatchActor, Go CLI, SwiftUI, MCP, OTel | `just3ws.com` | [just3ws.com (Canonical)](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-4-engineering-process-and-multi-client-platform.html) |
| **Part 5** | [Automated Video Curriculum & Media Pipeline](/articles/video-curriculum-and-media-pipeline/) | 33-episode Playwright capture, telemetry proof, YouTube publishing | `just3ws.com` | [just3ws.com (Canonical)](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html) |
| **Part 6** | [Autonomous Accounts: Email-Less Signup & LAN Promotion](/articles/autonomous-identity-and-lan-tournaments/) | Handle-first signup, recovery codes, Ed25519 LAN->Main, QR Device Flow | `phalanxduel.com` | — |

## Companion Surfaces

- **Play live:** [play.phalanxduel.com](https://play.phalanxduel.com)
- **Watch the 33-episode series:** [Video Tutorials](/learn/tutorials/) · [YouTube Playlist (`@just3ws-mike`)](https://www.youtube.com/playlist?list=PLHenvAZhJjHo)
- **Explore live architecture:** [Interactive Visual Library](/library/) · [Groma C4 Explorer](/library/architecture/) · [GitHub Wiki Diagram Index](https://github.com/phalanxduel/phalanxduel/wiki/Diagram-Index)
- **Open-source repository:** [github.com/phalanxduel/phalanxduel](https://github.com/phalanxduel/phalanxduel) (AGPL-3.0)
