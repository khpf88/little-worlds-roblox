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

## WP-003 — First playable: The Floating Island Garden
**Implementation expanded; Studio acceptance pending.**
- [x] Approve the theme and core activities: plant flowers, discover hidden seeds, and water flowers.
- [x] Select TestEZ 0.4.1 and pin Wally 0.3.2.
- [x] Implement server-owned contribution accounting, cooldowns, action replay protection, and milestone thresholds.
- [x] Implement the five-island layout: main garden, Discovery Isle, Waterfall Isle, Cottage Isle, and Gathering Isle.
- [x] Connect the four satellite islands to the main island with walkable wooden bridges and side rails.
- [x] Add a garden hut, waterfall and pool, gathering plaza, trees, bushes, rocks, paths, flowers and atmosphere.
- [x] Use Roblox Terrain rock strata with Grass-material Part caps to preserve exact walkable elevations and a tapered floating rock profile.
- [x] Keep decorative rim outcrops non-colliding and clear of bridge approach sectors.
- [x] Make watering repeatable with server-generated cycle IDs, a per-plot rest period, and a per-player cooldown.
- [x] Add persistent first-visit guidance at spawn and in the progress panel.
- [x] Correct Roblox cylinder axis/dimension handling so island surfaces are broad and walkable.
- [x] Place the three hidden seed activities on separate satellite islands.
- [x] Integrate planting, seed discovery, watering, shared progress, Garden Helper recognition and visible garden milestones.
- [x] Add focused ProjectProgress TestEZ specifications and a separate test-place mapping.
- [x] Add four-stage contribution-led flower growth with PlantGrowth TestEZ coverage.
- [x] Animate garden and waterfall water with tweened ribbons, ripples, splash particles and mist.
- [x] Add spatial woodland, waterfall, cottage and garden ambience plus local soundtrack/mute controls.
- [x] Add contextual landmark interactions for the welcome board, Discovery Grove, Cottage and Gathering Isle.
- [x] Verify current branch with GitHub Actions: repository validation, Wally installation, StyLua, Selene, runtime Rojo build and test-place Rojo build (run #60, gameplay commit `ba54ea1`).
- [ ] Run TestEZ in Roblox Studio, including PlantGrowth specifications.
- [ ] Verify Creator Store audio asset access, music playback, spatial roll-off and independent mute controls.
- [ ] Review water motion, waterfall continuity, particle density and plant growth stages in Studio.
- [ ] Run multiplayer play-tests with multiple local clients, including bridge traversal and shared progress.
- [ ] Review mobile layout, island traversal and interaction usability in Studio.
- [ ] Complete first-playable acceptance review and owner approval.

## WP-003A — Skygarden identity and community transformation
**In progress; implementation and Studio acceptance pending.**
- [x] Approve the Skygarden identity and Skyheart Tree as the central shared landmark (D-017).
- [x] Reposition and rebrand the progress HUD so it is compact and does not cover the centre of play.
- [x] Rename and clarify the five island identities in primary signs and documentation; review secondary guidance for remaining legacy wording.
- [x] Add recognisable entrance gateways and destination names at the four satellite island approaches.
- [x] Implement three Skyheart stages: awakening roots/trunk/branches at 4 contributions, growing canopy and luminous heart at 10, and mature flowering canopy/lights at 15.
- [x] Introduce five curated, visually distinct plant species across six predefined plots without harvest or scarcity mechanics.
- [x] Improve Crystal Springs with a faint water backdrop, seven irregular animated cascade ribbons and ripples at the upper spring and lower pool; Studio continuity review remains pending.
- [x] Add selectable ambient soundtrack controls using four identified Creator Store tracks; owner verification of asset access and playback remains pending.
- [x] Implement a twenty-minute day/night lighting cycle and low-part-count bird flocks that travel between island habitats and leave the Skyheart perch when players approach.
- [x] Connect planting, watering and seed discovery feedback to the shared Skyheart transformation so players understand what their actions build.
- [x] Keep plant models grounded as their contribution-led scale changes.
- [x] Extend Crystal Springs with a lower cascade, cloudfall pool and lower outflow.
- [ ] Run repository validation, StyLua, Selene, TestEZ in Studio, both Rojo builds, and owner-led visual/multiplayer/mobile acceptance.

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
