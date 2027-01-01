#!/usr/bin/env python3
"""Small dependency-free checks for the repository foundation."""

from __future__ import annotations

import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
REQUIRED_FILES = (
    "README.md",
    "AGENTS.md",
    "CONTRIBUTING.md",
    "docs/GAME-VISION.md",
    "docs/GAME-DESIGN.md",
    "docs/TECHNICAL-ARCHITECTURE.md",
    "docs/ROADMAP.md",
    "docs/LOCAL-DEVELOPMENT.md",
    "docs/DECISION-LOG.md",
    "default.project.json",
    "stylua.toml",
    "rokit.toml",
    "selene.toml",
    "wally.toml",
    "test.project.json",
    "tests/ProjectProgress.spec.luau",
    "testez.yml",
)
EXCLUDED_DIRS = {
    ".git",
    "build",
    "DevPackages",
    "node_modules",
    ".rokit",
    "__pycache__",
}


def main() -> int:
    errors: list[str] = []
    for relative in REQUIRED_FILES:
        if not (ROOT / relative).is_file():
            errors.append(f"Missing required file: {relative}")

    project_file = ROOT / "default.project.json"
    if project_file.is_file():
        try:
            project = json.loads(project_file.read_text(encoding="utf-8"))
            if project.get("name") != "LittleWorlds":
                errors.append("default.project.json: project name must be LittleWorlds")
            if project.get("tree", {}).get("$className") != "DataModel":
                errors.append("default.project.json: root must be a DataModel")
        except (json.JSONDecodeError, OSError) as exc:
            errors.append(f"default.project.json: {exc}")

    for path in ROOT.rglob("*"):
        if not path.is_file():
            continue
        if any(part in EXCLUDED_DIRS for part in path.relative_to(ROOT).parts):
            continue

        try:
            content = path.read_text(encoding="utf-8")
        except (UnicodeDecodeError, OSError):
            continue

        if content and not content.endswith("\n"):
            errors.append(f"{path.relative_to(ROOT)}: missing final newline")

    if errors:
        print("\n".join(f"ERROR: {error}" for error in errors))
        return 1

    print("Repository foundation validation passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
