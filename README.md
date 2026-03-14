<p align="center">
  <h1 align="center">daily</h1>
  <p align="center"><strong>pocket dev environment stamp</strong></p>
  <p align="center"><em>one repo, every editor, zero config drift</em></p>
  <p align="center">
    <a href="https://github.com/stussysenik/daily/releases"><img src="https://img.shields.io/github/v/release/stussysenik/daily?style=flat-square" alt="version"></a>
    <a href="https://github.com/stussysenik/daily/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="license"></a>
    <a href="https://github.com/semantic-release/semantic-release"><img src="https://img.shields.io/badge/semantic--release-e10079?logo=semantic-release&style=flat-square" alt="semantic-release"></a>
    <img src="https://img.shields.io/badge/node-%3E%3D18-brightgreen?style=flat-square&logo=node.js" alt="node >= 18">
  </p>
</p>

---

Personal Claude Code dev environment with 14 skills, 6 summary commands, FlowDeck integration, and semantic releases. Drop it into any project and get a batteries-included coding assistant with opinionated defaults for Flutter, React, SwiftUI, deployment, testing, and design review.

```sh
git clone https://github.com/stussysenik/daily.git && cd daily && npm install
```

## Architecture

```mermaid
flowchart TD
    A["daily repo"] --> B{Editor / Agent}
    B -->|Terminal| C["Claude Code CLI"]
    B -->|VS Code| D["Claude Code Extension"]
    B -->|Zed| E["Claude Code via ACP"]
    B -->|Codex CLI| F["OpenAI Codex"]
    C --> G["CLAUDE.md"]
    D --> G
    E --> G
    F --> H[".codex/config.toml"]
    G --> I["14 Skills + 6 Commands"]
    H --> I
    I --> J["FlowDeck Visual Verify"]
    J --> K["Husky: Secrets + Commits"]
    K --> L["semantic-release"]
```

## Setup

> **Note:** Requires Node.js 18+.

```sh
npm install
```

This activates [Husky](https://typicode.github.io/husky/) git hooks via the `prepare` script — no extra config needed.

## Editor & Agent Setup

Pick your editor, follow the steps, and you're good to go.

### OpenAI Codex CLI

Config lives at `.codex/config.toml` (project-level) or `~/.codex/config.toml` (user-level). CLI flags override both.

```toml
# .codex/config.toml
model = "o4-mini"
approval_policy = "on-request"

[mcp_servers.context7]
command = "npx"
args = ["-y", "@upstash/context7-mcp"]
```

> **Tip:** Project config takes precedence over user config. CLI flags override everything.

See the full [Codex config reference](https://developers.openai.com/codex/config-reference/) for all options.

### Zed

1. Open the agent panel: `cmd-?` (macOS) or `ctrl-?` (Linux)
2. Click **+** → select **Claude Code**
3. Runs alongside other ACP-compatible agents in the same panel

See [Zed ACP docs](https://zed.dev/acp/agent/claude-code) for details.

### VS Code

1. Install the CLI globally:
   ```sh
   npm install -g @anthropic-ai/claude-code
   ```
2. Authenticate — run `claude` in your terminal and follow the prompts
3. Install the extension — search **"Claude Code"** in the Extensions panel

See [VS Code setup guide](https://code.claude.com/docs/en/vs-code) for details.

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

Fourteen built-in skills covering mobile, web, deployment, testing, and design review.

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

The `CLAUDE.md` encodes a **visual-first feedback loop** (see the [Architecture](#architecture) diagram above):

1. **Design** — research docs and community patterns
2. **Build** — run 5 parallel agents across Presentation, State, Data, Storage, and Sync layers
3. **Verify** — FlowDeck simulator for visual confirmation
4. **Test** — unit tests, then end-to-end tests
5. **Ship** — semantic commits trigger automated releases

## License

[MIT](LICENSE)
