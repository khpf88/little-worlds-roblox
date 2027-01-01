# Environment and Gameplay Enhancements

This note records the WP-003 immersion and clarity additions. The changes use Roblox-native geometry, TweenService, ParticleEmitters, ProximityPrompts and Creator Store audio; they add no external runtime package or downloaded asset bundle.

## Skygarden identity and visual feedback

The approved direction is **Little Worlds: The Skygarden — A World We Build Together**. The central community project is to restore the Skygarden around the Skyheart Tree. The progress HUD is now a compact upper-left panel, away from the centre of the play view. Its language refers to Skyheart contributions and shared growth.

The existing four satellite-island approaches now have wooden entrance gateways with destination plaques: Discovery Grove, Crystal Springs, Gardener’s Cottage and Gathering Pavilion. Their older informational signs remain as secondary landmarks. The main hub sign identifies the Heart of the Skygarden.

The Skyheart now has three visible shared-progress states. At 4 contributions, roots, trunk, branches and first buds awaken. At 10, a broad green canopy and warm luminous heart appear. At 15, the canopy expands into a mature flowering crown with glowing blossoms, floating lights and sparkle motes; the garden pond also appears. These are server-created effects driven by the shared contribution state.

The six planting plots now offer five curated species: Daisy, Sunflower, Bluebell, Lavender and Starflower. Each species has a distinct petal/flower-cluster treatment and colour; two plots offer Daisy. Species remain predefined and server-selected by plot. There is no harvest, inventory, scarcity or paid unlock loop.

## Living water

- Crystal Springs now has an identifiable upper source, falling translucent curtain, seven irregular moving water ribbons, an impact pool and an upper outflow channel that reaches the island rim. A second four-ribbon cascade drops below the island into a lower cloudfall pool and outflow. Ripples mark the upper spring, impact pool and lower pool; splash particles and light mist reinforce the water path.
- Expanding ripple rings animate the waterfall pool and the community pond unlocked at milestone 3.
- Watering a flower emits a short-lived sparkle burst.
- The animation uses anchored parts, tweens and bounded particle rates rather than a physics fluid simulation. This keeps the effect predictable and comparatively inexpensive.

## Day/night and wildlife

The server advances `Lighting.ClockTime` by 0.1 hours every five seconds, producing a twenty-minute cycle. Keyframed ambient, outdoor ambient, fog and Atmosphere properties transition through sunrise, daytime, sunset and a softly lit night. This is an ambient world effect, not a timed gameplay requirement.

Four low-part-count stylized birds follow a bounded route between island habitats. They pause near the Skyheart and check for nearby players; an approaching player causes them to leave rather than remain perched. This is a visual ambience system, not a collectible or gameplay objective.

## Contribution-led plant growth

Every planted plot starts with a small **Seedling**. Each accepted watering advances one stage:

1. Seedling
2. Young Plant
3. Growing
4. In Bloom

The stage and scale are server-controlled by `PlantGrowth`. Three accepted waterings reach full bloom. Later waterings remain valid cooperative contributions but do not grow the flower beyond its mature stage. Growth has no elapsed-time requirement, offline timer, decay or punishment for leaving the game. WP-003 state remains in-memory and resets when the server shuts down.

## Landmark interactions

- Welcome board: repeats the initial plant / water / explore guide.
- Discovery Grove sign: explains the hidden-seed search.
- Crystal Springs lookout: explains the upper spring, first cascade, impact pool, island-rim outflow, lower cloudfall and lower pool.
- Cottage bench: opens the Garden Nature Journal guidance.
- Gathering Pavilion community table: explains the project, destinations and 4 / 10 / 15 contribution milestones.

These are informational ProximityPrompts. They do not create contributions, rewards, inventory or rankings.

## Audio assets and attribution

Audio is selected from the Roblox Creator Store and referenced by asset ID. The Creator Store's audio catalogue includes free-to-use audio assets; actual loading and experience access still need to be verified in Studio.

| Purpose | Asset | Creator / publisher | Asset ID |
|---|---|---|---:|
| Local ambient soundtrack | Peaceful Meadow (Ambient Piano) | APMOfficial | `9038197447` |
| Selectable ambient soundtrack | Aurora (Ambient Piano) | APMOfficial | `9038195819` |
| Selectable ambient soundtrack | Beginnings (Chill Ambient Electronic) | APMOfficial | `9042293789` |
| Selectable ambient soundtrack | Spirit Warmth (Chill Ambient Electronic) | APMOfficial | `9042295159` |
| Discovery Grove birds and light breeze | Morning Forest Birds 6 (SFX) | Pro Sound Effects | `9116970949` |
| Waterfall spatial ambience | Waterfall Steady Stream 1 (SFX) | Pro Sound Effects | `9120552550` |
| Cottage wind chimes | Wind Chimes 4 (SFX) | Pro Sound Effects | `9120750810` |
| Main garden breeze layer | Wind Ambience | s_onadow | `8202539690` |

The local `AudioController.client.luau` offers four Creator Store tracks: Peaceful Meadow, Aurora, Beginnings and Spirit Warmth. Previous/Next, Shuffle, Pause/Resume, Music mute and Nature mute controls are provided; track changes crossfade and playback advances automatically at the end of a track. Spatial sounds are attached to invisible anchored sources and use distance roll-off. The Music and Nature controls independently mute the local soundtrack and all server-tagged ambience sounds. No audio files are downloaded or uploaded by the project. Roblox documents Creator Store audio as free-to-use for creators, but the owner must still verify that these particular assets load for this experience in Studio.

Creator Store references:
- [Peaceful Meadow](https://create.roblox.com/store/asset/9038197447)
- [Aurora](https://create.roblox.com/store/asset/9038195819)
- [Beginnings](https://create.roblox.com/store/asset/9042293789)
- [Spirit Warmth](https://create.roblox.com/store/asset/9042295159)
- [Morning Forest Birds 6](https://create.roblox.com/store/asset/9116970949)
- [Waterfall Steady Stream 1](https://create.roblox.com/store/asset/9120552550)
- [Wind Chimes 4](https://create.roblox.com/store/asset/9120750810)
- [Wind Ambience](https://create.roblox.com/store/asset/8202539690)

## Studio verification checklist

Headless Rojo builds and linting cannot prove engine playback, animation appearance, or sound permission. Verify these items in Roblox Studio before owner acceptance:

- [ ] The upper spring visibly meets the first cascade and impact pool; the upper outflow meets the island rim; the lower cascade reaches the cloudfall pool and lower outflow.
- [ ] Falling ribbons move continuously without visible gaps or distracting resets.
- [ ] Pool and milestone pond ripples expand and fade; splash and mist particle density remains subtle.
- [ ] A new plant is visibly smaller than a mature plant.
- [ ] Three accepted waterings advance the plant through all stages and the final flower remains mature after later waterings.
- [ ] The plant-stage label remains legible and does not obstruct interaction.
- [ ] Woodland birds, waterfall flow, cottage chimes and the garden breeze are audible only near their intended areas and fade with distance.
- [ ] All four soundtrack tracks load and play at a comfortable low volume; Next, Previous, Shuffle, Pause/Resume and automatic track advance work; track changes crossfade smoothly.
- [ ] Music and Nature controls independently mute and restore their audio layers.
- [ ] Creator Store assets load for the experience owner; no permission or moderation errors appear in Output.
- [ ] Mobile controls remain reachable and do not obscure important play space.
- [ ] Multiple local clients see the same server-created plant growth, Skyheart stages, birds and water effects.
- [ ] The twenty-minute day/night cycle transitions smoothly; the moon and stars are visible at night, and routes remain readable.

Audio IDs are implementation selections, not a claim that playback has already been verified. Replace an asset only through a reviewed change if Roblox reports access or moderation problems.
