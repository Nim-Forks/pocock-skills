# Converting Engineering Skills to Kiro

This directory contains detailed conversion guides for each engineering skill, explaining how to use them within Kiro's spec-driven workflow.

## Quick Reference

### Engineering Skills

| Skill | Kiro Integration | Best For |
|---|---|---|
| [diagnose](./diagnose-for-kiro.md) | Standalone skill | Debugging bugs during task execution |
| [tdd](./tdd-for-kiro.md) | Implementation methodology | Writing tests and code for tasks |
| [prototype](./prototype-for-kiro.md) | Pre-spec exploration | Validating design decisions |
| [to-issues](./to-issues-for-kiro.md) | Task generation | Breaking plans into vertical slices |
| [improve-codebase-architecture](./improve-codebase-architecture-for-kiro.md) | Post-implementation skill | Refactoring after features complete |
| [grill-with-docs](./grill-with-docs-for-kiro.md) | Design validation | Sharpening terminology and decisions |
| [zoom-out](./zoom-out-for-kiro.md) | Navigation aid | Understanding unfamiliar code |
| [to-prd](./to-prd-for-kiro.md) | Requirements synthesis | Converting context to requirements |
| [triage](./triage-for-kiro.md) | Spec prioritization | Managing multiple specs |

### Productivity Skills

| Skill | Kiro Integration | Best For |
|---|---|---|
| [caveman](./caveman-for-kiro.md) | Communication optimization | Reducing token usage in long sessions |
| [grill-me](./grill-me-for-kiro.md) | Validation tool | Stress-testing plans before specs |
| [handoff](./handoff-for-kiro.md) | Continuity tool | Handing off work between sessions |
| [write-a-skill](./write-a-skill-for-kiro.md) | Customization tool | Creating steering files and hooks |

## Skill Categories

### 🔧 Implementation Skills
These skills guide how you write code within Kiro tasks:

- **[TDD](./tdd-for-kiro.md)** — Red-green-refactor cycle for task implementation
- **[Diagnose](./diagnose-for-kiro.md)** — Systematic debugging when bugs appear

### 🎨 Design Skills
These skills help you design features before implementation:

- **[Prototype](./prototype-for-kiro.md)** — Validate design with throwaway code
- **[Grill-With-Docs](./grill-with-docs-for-kiro.md)** — Sharpen terminology and decisions
- **[Improve-Codebase-Architecture](./improve-codebase-architecture-for-kiro.md)** — Find refactoring opportunities

### 📋 Planning Skills
These skills help you break work into manageable pieces:

- **[To-Issues](./to-issues-for-kiro.md)** — Break plans into vertical slices (tasks)
- **[To-PRD](./to-prd-for-kiro.md)** — Synthesize context into requirements
- **[Triage](./triage-for-kiro.md)** — Prioritize and manage specs

### 🗺️ Navigation Skills
These skills help you understand code:

- **[Zoom-Out](./zoom-out-for-kiro.md)** — Get broader context on unfamiliar code

### 🎯 Productivity Skills
These skills optimize your workflow:

- **[Caveman](./caveman-for-kiro.md)** — Ultra-compressed communication to reduce token usage
- **[Grill-Me](./grill-me-for-kiro.md)** — Stress-test plans before creating specs
- **[Handoff](./handoff-for-kiro.md)** — Hand off work between sessions
- **[Write-A-Skill](./write-a-skill-for-kiro.md)** — Create steering files and hooks

## Typical Workflow

### 1. Planning Phase
```
Start with a rough idea
↓
Use grill-me to validate idea
↓
Use prototype to validate design
↓
Use to-prd to synthesize requirements
↓
Create Kiro spec (requirements-first or design-first)
```

### 2. Design Phase
```
Generate requirements.md
↓
Use grill-with-docs to sharpen terminology
↓
Generate design.md
↓
Use improve-codebase-architecture to find opportunities
↓
Generate tasks.md
```

### 3. Implementation Phase
```
Execute each task
↓
Use TDD for red-green-refactor cycle
↓
Use zoom-out when encountering unfamiliar code
↓
Use diagnose if bugs appear
↓
Complete task
```

### 4. Refinement Phase
```
After feature complete
↓
Use improve-codebase-architecture to find refactoring opportunities
↓
Create new spec for refactoring
↓
Execute refactoring tasks
```

### 5. Continuity
```
Between sessions
↓
Use handoff to document progress
↓
Next session reads handoff
↓
Continue work
```

### 6. Optimization
```
During long sessions
↓
Use caveman mode to reduce token usage
↓
Continue work with compressed communication
↓
Exit caveman when clarity needed
```

## When to Use Each Skill

### During Planning
- **Grill-Me** — Validate rough ideas
- **Prototype** — Explore design options
- **To-PRD** — Synthesize requirements

### During Design Phase
- **Grill-With-Docs** — Sharpen terminology
- **Prototype** — Validate design
- **Improve-Codebase-Architecture** — Find opportunities

### During Implementation Phase
- **TDD** — Write tests and code
- **Diagnose** — Debug bugs
- **Zoom-Out** — Understand unfamiliar code

### After Implementation
- **Improve-Codebase-Architecture** — Find refactoring opportunities
- **Diagnose** — Debug production issues

### Between Sessions
- **Handoff** — Document progress
- **Caveman** — Reduce token usage
- **Write-A-Skill** — Create steering files and hooks

## Key Concepts

### Vertical Slices
Both to-issues and Kiro's task generation use vertical slices:
- Each slice cuts through all layers (schema, API, UI, tests)
- Each slice is independently demoable
- Many thin slices are better than few thick ones

### Deep Modules
Both improve-codebase-architecture and TDD emphasize deep modules:
- Simple interface, complex implementation
- High leverage for callers
- Good locality for maintainers
- Easy to test

### Domain Language
Both grill-with-docs and improve-codebase-architecture use domain language:
- Use CONTEXT.md for glossary
- Use ADRs for decisions
- Consistent terminology across codebase

### Feedback Loops
Both diagnose and TDD emphasize feedback loops:
- Fast, deterministic signals
- Red-green-refactor cycle
- Continuous validation

## File Structure

```
docs/convert/
├── README.md (this file)
├── diagnose-for-kiro.md
├── tdd-for-kiro.md
├── prototype-for-kiro.md
├── to-issues-for-kiro.md
├── improve-codebase-architecture-for-kiro.md
├── grill-with-docs-for-kiro.md
├── zoom-out-for-kiro.md
├── to-prd-for-kiro.md
├── triage-for-kiro.md
├── caveman-for-kiro.md
├── grill-me-for-kiro.md
├── handoff-for-kiro.md
└── write-a-skill-for-kiro.md
```

## Getting Started

1. **Read this README** to understand the big picture
2. **Pick a skill** that matches your current task
3. **Read the conversion guide** for that skill
4. **Apply the methodology** within Kiro

## Examples

### Example 1: Building a feature with TDD
```
1. Create Kiro spec (requirements-first)
2. Generate requirements.md, design.md, tasks.md
3. Execute first task using TDD:
   - RED: Write failing test
   - GREEN: Write minimal code
   - REFACTOR: Clean up
4. Repeat for remaining tasks
```

### Example 2: Debugging a bug
```
1. Encounter bug during task execution
2. Create bugfix spec using diagnose methodology
3. Phase 1: Build feedback loop
4. Phase 2: Reproduce bug
5. Phase 3: Generate hypotheses
6. Phase 4: Instrument code
7. Phase 5: Fix and test
8. Phase 6: Cleanup and document
```

### Example 3: Refactoring after feature
```
1. Complete feature (all tasks done)
2. Use improve-codebase-architecture to find opportunities
3. Create new spec for refactoring
4. Generate design.md, tasks.md
5. Execute refactoring tasks using TDD
```

### Example 4: Validating a plan
```
1. Have rough idea for feature
2. Use grill-me to validate idea
3. Reach shared understanding
4. Create Kiro spec with clarity
5. Generate requirements.md, design.md, tasks.md
```

### Example 5: Long implementation session
```
1. Start implementing tasks
2. Activate caveman mode (/caveman)
3. Continue with compressed communication
4. Token usage drops ~75%
5. Exit caveman when clarity needed (/normal mode)
```

### Example 6: Handing off work
```
1. Complete requirements phase
2. Create handoff document (/handoff)
3. Next session reads handoff
4. Continue with design phase
5. Create handoff for tasks phase
6. Next session executes tasks
```

## See Also

- [Engineering Skills](../skills/engineering/README.md)
- [Productivity Skills](../skills/productivity/README.md)
- [Kiro Documentation](https://kiro.dev/docs)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
