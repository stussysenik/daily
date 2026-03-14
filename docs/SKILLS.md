# Skills

This repo vendors the Codex skills that are currently part of the local baseline so the config snapshot does not depend on hidden local state.

## Policy

- If the repo references a skill directly, the repo must vendor that skill.
- Every vendored skill directory must contain a valid `SKILL.md`.
- Keep the vendored set tight and focused on the Codex baseline that is actually in use.

## Current Vendored Skills

- `land`: final validation, commit, push, and merge workflow guidance
- `react-doctor`: post-change React diagnostics and review helper

## Sync Flow

```bash
bash scripts/sync-skills.sh
```

That command mirrors repo-local skills into:

- `~/.codex/skills`
- `~/.agents/skills` when present

## Snapshot Scope

The wider local agent environment contains more skills than this repo vendors. This repo only snapshots the Codex-resident skills and the reusable Codex config shape.
