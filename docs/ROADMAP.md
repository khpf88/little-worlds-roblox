# Roadmap

Status reflects repository planning and verified implementation evidence, not a claim that a Roblox experience has been published or production-tested.

## WP-001 — Repository and development foundation
**Complete.**
- Establish repository guidance and product documentation.
- Define initial Luau/Rojo layout and formatting baseline.
- Add low-risk repository validation in GitHub Actions.
- Document setup, safety boundaries, and decision records.
- Leave uncertain tool manifests and publishing automation for verified follow-up work.

## WP-002 — Toolchain and local Studio workflow
**Complete.**
- Verify current official Rojo and Rokit installation/configuration.
- Pin Rojo 7.8.1, StyLua 2.7.0, and Selene 0.33.0.
- Configure Roblox-aware linting and formatting.
- Document reproducible local setup, Rojo plugin installation, build, and Studio sync.
- Validate the pinned toolchain and Rojo place build in GitHub Actions.

## WP-003 — First playable greybox
**In progress — approved theme: The Floating Island Garden.**
- [x] Approve the project theme and activities: plant flowers, discover hidden seeds, and water flowers.
- [x] Select TestEZ 0.4.1 and pin Wally 0.3.2.
- [x] Implement server-owned contribution accounting, cooldowns, action replay protection, and milestone thresholds.
- [x] Generate the compact island, spawn hub, garden plots, hidden seeds, and milestone decorations in Luau.
- [x] Implement planting, seed discovery, and watering with server-side proximity/state validation.
- [x] Add client progress, feedback, and Garden Helper recognition.
- [x] Add focused ProjectProgress TestEZ specifications and a separate test-place mapping.
- [x] Verify repository validation, Wally dependency installation, StyLua, Selene, runtime Rojo build, and Studio test-place Rojo build in [CI run #14](https://github.com/khpf88/little-worlds-roblox/actions/runs/51415924910).
- [ ] Run TestEZ in Roblox Studio.
- [ ] Run multiplayer play-tests with multiple local clients.
- [ ] Review mobile layout and interaction usability in Studio.
- [ ] Complete first-playable acceptance review and owner approval.

## WP-004 — Persistence and multiplayer correctness
- Persist player progress and shared project state.
- Validate concurrent contributions across server instances.
- Add durable idempotency, bounded retries, schema versioning, and failure handling.
- Verify reconnect and missed-notification recovery.

## WP-005 — Expanded rewards, usability, and safety
- Expand the non-financial reward set with curated cosmetics/badges if justified.
- Validate mobile and desktop usability.
- Review Roblox age-appropriate communication, content, moderation, privacy, and parental controls.
- Conduct performance and abuse-case testing.

## WP-006 — Private development release
- Create separate development and staging experiences/data scopes.
- Establish owner-controlled publishing credentials and least-privilege access.
- Test release artefacts and rollback/recovery.
- Keep production publishing disabled until separately approved.

## Later — Expand the world
Potential project formats include community builds, nature habitats, adventure routes, festivals, environmental transformations, and curated exhibitions. Each expansion needs evidence that it improves the core experience without compromising safety, clarity, or maintainability.

## Release gates
No public production release until the project owner explicitly approves after review of safety, persistence, moderation, performance, platform compliance, and operational recovery. No automated production publishing is authorised by this roadmap.
