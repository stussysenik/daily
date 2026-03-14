# AGENTS.md

## Repo Purpose

This repo versions reusable Claude Code and Codex config, plus the vendored Codex skills required to keep the baseline reproducible.

## Skills

- `land`: use when a change in this repo is ready to commit, push, or merge.
- `react-doctor`: use after React changes or during React reviews.

If a file or workflow references a skill, ensure `skills/<name>/SKILL.md` exists in this repo before relying on it.

## Guardrails

- Keep Codex baseline snapshots in `codex/` and keep docs aligned with that baseline.
- Never commit auth state, history logs, sqlite files, private tokens, or machine-only secrets.
- Keep vendored repo skills authoritative and sync them outward only when intentionally updating local agent homes.
