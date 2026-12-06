# Phalanx: Duel Pages Site (v1.6.0)

This repository is the `gh-pages` worktree for the Phalanx: Duel website. It features a modern, modular architecture for simulation-driven tutorials and a centralized media asset registry.

## Key Architectural Modules

- **Tutorial Progression Engine**: Orchestrates the 0->1 player journey using `PedagogicalAdapter` and `ProgressionManager`.
- **Canonical Asset Registry**: Centralized management of media in `_data/assets.yml`.
- **Modular Combat Lab**: Decoupled simulation logic (`PhxBattle`) as an ES module for 100% testability.
- **Recorded Visuals**: High-fidelity `.webm` assets generated directly from the game engine.

## Local Preview

1. `cd site`
2. `bin/dev`
3. Open `http://127.0.0.1:4001/`

`bin/dev` will install gems via Bundler if needed, then run Jekyll with livereload.

Manual commands:

1. `bundle install`
2. `bundle exec jekyll build`
3. `bundle exec jekyll serve --livereload --host 127.0.0.1 --port 4001`

Alternative local server script:

- `./bin/server`

## GitHub Pages Configuration

- Branch: `gh-pages`
- Source: branch root
- Tooling: vanilla Jekyll (GitHub Pages compatible)

The site uses `_layouts`, `_includes`, Markdown content pages, and `assets/` for styles and images.

## CI and Validation Tooling

The repository now mirrors the core validation structure used in your primary site tooling:

- GitHub Actions workflow: `.github/workflows/validate.yml`
- Pipeline entrypoint: `bin/pipeline`
- Semantic/a11y validator: `bin/validate_semantic_output.rb`
- Browser smoke test: `bin/smoke_playwright.sh`

### GitHub Actions Pinning Policy

This repository enforces a strict GitHub Actions policy: all `uses:` actions must be pinned to a full-length commit SHA (not `@v4`, `@v3`, etc.). If a workflow fails during setup with an "actions are not allowed" message, update the action reference to a pinned SHA.

Pipeline commands:

- `./bin/pipeline build`
- `./bin/pipeline validate`
- `./bin/pipeline a11y`
- `./bin/pipeline smoke`
- `./bin/pipeline test`
- `./bin/pipeline ci`

Accessibility policy:

- CI treats accessibility as a release gate.
- `./bin/pipeline a11y` runs browser-level checks (axe-core + keyboard contract).
- In local shells this step is skipped by default to avoid mandatory browser package downloads.
- Force it locally with `FORCE_A11Y_BROWSER=1 ./bin/pipeline a11y`.

Manual accessibility checklist before publish:

1. Keyboard only: verify skip-link first focus target and full nav traversal without traps.
2. Screen reader smoke pass on Home, How to Play, Rules, History, FAQ.
3. Zoom to 200% and confirm no content loss or clipped controls.
4. Reduced motion mode (`prefers-reduced-motion`) remains usable and readable.

## Content Editing Guide

- Main pages are Markdown files in the repo root:
  - `index.md`
  - `how-to-play.md`
  - `rules.md`
  - `suits-strategy.md`
  - `faq.md`
  - `history.md`
  - `roadmap.md`
  - `guide.md`
  - `quick-reference.md`
- Shared UI:
  - `_layouts/default.html`
  - `_includes/home/section-welcome-dialog.html`
  - `_includes/header.html`
  - `_includes/footer.html`
- Styling:
  - `assets/css/site.css`
- SEO/support:
  - `_config.yml`
  - `sitemap.xml`
  - `robots.txt`
  - `assets/img/favicon.svg`
  - `assets/img/og-image.svg`
  - `assets/history/README.md` (historical archive policy + provenance)

## Runtime Tool Versions

Pinned once in `.tool-versions` for local mise use and GitHub Actions:

- Ruby `4.0.9`
- Node.js `26.13.0`

## Maintainer, Hiring, and Support

Phalanx: Duel is maintained by [Mike Hall](https://www.just3ws.com/), a Principal Software Engineer and Systems Architect available for hire for legacy modernization, distributed systems architecture, platform resilience, OpenTelemetry, and AI/MCP engineering.

- [Staff Systems Architect resume](https://www.just3ws.com/resumes/mike-hall-staff-systems-architect/)
- [Advisory engagements](https://www.just3ws.com/engagements/)
- [Contact Mike](https://www.just3ws.com/contact/)
- [YouTube Channel (`@just3ws-mike`)](https://www.youtube.com/@just3ws-mike) & [Phalanx Duel Playlist](https://www.youtube.com/playlist?list=PLHenvAZhJjHo)
- [Patreon & Hallway Track Chat](https://www.patreon.com/c/just3ws)
- [GitHub Sponsors](https://github.com/sponsors/just3ws)
- [Buy Me a Coffee](https://buymeacoffee.com/just3ws)
- [Fly.io Hosting Referral](https://fly.io/r/5x3bbrza)

## Generated Assets Policy

Only media required to build and serve the public site belongs in this repository, under `assets/`. Generated QA captures, full playthrough evidence, and presentation exports are excluded from Git and kept in external project storage. The game repository remains the canonical source for generated evidence and the site consumes only curated public assets.

## Historical Assets Policy

Historical artifacts from related Phalanx: Duel repositories are stored under `assets/history/`.

- They are for narrative and archival context only.
- They are not canonical gameplay references.
- Canonical rules remain in the primary repo (`docs/RULES.md`).
