# Roadmap

Status reflects repository planning, not a claim that a Roblox experience has been implemented or tested.

## WP-001 — Repository and development foundation
**Complete.**
- Establish repository guidance and product documentation.
- Define initial Luau/Rojo layout and formatting baseline.
- Add low-risk repository validation in GitHub Actions.
- Document setup, safety boundaries, and decision records.
- Leave uncertain tool manifests and publishing automation for verified follow-up work.

## WP-002 — Toolchain and local Studio workflow
**In progress.**
- Verify current official Rojo and Rokit installation/configuration.
- Pin Rojo, StyLua, and Selene in the project Rokit manifest.
- Configure Roblox-aware linting and formatting.
- Document reproducible local setup, Rojo plugin installation, build, and Studio sync.
- Extend CI to install the pinned toolchain, validate, format-check, lint, and build a place file.
- Select a Roblox-compatible test harness when the first testable gameplay modules exist; no placeholder test framework is added before then.

## WP-003 — First playable greybox
- Decide the first community project theme and activity set.
- Create the compact island and interaction flow.
- Implement one server-validated contribution path.
- Demonstrate immediate feedback and one visible milestone.
- Add focused automated tests with the selected Roblox-compatible test harness.
- Test with multiple local players in Studio.

## WP-004 — Persistence and multiplayer correctness
- Persist player progress and shared project state.
- Validate concurrent contributions across server instances.
- Add idempotency, bounded retries, schema versioning, and failure handling.
- Verify reconnect and missed-notification recovery.

## WP-005 — Rewards, usability, and safety
- Add a small non-financial reward set.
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
