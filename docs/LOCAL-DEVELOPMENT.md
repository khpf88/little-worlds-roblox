# Local Development Setup

This document describes the intended workflow. Exact installation commands and pinned versions will be added in WP-002 after checking current official tool documentation.

## Prerequisites
- A Roblox account with access to Roblox Studio.
- Roblox Studio installed.
- Git.
- Visual Studio Code or another Luau-capable editor.
- Rojo for file-based project sync.
- Rokit to install/pin project tools once the manifest is established.

## Planned workflow
1. Clone the repository.
2. Install the exact tool versions pinned by the project.
3. Open the repository in the editor.
4. Start Roblox Studio and connect the Rojo project.
5. Make code changes in the repository.
6. Format and validate changes.
7. Test in Studio, including multi-client behaviour where applicable.
8. Commit to a short-lived branch and open a pull request.

## Current foundation state
The initial repository contains architecture and planning documents plus a Rojo project mapping. Gameplay modules and a complete local tool manifest are not yet present. Do not infer that the game is runnable or deployable from the presence of the project file.

## Safety
Never place Roblox passwords, session cookies, API keys, or private account data in source files, shell history, screenshots, or commits. Use official Roblox authentication flows. Do not use production player data for local testing.
