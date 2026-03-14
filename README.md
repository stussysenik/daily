<p align="center">
  <h1 align="center">daily</h1>
  <p align="center"><strong>pocket dev environment stamp</strong></p>
  <p align="center">
    <a href="https://github.com/stussysenik/daily/releases"><img src="https://img.shields.io/github/v/release/stussysenik/daily?style=flat-square" alt="version"></a>
    <a href="https://github.com/stussysenik/daily/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="license"></a>
    <a href="https://github.com/semantic-release/semantic-release"><img src="https://img.shields.io/badge/semantic--release-e10079?logo=semantic-release&style=flat-square" alt="semantic-release"></a>
  </p>
</p>

---

Personal Claude Code dev environment with 14 skills, 6 summary commands, FlowDeck integration, and semantic releases. Drop it into any project and get a full-stack coding assistant with opinionated defaults for Flutter, React, SwiftUI, deployment, testing, and design review.

## Setup

```sh
npm install
```

This activates [Husky](https://typicode.github.io/husky/) git hooks via the `prepare` script — no extra config needed.

## Git Hooks

| Hook | Purpose |
|------|---------|
| `pre-commit` | Scans staged files for leaked secrets (AWS keys, GitHub tokens, private keys, Stripe/Slack/SendGrid keys, generic API keys) |
| `commit-msg` | Enforces [Conventional Commits](https://www.conventionalcommits.org/) via commitlint |

Commit format: `type(scope): description`

Allowed types: `feat` `fix` `docs` `style` `refactor` `perf` `test` `build` `ci` `chore` `revert`

> **Tip:** If blocked by a false positive, use `git commit --no-verify` to bypass.

## Versioning

- Pre-release dev scheme: versions follow `0.x.y-dev.N` (e.g., `0.1.0-dev.1`)
- `feat:` commits trigger a **minor** bump, `fix:` and `perf:` trigger a **patch** bump
- Breaking changes bump **minor** (capped at `0.x`) until stable `1.0.0`
- Releases are triggered manually via `workflow_dispatch` in GitHub Actions
- Do **not** manually edit `version` in `package.json` — semantic-release manages it

## Skills

| Skill | Domain | Trigger |
|-------|--------|---------|
| `deploy-to-vercel` | Deployment | "deploy my app", "push this live" |
| `design-motion-principles` | UI/Motion | review animations, transitions, hover states |
| `Flutter` | Mobile | Flutter state, rebuilds, async, navigation |
| `land` | Git Workflow | finalize, commit, push, merge |
| `react-doctor` | Code Quality | after React changes, review code |
| `vercel-react-best-practices` | React/Next | React/Next.js performance optimization |
| `vercel-composition-patterns` | React | component refactoring, compound components |
| `vercel-react-native-skills` | Mobile | React Native, Expo, mobile performance |
| `web-design-guidelines` | UI/UX | "review my UI", "check accessibility" |
| `swiftui-pro` | Apple/iOS | SwiftUI code review, iOS 26+, Swift 6.2+ |
| `find-skills` | Discovery | "find a skill for X", extend capabilities |
| `testing-harness` | Testing | Playwright, Cypress, Vitest patterns |
| `keybindings-help` | Config | customize keyboard shortcuts, rebind keys |
| `openspec` | Spec Management | proposals, specs, architecture changes |

## Commands

| Command | Usage |
|---------|-------|
| `/stats` | Token counts, costs, cache savings |
| `/summary` | Daily engineering journal |
| `/summary-quick` | Compact daily summary |
| `/summary-range` | Work summaries across date range |
| `/summary-pick` | Browse activity log dates with stats |
| `/summary-history` | Show all available activity dates |

## FlowDeck CLI

Quick reference for the [FlowDeck](https://flowdeck.studio) simulator used for visual verification.

```sh
# Install
curl -sSL https://flowdeck.studio/install.sh | sh

# Setup
flowdeck config set -w App.xcworkspace -s App -S "iPhone 16"

# Day-to-day
flowdeck build          # compile
flowdeck run            # launch simulator
flowdeck test           # run test suite
flowdeck clean          # nuke derived data
flowdeck context --json # dump project context
```

## Workflow

The `CLAUDE.md` encodes a **visual-first feedback loop**:

1. **Design** — research docs and community patterns
2. **Build** — run 5 parallel agents across Presentation, State, Data, Storage, and Sync layers
3. **Verify** — FlowDeck simulator for visual confirmation
4. **Test** — unit tests, then end-to-end tests
5. **Ship** — semantic commits trigger automated releases

## License

[MIT](LICENSE)
