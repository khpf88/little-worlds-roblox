# Environment and Gameplay Enhancements

This note records the WP-003 immersion and clarity additions. The changes use Roblox-native geometry, TweenService, ParticleEmitters, ProximityPrompts and Creator Store audio; they add no external runtime package or downloaded asset bundle.

## Skygarden identity and visual feedback

The approved direction is **Little Worlds: The Skygarden — A World We Build Together**. The central community project is to restore the Skygarden around the Skyheart Tree. The progress HUD is now a compact upper-left panel, away from the centre of the play view. Its language refers to Skyheart contributions and shared growth.

The existing four satellite-island approaches now have wooden entrance gateways with destination plaques: Discovery Grove, Crystal Springs, Gardener’s Cottage and Gathering Pavilion. Their older informational signs remain as secondary landmarks. The main hub sign identifies the Heart of the Skygarden.

At the second shared milestone, a grouped Skyheart Tree landmark appears with a warm luminous core. At the third milestone, the core brightens and enlarges and emits a restrained sparkle-mote effect while the existing pond milestone remains. These are server-created effects driven by shared contribution milestones.

The six planting plots now offer five curated species: Daisy, Sunflower, Bluebell, Lavender and Starflower. Each species has a distinct petal/flower-cluster treatment and colour; two plots offer Daisy. Species remain predefined and server-selected by plot. There is no harvest, inventory, scarcity or paid unlock loop.

## Living water

- Waterfall Isle now has an identifiable upper source, falling translucent curtain, seven irregular moving water ribbons, an impact pool, splash particles, light mist and a downstream outflow channel.
- Expanding ripple rings animate the waterfall pool and the community pond unlocked at milestone 3.
- Watering a flower emits a short-lived sparkle burst.
- The animation uses anchored parts, tweens and bounded particle rates rather than a physics fluid simulation. This keeps the effect predictable and comparatively inexpensive.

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
- Waterfall Lookout: explains the source → cascade → pool → outflow sequence.
- Cottage bench: opens the Garden Nature Journal guidance.
- Gathering Isle community table: explains the project, destinations and 4 / 10 / 15 contribution milestones.

These are informational ProximityPrompts. They do not create contributions, rewards, inventory or rankings.

## Audio assets and attribution

Audio is selected from the Roblox Creator Store and referenced by asset ID. The Creator Store's audio catalogue includes free-to-use audio assets; actual loading and experience access still need to be verified in Studio.

| Purpose | Asset | Creator / publisher | Asset ID |
|---|---|---|---:|
| Local looping soundtrack | Peaceful Meadow (Ambient Piano) | APMOfficial | `9038197447` |
| Discovery Grove birds and light breeze | Morning Forest Birds 6 (SFX) | Pro Sound Effects | `9116970949` |
| Waterfall spatial ambience | Waterfall Steady Stream 1 (SFX) | Pro Sound Effects | `9120552550` |
| Cottage wind chimes | Wind Chimes 4 (SFX) | Pro Sound Effects | `9120750810` |
| Main garden breeze layer | Wind Ambience | s_onadow | `8202539690` |

The background track is created locally by `AudioController.client.luau`. Spatial sounds are attached to invisible anchored sources and use distance roll-off. The Music and Nature controls independently mute the local soundtrack and all server-tagged ambience sounds. No audio files are downloaded or uploaded by the project.

Creator Store references:
- [Peaceful Meadow](https://create.roblox.com/store/asset/9038197447)
- [Morning Forest Birds 6](https://create.roblox.com/store/asset/9116970949)
- [Waterfall Steady Stream 1](https://create.roblox.com/store/asset/9120552550)
- [Wind Chimes 4](https://create.roblox.com/store/asset/9120750810)
- [Wind Ambience](https://create.roblox.com/store/asset/8202539690)

## Studio verification checklist

Headless Rojo builds and linting cannot prove engine playback, animation appearance, or sound permission. Verify these items in Roblox Studio before owner acceptance:

- [ ] The upper spring visibly meets the falling sheet; the sheet meets the impact pool; the outflow visibly leaves the pool.
- [ ] Falling ribbons move continuously without visible gaps or distracting resets.
- [ ] Pool and milestone pond ripples expand and fade; splash and mist particle density remains subtle.
- [ ] A new plant is visibly smaller than a mature plant.
- [ ] Three accepted waterings advance the plant through all stages and the final flower remains mature after later waterings.
- [ ] The plant-stage label remains legible and does not obstruct interaction.
- [ ] Woodland birds, waterfall flow, cottage chimes and the garden breeze are audible only near their intended areas and fade with distance.
- [ ] The soundtrack loops at a comfortable low volume.
- [ ] Music and Nature controls independently mute and restore their audio layers.
- [ ] Creator Store assets load for the experience owner; no permission or moderation errors appear in Output.
- [ ] Mobile controls remain reachable and do not obscure important play space.
- [ ] Multiple local clients see the same server-created plant growth and water effects.

Audio IDs are implementation selections, not a claim that playback has already been verified. Replace an asset only through a reviewed change if Roblox reports access or moderation problems.
