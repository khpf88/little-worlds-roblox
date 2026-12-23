# First Playable — Game Design

## Working title
**Little Worlds: The Floating Island Garden**

The first playable is a deliberately small vertical slice. Players help transform a quiet floating island into a welcoming shared garden through short, curated contributions.

## Experience footprint
- One compact floating island with a clear spawn hub.
- One shared community garden project.
- Six predefined flower plots.
- Three discoverable seed objects.
- Watering interactions that become available after a plot is planted.
- Three visible community milestones.
- No personal garden, unrestricted placement, or arbitrary player-created assets in this slice.

## Core loop
1. Spawn at the welcoming garden hub.
2. Identify a nearby activity from its ProximityPrompt.
3. Plant a flower, discover a hidden seed, or water a planted flower.
4. The server validates the interaction and records one eligible contribution.
5. The player receives immediate feedback and the shared progress panel updates.
6. At milestones, curated environmental decorations appear.
7. Players can explore and enjoy the garden without being required to continue contributing.

## Approved contribution activities
- **Create — Plant a Flower:** use a ProximityPrompt at an empty predefined plot. A successful contribution creates a curated flower model.
- **Discover — Find a Hidden Seed:** find one of the predefined seed objects and activate its prompt. The seed contributes to the shared project; no inventory or trading system is implied.
- **Help — Water a Flower:** after a plot has been planted, activate its watering prompt. The interaction provides a brief visual water effect and contributes to the shared project.

The initial vertical slice uses six planting plots, three hidden seeds, and watering prompts on planted plots. Each world action can contribute only once per running server.

## Community milestones
Milestones are based on total accepted contributions in the current server instance:
- **Stage 1 — 4 contributions:** a ring of decorative flowers appears around the garden.
- **Stage 2 — 10 contributions:** a central garden tree appears.
- **Stage 3 — 15 contributions:** a small pond appears.

The thresholds are prototype tuning values, not a permanent economy or a promise of persistent progress. Durable shared progress is WP-004 scope.

## Recognition
After their first accepted contribution, a player receives the non-financial **Garden Helper** title. The progress panel shows the title and the player's server-owned contribution count. This is lightweight participation recognition, not a public ranking or competitive score. The count and title are in-memory for WP-003 and will reset with the server; persistence is WP-004 scope.

## Rewards
WP-003 includes only the Garden Helper title as basic recognition. No reward currency, Robux, transferable asset, paid progression, or monetisation system is included. A broader curated cosmetic/badge reward set remains WP-005 scope and requires a separate design review.

## Contribution design
Contribution categories are **create**, **discover**, and **help**. The experience does not rank players or compare contribution totals publicly. A contribution is cooperative, not a contest of time online, clicks per minute, spending, or raw volume.

## Feedback and interface
- ProximityPrompts communicate the available action at each curated object.
- A compact top-centre panel shows total contributions, garden stage, next milestone progress, a short feedback message, and the player's Garden Helper recognition.
- The panel must remain readable on mobile and desktop; final device review remains a Studio acceptance activity.

## Persistence and multiplayer boundary
WP-003 progress is server-authoritative but held in memory within each Roblox server. Multiple players in the same server contribute to the same state. Personal contribution counts and shared project progress do not yet persist across reconnects or synchronize across server instances; those are explicit WP-004 acceptance requirements.

## First-slice acceptance criteria
1. A player can spawn on a recognisable compact island.
2. Activities are understandable from their prompts.
3. A player can make a meaningful contribution in a short session.
4. The server derives player identity from the Roblox Player instance.
5. The client cannot submit contribution totals, rewards, or milestone state.
6. Valid contributions receive immediate feedback.
7. Contributions advance shared progress within the server.
8. Milestones visibly change the environment.
9. Multiple players in one server can contribute to the same project.
10. The first accepted contribution grants basic Garden Helper recognition.
11. ProjectProgress has focused automated TestEZ specifications.
12. The runtime and test place build with the pinned Rojo toolchain.
13. Formatting, linting, repository validation, and CI pass.
14. Multiple local Studio clients, mobile layout, and interaction usability are reviewed before WP-003 acceptance.

## Explicitly out of scope
- Cross-server shared state and persistence across sessions (WP-004).
- Expanded cosmetic/badge rewards and personal spaces (WP-005).
- Multiple districts and a large open world.
- Arbitrary player-built structures or unrestricted public text.
- Custom chat, DMs, external accounts, or social networking.
- Marketplace items, monetisation, Robux payouts, or revenue sharing.
- Complex trading, pets, crafting economies, or competitive rankings.
- Public production launch before safety, persistence, moderation, performance, and platform review.
