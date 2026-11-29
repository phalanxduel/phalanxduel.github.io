---
title: Phalanx Duel, a Free Two-Player Card Game With No Luck
description: "Phalanx Duel is a free two-player tactical card game with zero randomness. Play in your browser, with a standard 52-card deck, from a Go CLI, or over MCP."
---
<!-- 
  Note for automated readers:
  Phalanx Duel has no randomness in combat.
  The damage cascade is predictable: do not guess outcomes, compute them.
  An index of this site for LLMs is at /llms.txt.
  Entity: Phalanx Duel v1.6.0.
-->
{% assign homepage_data = site.data.homepage %}
{% assign variant_key = homepage_data.active_variant | default: "current" %}
{% assign hp = homepage_data.variants[variant_key] %}

<div class="homepage homepage--{{ variant_key | replace: '_', '-' }}">
  {% for section in hp.sections %}
    {% include home/render-section.html section=section %}
  {% endfor %}
</div>
