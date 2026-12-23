# First Playable — Game Design

## Working title
**Little Worlds: The First Masterpiece**

The first playable is a deliberately small vertical slice used to validate the core loop. The exact theme and project landmark remain open; the giant magical tree is an example, not an approved requirement.

## Experience footprint
- One compact floating island.
- One shared community project with a small number of visible stages.
- One simple personal garden or display space, only if it does not delay the shared loop.
- A small set of curated activities and rewards.
- Multiplayer presence across Roblox server instances, with shared persistent project state.

## Core loop
1. Spawn at a clear, welcoming hub.
2. See the current community project and a few available activities.
3. Select a short activity such as planting, gathering a resource, or discovering a hidden object.
4. Server validates the action and records an eligible contribution.
5. Show immediate feedback: animation, sound, progress response, or a small visual change.
6. At defined milestones, reveal a curated world-state change.
7. Let players explore and enjoy the result.

## Contribution design
Use a small number of distinct contribution categories so players with different preferences can participate. Candidate categories are **create**, **discover**, and **help**. Final actions and balancing are to be defined during gameplay prototyping.

Contribution must not be a contest of time online, clicks per minute, spending, or raw volume. Avoid a public leaderboard. Recognition should communicate participation and variety rather than rank children against one another.

## Rewards
Potential first-slice rewards: contribution points for in-game unlocks, a small cosmetic collection, badges, titles, and a personal contribution record. Rewards must be granted by the server and be idempotent.

Do not promise Robux, cash, transferable assets, marketplace royalties, or financial returns to players. Any future creator collaboration or marketplace activity requires separate policy, eligibility, moderation, and commercial review.

## Project lifecycle
A project has explicit states such as planned, active, completed, and archived. Milestones map to curated world changes. The server owns the state transition. The client displays it.

For the first slice, keep the project bounded and avoid unlimited placement. Later projects may use permanent landmarks, rotating exhibitions, or personal spaces, but those systems are not required now.

## Persistence expectations
- Player progress and earned rewards survive reconnects.
- Shared project progress is consistent across server instances.
- A player may return after days away without losing progress.
- Duplicate or retried requests must not award duplicate contributions or rewards.
- Persistence failures must fail safely and communicate a recoverable state; never show an unconfirmed write as durable.

## First-slice acceptance criteria
1. A new player can identify an activity without lengthy instructions.
2. A meaningful contribution can be made within approximately five minutes.
3. The action produces clear feedback.
4. Multiple players can contribute to the same project.
5. A milestone visibly changes the environment.
6. Player and shared progress persist across sessions and server instances.
7. Repeated or manipulated client requests cannot duplicate rewards or corrupt progress.
8. The experience is usable on mobile and desktop.
9. Leaving for days does not cause progress decay or punishment.
10. Players can enjoy the result without being required to keep contributing.

These are product acceptance targets, not claims about every child's attention span or behaviour.

## Explicitly out of scope
- Multiple districts and a large open world.
- Arbitrary player-built structures or unrestricted public text.
- Custom chat, DMs, external accounts, or social networking.
- Marketplace items, monetisation, Robux payouts, or revenue sharing.
- Complex trading, pets, crafting economies, or competitive rankings.
- Public production launch before safety, performance, and persistence review.
