# Converting Write-A-Skill to Kiro

## Overview

The **write-a-skill** skill is a methodology for creating new agent skills with proper structure, progressive disclosure, and bundled resources. In Kiro, this translates to **creating custom steering files and hooks** — use it to extend Kiro with project-specific guidance.

## How Write-A-Skill Fits in Kiro

Write-a-skill is **not part of the spec workflow**. Instead, it's a **customization tool** you use:

1. **To create steering files** — project-specific guidance
2. **To create hooks** — automate agent actions
3. **To extend Kiro** — add custom capabilities

## Kiro Integration Points

### 1. Creating Steering Files

Use write-a-skill methodology to create `.kiro/steering/` files:

```
Steering files provide project-specific guidance:
- Coding standards
- Architecture patterns
- Domain glossary
- Testing conventions
- Deployment procedures

Structure:
.kiro/steering/
├── coding-standards.md
├── architecture-patterns.md
├── domain-glossary.md
├── testing-conventions.md
└── deployment-procedures.md
```

### 2. Creating Hooks

Use write-a-skill methodology to create agent hooks:

```
Hooks automate agent actions:
- Run linter on file save
- Run tests after task completion
- Ask for approval before destructive operations
- Generate documentation after implementation

Structure:
.kiro/hooks/
├── lint-on-save.json
├── test-after-task.json
├── approve-destructive.json
└── generate-docs.json
```

### 3. Extending Kiro

Use write-a-skill methodology to extend Kiro capabilities:

```
Extensions add custom functionality:
- Custom task runners
- Custom validators
- Custom generators
- Custom analyzers

Structure:
.kiro/extensions/
├── custom-task-runner.js
├── custom-validator.js
├── custom-generator.js
└── custom-analyzer.js
```

## Workflow Example

### Scenario: Creating a steering file for coding standards

**Step 1: Identify what to document**

```
Project needs: Coding standards for TypeScript

Questions to answer:
- What naming conventions should we use?
- How should we structure files?
- What linting rules apply?
- How should we handle errors?
- What testing patterns should we follow?
```

**Step 2: Use write-a-skill methodology**

```
Gather requirements:
- What task/domain does this cover?
  → TypeScript coding standards
  
- What specific use cases should it handle?
  → Variable naming, file structure, error handling, testing
  
- Does it need executable scripts?
  → No, just guidelines
  
- Any reference materials?
  → ESLint config, TypeScript handbook
```

**Step 3: Draft the steering file**

```markdown
# TypeScript Coding Standards

## Naming Conventions

### Variables and Functions
- Use camelCase for variables and functions
- Use PascalCase for classes and types
- Use UPPER_SNAKE_CASE for constants

### Files
- Use kebab-case for file names
- Use .ts for TypeScript files
- Use .test.ts for test files

## File Structure

```
src/
├── modules/
│   ├── auth/
│   │   ├── auth.service.ts
│   │   ├── auth.controller.ts
│   │   ├── auth.test.ts
│   │   └── types.ts
│   └── users/
│       ├── users.service.ts
│       ├── users.controller.ts
│       ├── users.test.ts
│       └── types.ts
├── utils/
│   ├── logger.ts
│   ├── errors.ts
│   └── validation.ts
└── types/
    └── common.ts
```

## Error Handling

- Use custom error classes
- Include error codes and messages
- Log errors with context
- Return appropriate HTTP status codes

## Testing

- Write tests for all public functions
- Use integration tests for API endpoints
- Aim for 80%+ code coverage
- Use descriptive test names
```

**Step 4: Review with team**

```
Questions:
- Does this cover your use cases?
- Anything missing or unclear?
- Should any section be more/less detailed?

Feedback:
- Add section on async/await patterns
- Add section on type definitions
- Add examples for each convention
```

**Step 5: Finalize steering file**

```
Save to: .kiro/steering/typescript-standards.md

Now all Kiro sessions will reference this file
when working with TypeScript code
```

## Best Practices for Kiro

### 1. Identify What to Document

Before creating a steering file, identify what needs documentation:

```markdown
✅ GOOD:
- Coding standards (naming, structure, patterns)
- Architecture patterns (modules, layers, dependencies)
- Domain glossary (business terms, concepts)
- Testing conventions (unit, integration, e2e)
- Deployment procedures (staging, production)

❌ BAD:
- Time-sensitive information (will become outdated)
- Personal preferences (not team standards)
- Implementation details (change frequently)
```

### 2. Use Progressive Disclosure

Structure steering files with progressive disclosure:

```markdown
## Quick Start
[Minimal working example]

## Common Patterns
[Most frequently used patterns]

## Advanced Features
[Less common, more complex patterns]

## Reference
[Detailed documentation]
```

### 3. Include Concrete Examples

Every guideline should have examples:

```markdown
❌ WRONG:
"Use camelCase for variables"

✅ RIGHT:
"Use camelCase for variables

Examples:
- ✅ const userName = "Alice"
- ❌ const user_name = "Alice"
- ❌ const UserName = "Alice"
"
```

### 4. Keep Steering Files Focused

Each steering file should cover one domain:

```markdown
✅ GOOD:
- typescript-standards.md (TypeScript conventions)
- architecture-patterns.md (Architecture decisions)
- domain-glossary.md (Business terms)

❌ BAD:
- everything.md (Too broad)
- random-notes.md (Unfocused)
```

### 5. Reference External Resources

Link to external documentation:

```markdown
## See Also
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [ESLint Rules](https://eslint.org/docs/rules/)
- [Jest Documentation](https://jestjs.io/docs/getting-started)
```

## Integration with Kiro Workflows

### Creating Steering Files

```
Step 1: Identify what to document
Step 2: Use write-a-skill methodology
Step 3: Draft steering file
Step 4: Review with team
Step 5: Save to .kiro/steering/
Step 6: Kiro references file in all sessions
```

### Creating Hooks

```
Step 1: Identify what to automate
Step 2: Use write-a-skill methodology
Step 3: Draft hook configuration
Step 4: Test hook
Step 5: Save to .kiro/hooks/
Step 6: Hook runs automatically on events
```

### Creating Extensions

```
Step 1: Identify what to extend
Step 2: Use write-a-skill methodology
Step 3: Draft extension code
Step 4: Test extension
Step 5: Save to .kiro/extensions/
Step 6: Kiro loads extension in sessions
```

## Common Pitfalls

### ❌ Don't: Create steering files for everything

Only document what's important and stable.

```
❌ WRONG:
Create steering file for every decision

✅ RIGHT:
Create steering files for:
- Coding standards
- Architecture patterns
- Domain glossary
- Testing conventions
```

### ❌ Don't: Include time-sensitive information

Steering files should be stable and long-lived.

```
❌ WRONG:
"Current sprint goals: ..."
"This week's priorities: ..."

✅ RIGHT:
"Architecture patterns: ..."
"Coding standards: ..."
```

### ❌ Don't: Make steering files too detailed

Keep them focused and concise.

```
❌ WRONG:
100-page steering file covering everything

✅ RIGHT:
10-page steering file covering one domain
```

### ✅ Do: Include concrete examples

Every guideline should have examples.

### ✅ Do: Keep steering files focused

Each file should cover one domain.

### ✅ Do: Reference external resources

Link to documentation and standards.

## Steering File Template

```markdown
---
inclusion: auto
---

# [Steering File Title]

## Quick Start

[Minimal working example]

## Common Patterns

### Pattern 1: [Name]
[Description]

Example:
```
[Code example]
```

### Pattern 2: [Name]
[Description]

Example:
```
[Code example]
```

## Advanced Features

[Less common patterns]

## Reference

[Detailed documentation]

## See Also

- [External resource 1]
- [External resource 2]
```

## Hook Template

```json
{
  "name": "Hook Name",
  "version": "1.0.0",
  "description": "What this hook does",
  "when": {
    "type": "fileEdited",
    "patterns": ["*.ts", "*.tsx"]
  },
  "then": {
    "type": "runCommand",
    "command": "npm run lint"
  }
}
```

## Kiro Commands

### Create steering file
```
Create: .kiro/steering/[name].md
```

### Create hook
```
Create: .kiro/hooks/[name].json
```

### View steering files
```
Open: .kiro/steering/
```

### View hooks
```
Open: .kiro/hooks/
```

## See Also

- [Write-A-Skill Skill](../skills/productivity/write-a-skill/SKILL.md)
- [Kiro Steering Files](https://kiro.dev/docs/steering)
- [Kiro Hooks](https://kiro.dev/docs/hooks)
- [Kiro Extensions](https://kiro.dev/docs/extensions)
