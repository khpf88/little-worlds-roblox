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

The Rojo project mapping is defined in default.project.json. Keep server-only modules out of replicated containers. Shared modules must not contain secrets or privileged logic.

## First-slice module responsibilities
- **Activity definitions:** curated activity identifiers, parameters, and contribution categories.
- **Contribution service (server):** validates an activity result and records an eligible contribution.
- **Project progress service (server):** computes milestone progress and performs valid state transitions.
- **Reward service (server):** grants approved rewards once, with duplicate protection.
- **World presentation (client/server):** applies curated visual states from authoritative project state.
- **Player data service (server):** loads and saves the minimum required player profile.
- **Shared project data (server):** coordinates durable community progress across server instances.

These are logical responsibilities, not a mandate to create a large service framework immediately. Start with the smallest modules that keep authority and responsibilities clear.

## Trust boundaries
Clients may request actions and render replicated state. They may not authoritatively set contribution totals, rewards, milestone state, inventory, identity, or persistence records.

Every remote request must be validated for type, bounds, rate, player state, proximity, eligibility, and replay/duplicate behaviour as applicable. Server code derives player identity from the Roblox Player instance, not from a client argument.

## Persistence strategy
Use Roblox DataStoreService for durable player and shared project state. Use MemoryStoreService only when a future design demonstrates a need for short-lived coordination. MessagingService may later notify other server instances that shared state changed; messages are hints to refresh, not the durable source of truth.

Design for request budgets, throttling, retries with bounds, concurrent updates, and partial failure. Shared progress must use an atomic/update-safe strategy; do not use blind read-modify-write across servers. Keep schema versions and migration rules explicit. Test failure and retry behaviour before production use.

## Cross-server consistency
All live server instances represent the same logical world. Persisted shared state is authoritative. MessagingService can reduce propagation latency, but a server must be able to recover by re-reading durable state if a notification is missed.

## Toolchain direction
- Roblox Studio and Luau.
- Rojo for syncing a file-based project with Studio.
- Rokit for installing/pinning project tools, subject to validating the current official configuration format before adding a manifest.
- StyLua for formatting.
- Luau LSP for editor support.
- TestEZ or an equivalent Roblox-compatible test harness after the first modules are introduced.
- GitHub Actions for repository validation and later build automation.

Tool versions, action revisions, and exact install commands must be verified and pinned in a dedicated toolchain task. Do not add unverified third-party action references or claim a CI build is a Roblox release.

## Deployment boundary
Local Studio testing comes first. Separate development, staging, and production Roblox experiences/data scopes should be introduced before automated deployment. Production publishing always requires explicit owner approval. No publishing credentials belong in Git.
