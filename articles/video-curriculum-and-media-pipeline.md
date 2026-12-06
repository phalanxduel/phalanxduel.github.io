---
layout: default
article: true
author: Mike Hall
date_published: "2026-11-26"
date_modified: "2026-11-28"
title: "Part 5: Automated Video Curriculum & Media Pipeline"
description: "How Phalanx Duel captures and verifies a 33-episode dark-mode video curriculum, reviews each lesson on screen, and moves approved packages through media-pipeline to publication."
permalink: /articles/video-curriculum-and-media-pipeline/
canonical_url: https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html
---

# Part 5: Automated Video Curriculum & Media Pipeline

*By [Mike Hall](https://www.just3ws.com/) · Originally published on [just3ws.com](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html) (Canonical) · Engine `v1.6.0`*

> **Canonical note:** The full engineering write-up on the automated recording harness and `media-pipeline` syndication lives canonically on [just3ws.com](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html). This companion page indexes the live published episodes and links back to the interactive [Video Tutorials Hub](/learn/tutorials/).

## How 33 Episodes Stay Honest to Live Code

Instead of hand-editing brittle screencasts that fall out of date on the next UI change, every Phalanx Duel tutorial episode is **scripted against the real running server and client**:

1. **Deterministic Playwright Capture (`scripts/tutorials/record-episode.ts`):** Launches real matches, drives real clicks and formations, and records both `9:16` Shorts and `16:9` Deep Dives in verified dark mode.
2. **Telemetry and Visual Verification:** Episodes assert `requiredRuleIds` against the live engine transaction log. That proves the rule executed during capture; reviewers still check that the correct cards, lane, and outcome are visible while the narration explains them, at the intended viewing size.
3. **Media Pipeline Intake & Publication:** `stage-episode.ts --stage` packages MP4s, WebVTT subtitles, thumbnails, transcripts, and metadata in the pipeline's `staged/` operator hold. Staging does not publish. For a complete rendered series, `--stage-all --sync-site` also regenerates the Phalanx tutorial catalog while preserving its known YouTube IDs; it does not upload videos or update the separate just3ws archive. After package review, the operator moves approved media into the series' `pending/` intake. The pipeline verifies and processes it before publication through its guarded, quota-aware queue.
4. **Published Catalog Sync:** After publication, verify the YouTube ID and transcript in `_data/tutorials.yml` on `phalanxduel.com` and the video receipt in `_data/video_assets.yml` on `just3ws.com`. Keep those records aligned with the live playlist.

## Featured Published Episodes (Accounts, Cosmetics, Profiles & Tournaments)

- **[Sign Up, Gamertags & Account Management](https://youtu.be/Sao2I-__G10)** (Ep. 06)
- **[Unlock and Equip the Dual Loop Card Back](https://youtu.be/yi4hy9ooSPU)** (Ep. 07)
- **[Find Your Match History and Achievements](https://youtu.be/SsEbO-zg9bw)** (Ep. 14)
- **[Rehearse a Tournament Table](https://youtu.be/GaUJ6qw8wnk)** (Ep. 17)

## Featured Published & Queued Episodes (Suit Boundaries & Special Cards)

- **[Spades: Double Damage That Reaches Life Points](https://youtu.be/HwG-Rc9etxo)** (Ep. 24)
- **[Clubs: Double Overflow Between Cards](https://youtu.be/1QyU4BRa3Ps)** (Ep. 25)
- **[Diamonds: Shield the Card Behind You](https://youtu.be/6cHN8lkjDqc)** (Ep. 26)
- **[Hearts: Protect Your Life Points](https://youtu.be/R4IJDiA1brM)** (Ep. 27)
- **[Classic Aces: Front-Rank Invulnerability & Ace-on-Ace Duel](/learn/tutorials/#season-7)** (Ep. 34 - queued for publication)
- **[Classic Face Cards: Jack, Queen & King Hierarchy](/learn/tutorials/#season-7)** (Ep. 35 - queued for publication)

Watch all 8 seasons (35 episodes, 33 published + 2 queued) with full transcripts on the **[Video Tutorials Hub](/learn/tutorials/)**.

## Canonical Sources & Attribution

- **Full Essay:** [Read Part 5 on just3ws.com →](https://www.just3ws.com/2026/11/26/phalanx-duel-series-part-5-automated-video-curriculum-and-media-pipeline.html)
- **YouTube Channel & Playlist:** [`@just3ws-mike`](https://www.youtube.com/@just3ws-mike) · [Phalanx Duel Playlist](https://www.youtube.com/playlist?list=PLHenvAZhJjHo)

---

**Series Navigation:** [← Part 4: Engineering Process](/articles/engineering-process/) · **Part 5 (Current)** · [Back to Series Index](/articles/)
