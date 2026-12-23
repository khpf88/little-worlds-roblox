# Repository guidance

## Product intent
Build Little Worlds as a welcoming, activity-led Roblox experience where players make small contributions to shared creative projects, see the world change, and enjoy what the community has made.

## Non-negotiable design constraints
- Design for children aged 9–14 while respecting Roblox's current age-based safety, content, communication, privacy, and moderation systems.
- Do not add custom direct messaging, unrestricted user-generated text, unrestricted free-form building, or unmoderated uploads in the initial experience.
- No punitive streaks, progress decay, artificial scarcity, forced session length, pay-to-win, gambling-like paid rewards, public wealth rankings, or financial return promises.
- Make a satisfying contribution possible in a short session. Long-running projects must be decomposed into independently rewarding tasks.
- Keep player data and shared-world mutations server-authoritative. Treat every client request as untrusted.
- Persist only data required for gameplay. Minimise collection and avoid sensitive personal information.
- Keep mobile performance, accessibility, moderation, and graceful failure in scope.

## Engineering rules
- Luau is the gameplay language. Keep shared code in src/shared, server-only logic in src/server, and client presentation/input in src/client.
- Server code owns validation, contribution accounting, milestone progression, rewards, and persistence. A client may request an action; it cannot declare success.
- Validate and rate-limit every remote request. Check distance, state, eligibility, item ownership, and replay/idempotency as relevant.
- Never trust client-supplied reward amounts, progress totals, timestamps, player identity, or asset identifiers.
- Keep persistence behind server-side data modules. Design for throttling, retries, concurrent updates, and partial failures.
- Do not build a general framework before the first playable loop proves the need.
- Prefer small, reviewable pull requests. Update docs when decisions or behaviour change.
- Never commit credentials, API keys, cookies, tokens, private account data, or secrets.
- Pin development tools and CI actions to reviewed versions or immutable references before release workflows rely on them.

## Change workflow
1. Read the relevant vision, design, architecture, and roadmap documents.
2. State intended player-facing behaviour and acceptance criteria before implementing gameplay.
3. Make one coherent change with tests or a documented reason tests are not yet applicable.
4. Run formatting, static validation, tests, and a Rojo build when configured.
5. Update the decision log and roadmap when scope or architecture changes.
6. Open a pull request; do not merge or publish without project-owner approval.

## Scope control
The first milestone is a small vertical slice, not the full long-term world. Avoid implementing future districts, marketplaces, arbitrary player structures, external services, or monetisation until separately justified and approved.
