# Decision Log

Decisions are recorded here so implementation does not silently turn assumptions into requirements.

## D-001 — Product identity
**Status: accepted direction.** Little Worlds is a community creation experience: players contribute small actions to shared creative projects, see the world change, and enjoy the result. It is not a clone of another Roblox game.

## D-002 — First playable scope
**Status: revised by D-009 and D-010.** Prove one shared project, a few short activities, and visible milestones in a bounded first-playable world. D-009 approves the five-island Floating Island Garden footprint; D-010 defers durable persistence and cross-server consistency to WP-004. The original single-island and persistence-before-expansion assumptions no longer govern WP-003.

## D-003 — Child-centred engagement
**Status: accepted.** No punitive streaks, progress decay, artificial scarcity, forced session length, pay-to-win, gambling-like paid rewards, public wealth rankings, or promised financial returns for player contributions.

## D-004 — Social safety boundary
**Status: accepted.** Use Roblox-supported age-appropriate communication and safety controls. No custom chat/DM or unrestricted public user-generated content in the initial experience. Reassess only with a specific safety and moderation design.

## D-005 — Server authority
**Status: accepted.** The server is authoritative for contributions, rewards, inventory, project milestones, and persistent mutations. Client requests are untrusted input.

## D-006 — Project toolchain
**Status: accepted.** Use Rokit with project-pinned tools: Rojo 7.8.1, StyLua 2.7.0, and Selene 0.33.0. Upgrade versions deliberately through review and CI validation. Roblox Studio remains a separately installed application; its Rojo plugin must remain compatible with the pinned Rojo 7 CLI.

## D-007 — Publishing
**Status: accepted.** Local Studio testing precedes development/staging automation. Production publishing is not authorised without explicit project-owner approval.

## D-008 — Automated test harness timing
**Status: accepted.** Do not add TestEZ or another runtime test dependency before there are meaningful gameplay modules to test. Select and configure the harness with WP-003, and make tests part of that work package's acceptance criteria.

## D-009 — First community project: The Floating Island Garden
**Status: approved by project owner on 2026-12-23.** The first playable theme is a compact floating island garden. The initial activities are Plant a Flower (create), Find Hidden Seeds (discover), and Water a Flower (help). The first functional contribution path is planting a flower.

## D-010 — WP-003 milestone thresholds and persistence boundary
**Status: implemented; Studio verification pending.** Prototype milestones are 4, 10, and 15 accepted contributions, revealing a flower border with clear traversal approaches, a garden tree, and a pond. Planting and hidden-seed discovery remain unique per predefined world action; D-014 supersedes the original one-time rule for watering with replay-protected per-plot cycles. Progress is in-memory only; persistence and cross-server coordination remain WP-004.

## D-011 — WP-003 test harness
**Status: selected; execution verification pending.** Use TestEZ 0.4.1 as a development-only Roblox BDD test framework, installed by Wally 0.3.2. Keep TestEZ and tests out of the default runtime place by using a separate test.project.json mapping into ServerStorage. CI confirms dependency installation and both Rojo builds; run the suite in Roblox Studio before WP-003 acceptance.

## D-012 — WP-003 basic recognition
**Status: implemented; Studio verification pending.** Grant the non-financial Garden Helper title after a player's first accepted contribution and display the server-derived personal contribution count. This is session-scoped until WP-004 persistence; no public ranking, reward currency, or monetisation is introduced.

## D-013 — Natural island surface treatment
**Status: implemented; Studio visual review pending.** Use Roblox Terrain Rock material for island strata while retaining an anchored Grass-material Part as the exact walkable cap; this preserves bridge and path elevation alignment despite Terrain's voxel representation. Use anchored Parts for tapered undersides, bridges, paths, buildings, curated foliage and interaction objects. Decorative rim outcrops and lower ledges must not collide with players or obstruct bridge approaches. The environment remains reproducible without external runtime asset dependencies; suitable free Creator Store assets may be evaluated later against licensing, quality, compatibility and maintenance criteria.

## D-014 — Repeatable cooperative watering
**Status: implemented; Studio multiplayer verification pending.** Planting and hidden-seed discovery remain one-time world actions. Watering a planted flower is repeatable so late-joining players retain a meaningful contribution path after finite actions are consumed. Each plot rests for 12 seconds after watering, and each player has a five-second global contribution cooldown. Server-generated cycle identifiers preserve action replay protection. Shared milestones remain at 4, 10 and 15 contributions; further valid contributions remain countable after the final visual milestone without creating a ranking or additional reward economy.


## D-015 — Living environment, contribution-led plant growth and landmark clarity
**Status: implementation added; Studio verification pending.** Water surfaces and the waterfall use lightweight Roblox-native tween and particle effects. The waterfall must show a connected source, falling cascade, impact pool and outflow. Planted flowers begin as seedlings and advance through four visible stages after accepted watering actions; growth is contribution-led, has no offline timer or decay, and stops at full bloom while watering remains a valid contribution. Landmark prompts explain the welcome board, Discovery Grove, Gardener’s Cottage, Crystal Springs and Gathering Pavilion without adding contribution types or rewards. Spatial ambience and a local soundtrack use Creator Store audio assets with independent player mute controls. WP-003A adds a selectable four-track soundtrack, day/night lighting and ambient bird movement.

## D-016 — Audio asset selection and client controls
**Status: implementation added; Studio asset-access and mix verification pending.** Use Creator Store audio assets for the initial soundtrack and environmental ambience; do not add external audio downloads or custom uploads. The client owns music playback and independent Music/Nature mute controls. Server-created ambient Sounds are spatial and use distance roll-off. Asset IDs and attribution are recorded in the environment enhancement implementation note.

## D-017 — Little Worlds: The Skygarden and the Skyheart Tree
**Status: approved direction.** The next evolution of the first playable is **Little Worlds: The Skygarden — A World We Build Together**. The central community project is to restore the Skygarden, with the Skyheart Tree as its visible shared landmark and representation of collective contributions. Preserve the five-island footprint and the existing plant / discover / help contribution loop while giving each island a clear identity: Heart of the Skygarden (central hub and garden), Discovery Grove (exploration and hidden seeds), Crystal Springs (water source, cascades and pool), Gardener’s Cottage (plant journal and quiet learning space), and Gathering Pavilion (community project information and gathering). Plant diversity and tree/environment stages should communicate collective progress without introducing harvest pressure, scarcity, rankings or monetisation. This approval is a design direction; Studio visual, multiplayer, mobile and persistence acceptance remain outstanding.

## D-018 — Skyheart Tree milestone expression
**Status: implemented; Studio visual verification pending.** The approved shared contribution thresholds remain 4, 10 and 15 accepted actions per server. Their visual expression is now: awakening roots, trunk, branches and first buds; a broad canopy and luminous heart; then a mature flowering crown with glowing blossoms and floating lights. The milestone pond appears with the final stage. Planting, watering and hidden-seed discovery all contribute to the same shared progress total. Flowers remain in the world and are not harvested. This decision does not authorize durable persistence or cross-server synchronization; those remain WP-004 design and implementation scope.
