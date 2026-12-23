# Local Development Setup

This repository uses a pinned toolchain so local development and CI use the same Rojo, StyLua, and Selene versions.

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

The committed `rokit.toml` pins:
- Rojo 7.8.1 — project sync and place builds.
- StyLua 2.7.0 — Luau formatting.
- Selene 0.33.0 — Luau linting with the Roblox standard library.

Do not run `rokit update` as part of routine setup. Tool upgrades should be deliberate changes reviewed through a pull request.

## Install the Rojo Studio plugin

After installing the toolchain, install the Rojo 7 plugin:

```sh
rojo plugin install
```

Alternatively, install the Rojo plugin from the Roblox Creator Store:
https://create.roblox.com/store/asset/13916111004/Rojo

The CLI/server and Studio plugin are separate components. Keep the plugin compatible with the pinned Rojo 7 CLI.

## Build and validate

Run these commands from the repository root:

```sh
python3 scripts/validate-repository.py
stylua --check src
selene src
mkdir -p build
rojo build -o build/LittleWorlds.rbxlx
```

The generated place file is written to `build/` and is intentionally excluded from Git.

To format Luau files after editing:

```sh
stylua src
```

Formatting changes should be reviewed and committed with the relevant source change.

## Connect to Roblox Studio

1. Open Roblox Studio and create/open a local place for development.
2. In a terminal at the repository root, run:

   ```sh
   rojo serve
   ```

3. Open the Rojo plugin in Studio and connect to the running local server.
4. Edit files under `src/`; Rojo synchronises the mapped source into the Studio data model.
5. Use Studio's play-test tools to test behaviour. Use multiple local clients when validating multiplayer behaviour.

The Rojo project currently manages the code hierarchy mapped in `default.project.json`. It does not claim that the full world, assets, or a playable game have been implemented.

## Editor support

Install the Luau language-server extension for Visual Studio Code if desired. The extension provides editor diagnostics and navigation; it is separate from the command-line formatting and lint checks in CI. Keep editor extensions updated independently and do not treat editor-only diagnostics as a replacement for CI.

## Tests

There are no gameplay modules or behaviours to unit-test yet. A Roblox-compatible test harness (for example, TestEZ) will be selected and configured alongside the first meaningful gameplay modules, rather than adding an unused test dependency to the foundation.

Until then, the required automated checks are repository validation, formatting, linting, and a Rojo place build. Studio play-testing remains necessary for Roblox engine behaviour and cannot be replaced by the headless build.

## Safety

Never place Roblox passwords, session cookies, API keys, or private account data in source files, shell history, screenshots, or commits. Use official Roblox authentication flows. Do not use production player data for local testing.
