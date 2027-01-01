# Little Worlds

A community-driven Roblox experience where players collaborate to create, explore, and enjoy a shared evolving world.

> A World We Build Together.

## Project status

WP-001 repository foundation and WP-002 toolchain/local Studio workflow are complete. WP-003 delivered the first playable, and WP-003A is evolving it into **Little Worlds: The Skygarden — A World We Build Together**, a five-island archipelago connected by four walkable bridges. The community restores the Skygarden around the Skyheart Tree.

The existing five-island layout remains: Heart of the Skygarden, Discovery Grove, Crystal Springs, Gardener’s Cottage and Gathering Pavilion. Players can plant five curated flower species, discover hidden seeds, and repeatedly water planted flowers so late-joining players can still contribute. Each accepted action advances shared Skyheart progress: the tree awakens, grows a broad canopy, and reaches a mature flowering stage at 4, 10 and 15 contributions. The world includes a twenty-minute day/night cycle, small bird flocks that travel between islands, a multi-level Crystal Springs waterfall and lower cloudfall pool, location-based nature sounds, and selectable ambient music. A first contribution earns the non-financial Garden Helper title. Shared progress and recognition are server-authoritative within each running server. Durable persistence and cross-server consistency remain WP-004 scope.

The environment is generated from Roblox Terrain and native Parts/Materials by the server bootstrap. Terrain provides textured rock strata; an anchored Grass-material Part preserves the exact walkable surface elevation, while Parts provide tapered undersides, bridges, paths, buildings, vegetation and curated details. This keeps the prototype reproducible from GitHub without requiring external runtime assets or manual Studio assembly.

## Product principles

- A meaningful contribution should be possible in a short play session.
- Progress persists without streaks, decay, punitive timers, or pressure to return.
- The world is built through cooperative, non-competitive participation.
- Gameplay rewards are not financial promises; no Robux return is promised for contributions.
- Server-side systems own authoritative progress, rewards, and persistent mutations.
- Child safety, moderation, accessibility, performance, and mobile usability are design constraints from the start.

## Getting started

See [Local Development Setup](docs/LOCAL-DEVELOPMENT.md) for pinned tool installation, TestEZ setup, formatting, linting, Rojo builds, Studio sync, and tests. Roblox Studio and a Roblox account are required to run the experience. Never commit credentials, API keys, session cookies, or private account data.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the reviewable development workflow.

## Project documentation

- [Game vision](docs/GAME-VISION.md)
- [First playable design](docs/GAME-DESIGN.md)
- [Technical architecture](docs/TECHNICAL-ARCHITECTURE.md)
- [Roadmap](docs/ROADMAP.md)
- [Decision log](docs/DECISION-LOG.md)
- [Environment and gameplay enhancements](docs/ENVIRONMENT-AND-GAMEPLAY-ENHANCEMENTS.md)
