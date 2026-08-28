# Transferring Kiro Steering Files & Hooks to Other Projects

This guide explains how to transfer the steering files and hooks from this repository to other projects.

## What Can Be Transferred

### Steering Files (Project-Agnostic)

These steering files are general enough to work in most projects:

- **example-typescript-standards.md** — TypeScript coding standards
- **example-architecture-patterns.md** — Architecture patterns guide

### Hooks (Tool-Agnostic)

These hooks work with standard tools:

- **example-lint-on-save.json** — Run linter on file save
- **example-test-after-task.json** — Run tests after task completion
- **example-review-write-ops.json** — Review write operations before execution

### Templates (Customizable)

Use these templates to create project-specific files:

- **steering-template.md** — Template for creating steering files
- **hook-template.json** — Template for creating hooks

## Quick Transfer (5 minutes)

### Step 1: Copy Templates Directory

```bash
# From this repository
cd /path/to/skills/docs/convert

# Copy to your project
cp -r templates /path/to/your-project/.kiro/
```

### Step 2: Verify Structure

Your project should now have:

```
your-project/
└── .kiro/
    ├── steering/
    │   ├── typescript-standards.md (if copied)
    │   └── architecture-patterns.md (if copied)
    └── hooks/
        ├── lint-on-save.json (if copied)
        ├── test-after-task.json (if copied)
        └── review-write-ops.json (if copied)
```

### Step 3: Customize for Your Project

Edit files to match your project's:
- Technology stack
- Coding standards
- Tool configuration
- Workflow preferences

### Step 4: Test

- Restart Kiro
- Verify steering files are loaded
- Verify hooks trigger correctly

## Detailed Transfer Process

### For Steering Files

#### 1. Copy Example File

```bash
cp templates/example-typescript-standards.md .kiro/steering/typescript-standards.md
```

#### 2. Customize Content

Edit `.kiro/steering/typescript-standards.md`:

```markdown
---
inclusion: auto
---

# TypeScript Coding Standards

## Quick Start
[Your project's key principle]

## Common Patterns
[Your project's patterns]

## Advanced Features
[Your project's advanced patterns]

## Reference
[Your project's tools and resources]
```

#### 3. Verify Front-Matter

Ensure front-matter is correct:

```markdown
---
inclusion: auto
---
```

Options:
- `inclusion: auto` — Always included
- `inclusion: manual` — Only when referenced with `#`
- `inclusion: fileMatch` — Included when matching files are read

#### 4. Test

- Restart Kiro
- Create a new spec
- Verify steering file is referenced

### For Hooks

#### 1. Copy Example Hook

```bash
cp templates/example-lint-on-save.json .kiro/hooks/lint-on-save.json
```

#### 2. Customize Configuration

Edit `.kiro/hooks/lint-on-save.json`:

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

Customize:
- `patterns` — File types to match
- `command` — Command to run
- `timeout` — Maximum execution time

#### 3. Verify JSON Syntax

Use a JSON validator to check syntax:

```bash
# macOS/Linux
cat .kiro/hooks/lint-on-save.json | jq .

# Windows
Get-Content .kiro/hooks/lint-on-save.json | ConvertFrom-Json
```

#### 4. Test

- Trigger the event (e.g., save a file)
- Verify hook runs correctly
- Check output for errors

## Common Customizations

### For Different Languages

#### Python Project

Create `.kiro/steering/python-standards.md`:

```markdown
---
inclusion: auto
---

# Python Coding Standards

## Quick Start
Use snake_case for variables/functions, PascalCase for classes.

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Type hints
- Docstrings

## Reference
- PEP 8 Style Guide
- Black formatter
- Pylint configuration
```

#### Go Project

Create `.kiro/steering/go-standards.md`:

```markdown
---
inclusion: auto
---

# Go Coding Standards

## Quick Start
Use camelCase for variables/functions, PascalCase for exported names.

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Interfaces
- Concurrency

## Reference
- Effective Go
- Go Code Review Comments
- golangci-lint configuration
```

### For Different Tools

#### Using Prettier Instead of ESLint

Edit `.kiro/hooks/lint-on-save.json`:

```json
{
  "name": "Format on Save",
  "version": "1.0.0",
  "description": "Run Prettier on file save",
  "when": {
    "type": "fileEdited",
    "patterns": ["**/*.ts", "**/*.tsx", "**/*.json"]
  },
  "then": {
    "type": "runCommand",
    "command": "npx prettier --write",
    "timeout": 30000
  }
}
```

#### Using Jest Instead of Vitest

Edit `.kiro/hooks/test-after-task.json`:

```json
{
  "name": "Run Tests After Task",
  "version": "1.0.0",
  "description": "Run Jest tests after task completion",
  "when": {
    "type": "postTaskExecution"
  },
  "then": {
    "type": "runCommand",
    "command": "npm run test -- --passWithNoTests",
    "timeout": 60000
  }
}
```

### For Different Workflows

#### Add Pre-Commit Hook

Create `.kiro/hooks/pre-commit-check.json`:

```json
{
  "name": "Pre-Commit Check",
  "version": "1.0.0",
  "description": "Run checks before committing",
  "when": {
    "type": "userTriggered"
  },
  "then": {
    "type": "runCommand",
    "command": "npm run lint && npm run test && npm run build",
    "timeout": 120000
  }
}
```

#### Add Documentation Generation

Create `.kiro/hooks/generate-docs.json`:

```json
{
  "name": "Generate Documentation",
  "version": "1.0.0",
  "description": "Generate documentation after task completion",
  "when": {
    "type": "postTaskExecution"
  },
  "then": {
    "type": "runCommand",
    "command": "npm run docs:generate",
    "timeout": 60000
  }
}
```

## Troubleshooting

### Steering File Not Loading

**Problem:** Steering file is not referenced in Kiro sessions.

**Solution:**
1. Check file is in `.kiro/steering/` directory
2. Verify front-matter is correct:
   ```markdown
   ---
   inclusion: auto
   ---
   ```
3. Check file name ends with `.md`
4. Restart Kiro session
5. Check Kiro logs for errors

### Hook Not Triggering

**Problem:** Hook is not running when event occurs.

**Solution:**
1. Check hook is in `.kiro/hooks/` directory
2. Verify JSON syntax is valid
3. Check event type matches your action
4. Verify file patterns match your files
5. Check hook is enabled in Kiro settings
6. Check Kiro logs for errors

### Hook Running Too Slowly

**Problem:** Hook takes too long to execute.

**Solution:**
1. Increase `timeout` value
2. Optimize command (e.g., lint only changed files)
3. Consider running hook less frequently
4. Check system resources
5. Profile command to find bottleneck

### Command Not Found

**Problem:** Hook command fails with "command not found".

**Solution:**
1. Verify command is installed
2. Use full path to command
3. Use `npm run` for npm scripts
4. Check PATH environment variable
5. Test command manually in terminal

## Best Practices

### Steering Files

1. **Keep focused** — Each file should cover one domain
2. **Include examples** — Every guideline should have code examples
3. **Use progressive disclosure** — Quick start → Common patterns → Advanced
4. **Reference external resources** — Link to documentation
5. **Update regularly** — Keep files in sync with project standards

### Hooks

1. **Keep simple** — Each hook should do one thing
2. **Set appropriate timeouts** — Prevent hooks from running too long
3. **Use specific patterns** — Target specific file types or events
4. **Test thoroughly** — Verify hooks work as expected
5. **Document purpose** — Clear description of what the hook does

## Version Control

### Committing Steering Files & Hooks

```bash
# Add to git
git add .kiro/steering/
git add .kiro/hooks/

# Commit
git commit -m "Add Kiro steering files and hooks"

# Push
git push
```

### Sharing Across Team

1. **Commit to repository** — All team members get the same files
2. **Document in README** — Explain what steering files and hooks do
3. **Update regularly** — Keep files in sync with project standards
4. **Review changes** — Use pull requests to review changes

## Next Steps

1. **Copy templates to your project** — Use the quick transfer process
2. **Customize for your project** — Edit files to match your standards
3. **Test thoroughly** — Verify steering files and hooks work correctly
4. **Share with team** — Commit to repository and document
5. **Iterate** — Update files as project standards evolve

## See Also

- [Templates README](./templates/README.md)
- [Write-A-Skill for Kiro](./write-a-skill-for-kiro.md)
- [Kiro Steering Files Documentation](https://kiro.dev/docs/steering)
- [Kiro Hooks Documentation](https://kiro.dev/docs/hooks)
