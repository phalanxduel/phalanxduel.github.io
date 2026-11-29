---
title: Competitive Play
description: "How Phalanx Duel's global ladder works: Glicko-2 ratings, separate bot ladders, fair-play verification, and play across clients."
---

# Competitive Play

Phalanx Duel v{{ site.data.meta.version }} has a global ladder with public lobbies. The ladder and matchmaking are still in **beta** while the player base and balance data grow.

<section class="card">
  <h2>1. Global Rankings (Glicko-2)</h2>
  <p>Every match you play in a public lobby contributes to your global rating. We use the Glicko-2 system so your rank reflects how well you play.</p>
  <ul class="quick-list">
    <li><strong>Rating:</strong> Your estimated skill.</li>
    <li><strong>Volatility:</strong> How consistent your results are.</li>
    <li><strong>Rating Deviation (RD):</strong> How confident the system is in your rating. It grows if you stop playing.</li>
  </ul>
  <p><a href="{{ '/play/' | relative_url }}">Enter the Lobby &rarr;</a></p>
</section>

<section class="card">
  <h2>2. Combat That Shows Its Math</h2>
  <p>Every result in the game comes with its arithmetic: the engine writes the combat narration and the step-by-step damage proof, so clients never have to work the outcome out themselves.</p>
  <p><a href="{{ '/learn/getting-started/' | relative_url }}">See how it works</a></p>
</section>

<section class="card">
  <h2>3. Play From Any Client</h2>
  <p>The ladder is shared. Whether you play from the web client or the Go command-line client, your rating follows your account. Native mobile clients will use the same ladder as they ship.</p>
</section>

<section class="card">
  <h2>4. Fair Play & Integrity</h2>
  <p>Because combat has no randomness, every match can be replay-verified. We keep an append-only action ledger for every ranked duel to protect the integrity of the ladder.</p>
</section>

<div class="cta-row" style="margin-top: 4rem;">
  <a class="button-link primary" href="{{ '/play/' | relative_url }}">Join the Ladder</a>
  <a class="button-link" href="{{ '/status/' | relative_url }}">System Status</a>
</div>
