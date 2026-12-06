---
layout: default
title: "Phalanx Duel v1.6.1: MCTS Ladders, Microtonal Audio & Khn / Klek Card Backs"
description: "What shipped in v1.6.0–v1.6.1, how to register for ladder play, and how to claim the free Khn and Klek card backs."
article: true
date_published: "2026-12-05"
date_modified: "2026-12-06"
canonical_url: "https://phalanxduel.com/articles/v1-6-1-release/"
---

<article class="card">
  <h1>Phalanx Duel v1.6.1: MCTS Ladders, Formal Proofs, Microtonal Audio &amp; Khn / Klek Card Backs</h1>
  <p><strong>Play now at <a href="https://play.phalanxduel.com">play.phalanxduel.com</a></strong> &middot; Also published on <a href="https://www.just3ws.com/2026/12/05/phalanx-duel-v1-6-1-khn-klek-microtonal-ladders.html">just3ws.com</a> &middot; <a href="https://youtu.be/nq2xun11Kgs">Watch v1.6.1 Walkthrough</a></p>

  <div class="video-embed" style="position: relative; padding-bottom: 56.25%; height: 0; overflow: hidden; border-radius: 10px; margin: 1.25rem 0;">
    <iframe src="https://www.youtube.com/embed/nq2xun11Kgs" title="Phalanx Duel v1.6.1: Khn &amp; Klek Card Backs, Microtonal Audio &amp; Signup Flow" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen loading="lazy" style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; border: 0;"></iframe>
  </div>

  <h2>What's New in v1.6.0 &amp; v1.6.1</h2>
  <ul>
    <li><strong>Four-Tier Competitive Ladders:</strong> Build persistent Glicko-2 rating history across <code>pvp</code>, <code>sp-random</code>, <code>sp-heuristic</code>, and the new Monte Carlo Tree Search bot tier (<code>sp-mcts</code>).</li>
    <li><strong>8/8 Z3 Unbounded Proofs (Q.E.D.):</strong> Combat resolution, carryover, suit boundaries, and zero-RNG determinism are formally verified.</li>
    <li><strong>33-Episode Video Curriculum:</strong> Learn every mechanic and endgame line in <a href="/learn/tutorials/">Tutorials &amp; Mastery</a>.</li>
    <li><strong>Locked Dark-Mode Battlefield:</strong> Zero layout shift across screen sizes, inline attack forecasts, and 1-click pass/skip.</li>
    <li><strong>Go <code>duel-cli</code> &amp; SDKs:</strong> Play from the terminal with automatic reconnect and replay, or connect custom bots over REST, WebSocket, or MCP.</li>
  </ul>

  <h2>Khn &amp; Klek Card Backs + Microtonal Effects</h2>
  <p>Inspired by attending <strong>Angine de Poitrine</strong> live at The Salt Shed (unaffiliated tribute — read the full <a href="https://www.just3ws.com/2026/12/05/concert-reconstruction-series-part-1-inspiration-and-master-clock-sync.html">Concert Reconstruction Series on just3ws.com</a>), v1.6.1 introduces two free claimable card backs and a new Web Audio option:</p>

  <div class="two-col">
    <div class="card">
      <img src="/assets/images/card-backs/khn.webp" alt="Khn inspired card back" style="max-width: 220px; border-radius: 8px;">
      <h3>Khn</h3>
      <p>Unofficial fan tribute &mdash; monochrome polka-dot iris mandala, 64-bar radial spectrum ring, and microtonal waveform hairlines.</p>
    </div>
    <div class="card">
      <img src="/assets/images/card-backs/klek.webp" alt="Klek inspired card back" style="max-width: 220px; border-radius: 8px;">
      <h3>Klek</h3>
      <p>Unofficial fan tribute &mdash; industrial charcoal ink with an interlocking Lissajous stereo phase-loop and geometric dot-matrix grid.</p>
    </div>
  </div>

  <h2>How to Sign Up, Claim Khn &amp; Klek, and Enable Microtonal Audio</h2>
  <ol>
    <li><strong>Play immediately:</strong> Open <a href="https://play.phalanxduel.com">play.phalanxduel.com</a> to jump into a bot or friend match right away.</li>
    <li><strong>Register for the ladders:</strong> Create a free account so every match builds your persistent Glicko-2 rating and match history.</li>
    <li><strong>Claim &amp; equip Khn or Klek in one click:</strong> Open <a href="https://play.phalanxduel.com/?claim=khn,klek">play.phalanxduel.com/?claim=khn,klek</a> (registers/signs in and automatically claims both card backs and equips Khn), or challenge the MCTS bot directly at <a href="https://play.phalanxduel.com/?action=bot-mcts-med">play.phalanxduel.com/?action=bot-mcts-med</a>.</li>
    <li><strong>Try Microtonal Effects:</strong> In <strong>Settings</strong>, toggle <code>MICROTONAL_EFFECTS</code> to <strong>ENABLED</strong> for 24-TET quarter-tone Web Audio cues during play.</li>
  </ol>

  <h2>Support the Game</h2>
  <p>Phalanx Duel is free, zero-RNG, and open source (AGPL-3.0). Star the repo, report bugs, or sponsor development at <a href="https://github.com/phalanxduel/phalanxduel">github.com/phalanxduel/phalanxduel</a>.</p>
</article>
