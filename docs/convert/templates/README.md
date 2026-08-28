# Kiro Steering Files & Hooks Templates

This directory contains reusable templates for creating Kiro steering files and hooks. These templates can be copied to any project and customized for project-specific needs.

## What's Included

### Templates

- **steering-template.md** — Template for creating steering files
- **hook-template.json** — Template for creating hooks

### Example Steering Files

- **example-typescript-standards.md** — TypeScript coding standards (ready to use)
- **example-architecture-patterns.md** — Architecture patterns guide (ready to use)

### Example Hooks

- **example-lint-on-save.json** — Run linter on file save
- **example-test-after-task.json** — Run tests after task completion
- **example-review-write-ops.json** — Review write operations before execution

## Quick Start

### For a New Project

1. **Copy templates to your project:**
   ```bash
   cp -r templates/ your-project/.kiro/
   ```

2. **Customize steering files:**
   ```bash
   cp templates/steering-template.md .kiro/steering/your-standard.md
   # Edit the file with your project's standards
   ```

3. **Customize hooks:**
   ```bash
   cp templates/hook-template.json .kiro/hooks/your-hook.json
   # Edit the file with your project's configuration
   ```

4. **Use example files as reference:**
   - Copy example steering files if they match your project
   - Copy example hooks if they match your workflow

### For an Existing Project

1. **Review your project's standards:**
   - What coding standards do you follow?
   - What architecture patterns do you use?
   - What automation would help your workflow?

2. **Create steering files:**
   - Use `steering-template.md` as a starting point
   - Document your project's standards
   - Save to `.kiro/steering/`

3. **Create hooks:**
   - Use `hook-template.json` as a starting point
   - Configure for your project's tools
   - Save to `.kiro/hooks/`

## File Structure

```
.kiro/
├── steering/
│   ├── typescript-standards.md
│   ├── architecture-patterns.md
│   ├── testing-conventions.md
│   └── deployment-procedures.md
└── hooks/
    ├── lint-on-save.json
    ├── test-after-task.json
    ├── review-write-ops.json
    └── generate-docs.json
```

## Steering Files

Steering files provide project-specific guidance that Kiro references during all sessions.

### Creating a Steering File

1. **Copy the template:**
   ```bash
   cp steering-template.md .kiro/steering/your-standard.md
   ```

2. **Edit the file:**
   - Replace `[Steering File Title]` with your title
   - Add quick start section with key principle
   - Add common patterns with examples
   - Add advanced features for edge cases
   - Add reference section with detailed info

3. **Use front-matter for inclusion:**
   ```markdown
   ---
   inclusion: auto
   ---
   ```
   - `inclusion: auto` — Always included in all sessions
   - `inclusion: manual` — Only included when user references with `#`
   - `inclusion: fileMatch` — Included when matching files are read

### Example Steering Files

#### TypeScript Standards
```bash
cp templates/example-typescript-standards.md .kiro/steering/typescript-standards.md
```

Covers:
- Naming conventions (camelCase, PascalCase, UPPER_SNAKE_CASE)
- File structure (modules, layers, organization)
- Error handling patterns
- Async/await patterns
- Type definitions and generics

#### Architecture Patterns
```bash
cp templates/example-architecture-patterns.md .kiro/steering/architecture-patterns.md
```

Covers:
- Layered architecture (API → Service → Repository → Database)
- Dependency injection
- Repository pattern
- Service layer
- Event-driven architecture
- Middleware pattern
- Caching strategy

### Customizing Steering Files

Edit the example files to match your project:

```markdown
# TypeScript Coding Standards

## Quick Start

[Your project's key principle]

## Common Patterns

### Pattern 1: [Your pattern]
[Your description]

Example:
```
[Your code example]
```
```

## Hooks

Hooks automate agent actions based on IDE events.

### Creating a Hook

1. **Copy the template:**
   ```bash
   cp hook-template.json .kiro/hooks/your-hook.json
   ```

2. **Edit the file:**
   - Set `name` to a descriptive name
   - Set `description` to explain what it does
   - Set `when.type` to the event type
   - Set `then.type` to the action type
   - Configure event-specific parameters

3. **Test the hook:**
   - Trigger the event
   - Verify the hook runs correctly
   - Adjust configuration if needed

### Hook Event Types

#### File Events

**fileEdited** — Triggered when a file is saved
```json
{
  "when": {
    "type": "fileEdited",
    "patterns": ["**/*.ts", "**/*.tsx"]
  }
}
```

**fileCreated** — Triggered when a file is created
```json
{
  "when": {
    "type": "fileCreated",
    "patterns": ["**/*.ts"]
  }
}
```

**fileDeleted** — Triggered when a file is deleted
```json
{
  "when": {
    "type": "fileDeleted",
    "patterns": ["**/*.ts"]
  }
}
```

#### Task Events

**preTaskExecution** — Triggered before a task starts
```json
{
  "when": {
    "type": "preTaskExecution"
  }
}
```

**postTaskExecution** — Triggered after a task completes
```json
{
  "when": {
    "type": "postTaskExecution"
  }
}
```

#### Tool Events

**preToolUse** — Triggered before a tool is executed
```json
{
  "when": {
    "type": "preToolUse",
    "toolTypes": ["write", "shell"]
  }
}
```

**postToolUse** — Triggered after a tool is executed
```json
{
  "when": {
    "type": "postToolUse",
    "toolTypes": ["write"]
  }
}
```

#### Manual Events

**userTriggered** — Triggered manually by user
```json
{
  "when": {
    "type": "userTriggered"
  }
}
```

**promptSubmit** — Triggered when user sends a message
```json
{
  "when": {
    "type": "promptSubmit"
  }
}
```

### Hook Action Types

#### runCommand

Execute a shell command:

```json
{
  "then": {
    "type": "runCommand",
    "command": "npm run lint -- --fix",
    "timeout": 30000
  }
}
```

#### askAgent

Ask the agent to perform an action:

```json
{
  "then": {
    "type": "askAgent",
    "prompt": "Review this write operation and confirm it's safe"
  }
}
```

### Example Hooks

#### Lint on Save
```bash
cp templates/example-lint-on-save.json .kiro/hooks/lint-on-save.json
```

Runs ESLint on TypeScript files when saved.

#### Test After Task
```bash
cp templates/example-test-after-task.json .kiro/hooks/test-after-task.json
```

Runs test suite after a task is marked complete.

#### Review Write Operations
```bash
cp templates/example-review-write-ops.json .kiro/hooks/review-write-ops.json
```

Asks for approval before executing write operations.

## Transferring to Other Projects

### Step 1: Identify What to Transfer

From your current project, identify:
- Steering files that are project-agnostic (coding standards, architecture patterns)
- Hooks that are tool-agnostic (lint on save, test after task)

### Step 2: Copy Templates

```bash
# Copy steering files
cp .kiro/steering/typescript-standards.md /path/to/new-project/.kiro/steering/

# Copy hooks
cp .kiro/hooks/lint-on-save.json /path/to/new-project/.kiro/hooks/
```

### Step 3: Customize for New Project

Edit files to match the new project's:
- Technology stack
- Coding standards
- Architecture patterns
- Tool configuration

### Step 4: Test in New Project

- Verify steering files are loaded
- Verify hooks trigger correctly
- Adjust configuration as needed

## Best Practices

### Steering Files

1. **Keep focused** — Each file should cover one domain
2. **Include examples** — Every guideline should have code examples
3. **Use progressive disclosure** — Quick start → Common patterns → Advanced features
4. **Reference external resources** — Link to documentation and standards
5. **Update regularly** — Keep files in sync with project standards

### Hooks

1. **Keep simple** — Each hook should do one thing
2. **Set appropriate timeouts** — Prevent hooks from running too long
3. **Use specific patterns** — Target specific file types or events
4. **Test thoroughly** — Verify hooks work as expected
5. **Document purpose** — Clear description of what the hook does

## Common Patterns

### Coding Standards Steering File

```markdown
---
inclusion: auto
---

# [Language] Coding Standards

## Quick Start
[Key principle]

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Async patterns
- Type definitions

## Advanced Features
- Generics
- Utility types
- Advanced patterns

## Reference
- Tool configuration
- External resources
```

### Architecture Patterns Steering File

```markdown
---
inclusion: auto
---

# Architecture Patterns

## Quick Start
[Key principle]

## Common Patterns
- Layered architecture
- Dependency injection
- Repository pattern
- Service layer

## Advanced Features
- Event-driven architecture
- Middleware pattern
- Caching strategy

## Reference
- Module organization
- Design principles
```

### Lint on Save Hook

```json
{
  "name": "Lint on Save",
  "version": "1.0.0",
  "description": "Run linter on file save",
  "when": {
    "type": "fileEdited",
    "patterns": ["**/*.ts", "**/*.tsx"]
  },
  "then": {
    "type": "runCommand",
    "command": "npm run lint -- --fix",
    "timeout": 30000
  }
}
```

### Test After Task Hook

```json
{
  "name": "Run Tests After Task",
  "version": "1.0.0",
  "description": "Run tests after task completion",
  "when": {
    "type": "postTaskExecution"
  },
  "then": {
    "type": "runCommand",
    "command": "npm run test -- --run",
    "timeout": 60000
  }
}
```

## Troubleshooting

### Steering File Not Loading

1. Check file is in `.kiro/steering/` directory
2. Verify front-matter is correct:
   ```markdown
   ---
   inclusion: auto
   ---
   ```
3. Check file name matches pattern (*.md)
4. Restart Kiro session

### Hook Not Triggering

1. Check hook is in `.kiro/hooks/` directory
2. Verify JSON syntax is valid
3. Check event type matches your action
4. Verify file patterns match your files
5. Check hook is enabled in Kiro settings

### Hook Running Too Slowly

1. Increase timeout value
2. Optimize command (e.g., lint only changed files)
3. Consider running hook less frequently
4. Check system resources

## See Also

- [Write-A-Skill for Kiro](../write-a-skill-for-kiro.md)
- [Kiro Steering Files Documentation](https://kiro.dev/docs/steering)
- [Kiro Hooks Documentation](https://kiro.dev/docs/hooks)
- [Kiro Configuration](https://kiro.dev/docs/configuration)
