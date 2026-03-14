<!-- OPENSPEC:START -->
# OpenSpec Instructions

These instructions are for AI assistants working in this project.

Always open `@/openspec/AGENTS.md` when the request:
- Mentions planning or proposals (words like proposal, spec, change, plan)
- Introduces new capabilities, breaking changes, architecture shifts, or big performance/security work
- Sounds ambiguous and you need the authoritative spec before coding

Use `@/openspec/AGENTS.md` to learn:
- How to create and apply change proposals
- Spec format and conventions
- Project structure and guidelines

Keep this managed block so 'openspec update' can refresh the instructions.

<!-- OPENSPEC:END -->

## Workflow

- Role: staff growth product designer before official release
- Always test visually via FlowDeck simulator first — fully running, visually verified
- Use Twitter/X to research docs, use cases, and community patterns before implementation
- At start of each session: launch 5x systems engineering parallel agents working across layers (Presentation, State, Data, Storage, Sync) with 3D relationship awareness
- Iterate: visual feedback loop → unit testing → end-to-end testing
- Code should provide learner's value — educational doc comments that teach Flutter, SRS, and architecture patterns

## Repo Purpose

Version reusable Claude Code guidance plus the current Codex baseline snapshot for this environment.

## Codex Baseline Rules

- Keep reusable Codex config snapshots in `codex/`.
- If a workflow or doc references a skill, the matching `skills/<name>/SKILL.md` must exist in this repo.
- Do not commit auth files, history logs, sqlite files, or other machine-only Codex state.
- Update `README.md` when the Codex baseline changes materially.

## Git Hooks (Husky)

Run `npm install` to activate hooks via the `prepare` script.

- **commit-msg hook**: Enforces [Conventional Commits](https://www.conventionalcommits.org/) via commitlint.
  Format: `type(scope): description` — e.g., `feat: add login page`, `fix(auth): handle expired tokens`
  Allowed types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`
- **pre-commit hook**: Scans staged files for leaked secrets (AWS keys, GitHub tokens, private keys, Stripe/Slack/SendGrid keys, generic API keys).
  If blocked by a false positive, use `git commit --no-verify` to bypass.

## Versioning Strategy

- Pre-release dev scheme: versions follow `0.x.y-dev.N` (e.g., `0.1.0-dev.1`)
- semantic-release auto-bumps based on commit types (`feat:` = minor, `fix:` = patch)
- Breaking changes = minor bumps (capped at 0.x) until stable release
- Do NOT manually edit `version` in `package.json` — semantic-release manages it
- Release workflow is triggered manually via `workflow_dispatch`

## Plan Diagrams — Dispatch Registry

Every plan MUST include ONE mermaid diagram after the Context section. Pick the diagram using first-match:

| ID | Type | Trigger: use when prompt says... | Syntax |
|----|------|----------------------------------|--------|
| **M01** | Flowchart | "flow", "process", "pipeline", "workflow", "architecture", "system", "deploy", "how it works" | `flowchart TD` or `LR` |
| **M02** | Mindmap | "implement", "build", "refactor", "plan", "task", "breakdown", "feature" | `mindmap` |
| **M03** | Sequence | "interaction", "API call", "debug", "trace", "request/response", "between services" | `sequenceDiagram` |
| **M04** | ER Diagram | "schema", "database", "entity", "relationship", "data model", "tables" | `erDiagram` |
| **M05** | State | "state", "lifecycle", "status", "transition", "phase", "order states" | `stateDiagram-v2` |
| **M06** | Gantt | "timeline", "roadmap", "schedule", "milestone", "sprint", "phases over time" | `gantt` |
| **M07** | Class | "class", "interface", "inheritance", "OOP", "type hierarchy" | `classDiagram` |
| **M08** | Git Graph | "branching", "merge strategy", "git flow", "release branches" | `gitGraph` |

**Decision rule**: Scan M01→M08 in order. Use the FIRST match. If nothing matches, default to **M01**.

### Skeletons

**M01** `flowchart TD` (or `LR` for processes)
```mermaid
flowchart TD
    A[Input] --> B{Decision}
    B -->|Yes| C[Action A]
    B -->|No| D[Action B]
```

**M02** `mindmap`
```mermaid
mindmap
  root((Task))
    Subtask A
      Detail
    Subtask B
    Subtask C
```

**M03** `sequenceDiagram`
```mermaid
sequenceDiagram
    A->>B: Request
    B->>C: Query
    C-->>B: Result
    B-->>A: Response
```

**M04** `erDiagram`
```mermaid
erDiagram
    USER ||--o{ ORDER : places
    ORDER ||--|{ ITEM : contains
```

**M05** `stateDiagram-v2`
```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Active: start
    Active --> [*]: stop
```

**M06** `gantt`
```mermaid
gantt
    title Roadmap
    section Phase 1
    Task A: a1, 2024-01-01, 30d
    Task B: after a1, 20d
```

**M07** `classDiagram`
```mermaid
classDiagram
    class Base { +method() }
    Base <|-- Child
```

**M08** `gitGraph`
```mermaid
gitGraph
    commit
    branch feature
    commit
    checkout main
    merge feature
```
