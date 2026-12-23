# DSH Core Protocols

## Sovereignty

- All data stays local. No cloud sync, no telemetry, no phone-home.
- Only approved outbound: Kiro (AWS), Claude (Anthropic), GitHub (git push), Mail (IMAP).
- DNS encrypted via dnscrypt-proxy. No Google DNS.

## Access Control

- Privileged actions require approval from authorized Trinity Consortium members.
- No unauthorized daemons or launch agents.
- GPG-signed commits only.

## Security

- FileVault ON at all times.
- Firewall + stealth mode ON at all times.
- Screen lock ON. No plaintext secrets in code or git.
- Audit passes 100% green before any release.

## Code Quality

- Python: no import errors, pyflakes clean.
- TypeScript: typecheck passes, lint passes.
- All scripts executable.

## Data Integrity

- SQLite DB updated after every session.
- KB re-ingested after any new content.
- Git: all changes committed and pushed to master.

## Maintenance

- Run `bash scripts/audit.sh` — must be all green.
- Run `bash scripts/daemon-watch.sh` — must be all approved.
- Run `pnpm sync` after every session.

## Cross-Check Protocol

All agents must verify index consistency before and after significant changes.

**Trigger:** Any session that adds files, directories, skills, or capabilities.

**Checklist:**

1. `INDEX.md` — regenerate with `python3 scripts/public_boundary.py --write-index`
2. `AGENTS.md` — verify agent list matches `agents/` directory
3. `kb/skills/INDEX.md` — verify the skill table matches `kb/skills/` (`python3 scripts/sync-dome-skills.py --check-only`)
4. `MANUAL.md` — verify new commands/scripts are documented
5. `python3 scripts/public_boundary.py` — must pass before every push

**Run:** `pnpm audit` or `bash scripts/audit.sh` includes index staleness checks.
**Evidence:** Session logs must note which indexes were updated.

## Visual Storytelling Protocol (added 2026-05-13)

Trinity ships premium scroll-driven web platforms. Every narrative route must pass this gate before merging to `main`:

### Hard rails (non-negotiable)

- **One ease curve:** `--ease-out-expo` / GSAP `expo.out`. BRAND.md §11.
- **`prefers-reduced-motion`** collapses every animation to ≤0.01ms. `globals.css:285–290` is the global gate.
- **No "holographic":** call it glass-morphism.
- **No second Google Font** without same-PR update to BRAND.md §4.
- **Tap targets ≥ 44 px**, focus ring `2px solid #E31937`.

### Pre-ship checklist (every route)

- [ ] **Act structure named** — every section maps to one of Promise / Proof / Mechanism / Texture / Resolve (see `visual-storytelling-architect/SKILL.md`).
- [ ] **Motion intent declared** — every animation tagged Reveal / Direct / Mark. Anything else gets cut.
- [ ] **Reduced-motion verified** in browser dev (Cmd+Shift+P → "Emulate prefers-reduced-motion: reduce").
- [ ] **Audio toggle live** in nav if any sound layer; `localStorage` persistence.
- [ ] **Captions present** on any video with voice (WCAG 1.2.2).
- [ ] **`aria-label`** preserved on every kinetic-text target (SplitText / Splitting).
- [ ] **LCP ≤ 2.5s** on mobile Lighthouse.
- [ ] **CLS ≤ 0.1** on mobile Lighthouse.
- [ ] **No third-party social embeds** on trust-critical paths (`video.csv:29`).
- [ ] **R3F scenes:** mounted via `dynamic({ ssr: false })`, Suspense + Poster fallback, Draco-compressed GLB, `<Perf />` measured in dev.
- [ ] **Spline scenes:** `.splinecode` self-hosted (not hot-linked to my.spline.design), `useReducedMotion` gate.
- [ ] **Reel-shareable moment** — at least one beat survives a 15s screen-recording.

---

## Sovereign Gate Doctrine (added 2026-05-21)

**The single mandatory ceremony for all sessions, workflows, and deployments.**

Full documentation: `docs/SOVEREIGN_GATE_DOCTRINE.md`

### Quick Reference

| Command | When | Duration |
|---------|------|----------|
| `pnpm gate` | End of session, before push | ~2 min |
| `pnpm gate:deploy` | Before deployment | ~5 min |

### Enforcement

- **Pre-push hook:** `.githooks/pre-push` scans for secrets and private paths
- **Agent protocol:** All AI agents must pass gate before claiming work complete
- **Override:** `git push --no-verify` (emergencies only, document why)

### What It Covers

Node health → Git state → Code quality → Secrets → Indexes → Builds → KB

### Files

```
scripts/sovereign-gate.sh        # Fast gate
.githooks/pre-push               # Git hook
docs/SOVEREIGN_GATE_DOCTRINE.md  # Full doctrine
logs/sovereign-gate-*.log        # Gate logs
```
