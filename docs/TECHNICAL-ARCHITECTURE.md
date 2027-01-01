# Technical Architecture

## Principles
- Roblox-native, modular Luau codebase.
- Server-authoritative gameplay and persistence.
- Small vertical slice before generalisation.
- Explicit boundaries between client presentation, shared definitions, and server-owned rules.
- No external backend or paid service in the initial prototype.

## Runtime layout
- src/client: input, controllers, UI, local presentation.
- src/server: gameplay services, validation, persistence adapters.
- src/shared: types, constants, immutable configuration, pure utilities.
- tests: TestEZ specifications, mapped only by test.project.json.
- DevPackages: Wally-installed development dependencies; not committed.

The default Rojo project maps runtime code only. The separate test.project.json maps server source, TestEZ DevPackages, and test specifications into a Studio test place. Keep test dependencies out of the default runtime place.

## WP-003 gameplay modules
- **ProjectProgress:** owns in-memory shared project state, validates contribution identity/action/category, prevents replay of consumed world action IDs, tracks category/contributor counts, and advances milestone stages.
- **PlantGrowth:** owns the deterministic four-stage plant progression. Each accepted watering advances one stage up to In Bloom; further waterings remain valid contributions without further scaling.
- **World bootstrap:** creates Terrain-based island landforms, curated garden plots and seed objects, server-owned ProximityPrompts, action validation, repeatable watering cycles, visible plant models, waterfall and pond effects, spatial ambience sources, landmark guidance interactions, and milestone decorations.
- **Audio controller:** plays the local looping soundtrack, exposes independent music/ambience mute controls, and applies the player's ambience preference to spatial Sounds tagged by the server.
- **Client bootstrap:** renders the progress panel and displays server-originated feedback, first-visit guidance, and the player's Garden Helper title/count. It does not submit contribution totals or project state.
- **TestEZ specifications:** cover contribution validation, replay protection, repeatable action cycles, invalid categories/actions, contributor accounting, and milestone transitions.

The server receives the Player instance directly from ProximityPrompt.Triggered, derives UserId from that instance, checks living character and interaction distance, and applies a five-second per-player contribution cooldown. Planting and seed discovery use fixed server-defined action IDs and remain one-time world interactions. Each planted plot has a repeatable watering action with a server-maintained cycle ID; its prompt rests for 12 seconds after an accepted watering before becoming available again. This prevents a single plot from being spammed while allowing late-joining players to contribute. Plot callbacks bind their own plot index, position, flower colour and cycle state; prompt event handlers likewise bind their own action records so interactions cannot bleed across plots. There is no client-to-server RemoteEvent for contribution mutations. ProjectUpdate is server-to-client only. The server derives personal contribution counts from its own contributor map before sending them to the relevant client. Plant growth is server-created and replicated as model scale and a GrowthStage attribute; the client cannot choose or advance a growth stage. Water effects are lightweight TweenService animations and bounded ParticleEmitter effects. Spatial ambience is attached to invisible anchored sound sources with distance roll-off; the background track is created locally and is not replicated as a world object.

## Audio and asset boundaries
Audio is sourced from Roblox Creator Store assets and referenced by numeric asset ID. No downloaded audio files or third-party runtime loaders are introduced. Server-owned Sounds provide spatial ambience; the local AudioController owns the soundtrack and client mute preferences. Audio asset availability and permissions must be verified in Studio for the experience owner. Visual effects use Roblox-native Parts, TweenService and ParticleEmitters; no external runtime dependencies are added.

## Trust boundaries
Clients may render replicated state. They may not authoritatively set contribution totals, rewards, milestone state, inventory, identity, or persistence records. Every interaction is checked on the server for character state, proximity, action eligibility, cooldown, and replay/duplicate behaviour.

## Persistence strategy
WP-003 deliberately keeps shared project state and personal contribution counts in server memory to prove the playable loop without prematurely implementing persistence. State resets when a server shuts down and is independent across server instances.

WP-004 will use Roblox DataStoreService for durable player and shared project state. Use MemoryStoreService only when a future design demonstrates a need for short-lived coordination. MessagingService may later notify other server instances that shared state changed; messages are hints to refresh, not the durable source of truth.

Design persistence for request budgets, throttling, bounded retries, concurrent updates, and partial failure. Shared progress must use an atomic/update-safe strategy; do not use blind read-modify-write across servers. Keep schema versions and migration rules explicit.

## Cross-server consistency
WP-003 does not claim cross-server consistency. WP-004 must make persisted shared state authoritative and ensure a server can recover by re-reading durable state if a notification is missed.

## Toolchain and testing
- Roblox Studio and Luau.
- Rojo 7.8.1, StyLua 2.7.0, Selene 0.33.0.
- Rokit 1.2.0 and Wally 0.3.2.
- TestEZ 0.4.1 as the Roblox-compatible BDD test harness for focused gameplay specifications.

TestEZ is a development-only dependency installed by Wally and mapped into ServerStorage in the test place. It is not shipped in the default runtime place. GitHub Actions installs the pinned development dependency, checks formatting/linting, and builds runtime and test places. Studio execution remains necessary for engine behaviour, multiplayer, and UI validation.

## Deployment boundary
Local Studio testing comes first. Separate development, staging, and production Roblox experiences/data scopes should be introduced before automated deployment. Production publishing always requires explicit owner approval. No publishing credentials belong in Git.
