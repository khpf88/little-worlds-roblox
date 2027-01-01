# Local Development Setup

This repository uses a pinned toolchain so local development and CI use the same Rojo, StyLua, Selene, and Wally versions.

## Prerequisites
- A Roblox account with access to Roblox Studio.
- Roblox Studio installed.
- Git.
- Visual Studio Code or another Luau-capable editor.
- Rokit 1.2.0 or a compatible later release.

Roblox Studio is installed and updated through Roblox. It is not managed by Rokit.

## Install the toolchain
Install Rokit using its official instructions:
- macOS/Linux: https://github.com/rojo-rbx/rokit#installation
- Windows: https://github.com/rojo-rbx/rokit#installation

From the repository root, install the exact project tools:

```sh
rokit install
```

The committed rokit.toml pins Rojo 7.8.1, StyLua 2.7.0, Selene 0.33.0, and Wally 0.3.2.

Install the TestEZ development dependency:

```sh
wally install
```

Wally installs TestEZ 0.4.1 into DevPackages. DevPackages is generated and excluded from Git. The exact TestEZ version is pinned in wally.toml.

Do not run rokit update or wally update during routine setup. Tool and package upgrades should be deliberate reviewed changes.

## Install the Rojo Studio plugin
After installing the toolchain, install the Rojo 7 plugin:

```sh
rojo plugin install
```

Alternatively, install the Rojo plugin from the Roblox Creator Store:
https://create.roblox.com/store/asset/13916111004/Rojo

## Build and validate
Run these commands from the repository root:

```sh
python3 scripts/validate-repository.py
wally install
stylua --check src tests
selene src tests
mkdir -p build
rojo build -o build/LittleWorlds.rbxlx
rojo build test.project.json -o build/LittleWorldsTests.rbxlx
```

The generated place files are written to build/ and excluded from Git. The default place excludes TestEZ and test specifications; the separate test place maps them into ServerStorage.

To format Luau files:

```sh
stylua src tests
```

## Connect to Roblox Studio
1. Open Roblox Studio and create/open a local place for development.
2. Run `rojo serve` for the runtime project, or `rojo serve test.project.json` for the test project.
3. Open the Rojo plugin in Studio and connect to the running local server.
4. Edit files under src/; Rojo synchronises them into Studio.
5. Use Studio play-test tools. Use multiple local clients to validate shared in-server contributions and milestone updates.

## Run the TestEZ specifications
Build/sync the test project after running `wally install`. In Roblox Studio, open the test place and run this from the Command Bar in a server context:

```lua
local testez = require(game.ServerStorage.DevPackages.TestEZ)
local results = testez.TestBootstrap:run({ game.ServerStorage.Tests })
print(results)
```

The focused TestEZ specifications cover contribution validation, replay protection, invalid categories/actions, contributor accounting, milestone transitions, repeatable watering-cycle IDs, continued contributions after the final visual milestone, and the four-stage PlantGrowth progression. The environment enhancement Studio checklist is documented in [Environment and Gameplay Enhancements](ENVIRONMENT-AND-GAMEPLAY-ENHANCEMENTS.md). A successful headless build does not prove engine behaviour; Studio execution remains necessary.

## Safety
Never place Roblox passwords, session cookies, API keys, or private account data in source files, shell history, screenshots, or commits. Use official Roblox authentication flows. Do not use production player data for local testing.
