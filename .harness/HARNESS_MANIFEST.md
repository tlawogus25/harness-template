# HARNESS_MANIFEST.md

## Harness Version

v1.1.0

## Purpose

This manifest defines the canonical file set for the Slack-based semi-automated development harness.

Agents must not invent, rewrite, localize, simplify, or improve canonical harness files unless the user explicitly requests a harness version update.

## Canonical Files

These files must be identical across all repositories using this harness version:

- `CLAUDE.md`
- `AGENTS.md`
- `.harness/HARNESS_VERSION`
- `.harness/HARNESS_MANIFEST.md`
- `.harness/HARNESS_CONTRACT.md`
- `.harness/role_modes.md`
- `.harness/gates/*.md`
- `.harness/templates/*.md`

## Project-Specific Files

These files are intentionally project-specific:

- `.harness/project.profile.md`
- `.harness/domain.profile.md`
- `.harness/quality.profile.md`
- `.harness/security.profile.md`
- `.harness/testing.profile.md`
- `.harness/deploy.profile.md`

## Optional Deploy File

This file is installed only for deployable repositories:

- `.github/workflows/deploy-manual.yml`

## Runtime Folders

These folders are used during development runs:

- `.harness/intake/`
- `.harness/exchange/`
- `.harness/archive/`

## Install Rule

A harness install must copy canonical files from the canonical harness source.

Agents must not generate alternative harness files from memory.

If canonical source access fails, report `[HARNESS_HOLD]`.
