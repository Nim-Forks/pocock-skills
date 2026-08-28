# Kiro Steering Files & Hooks Templates — Summary

## Overview

This directory contains reusable templates for creating Kiro steering files and hooks. These files provide project-specific guidance and automate common workflows.

## What's Included

### 📋 Templates (Customizable)

- **steering-template.md** — Template for creating steering files
- **hook-template.json** — Template for creating hooks

### 📚 Example Steering Files (Ready to Use)

- **example-typescript-standards.md** — TypeScript coding standards
- **example-architecture-patterns.md** — Architecture patterns guide

### ⚙️ Example Hooks (Ready to Use)

- **example-lint-on-save.json** — Run linter on file save
- **example-test-after-task.json** — Run tests after task completion
- **example-review-write-ops.json** — Review write operations before execution

### 📖 Documentation

- **README.md** — Comprehensive guide for using templates
- **TRANSFER-GUIDE.md** — Guide for transferring to other projects

## Quick Start

### For a New Project

```bash
# Copy templates directory
cp -r templates /path/to/your-project/.kiro/

# Customize steering files
edit .kiro/steering/typescript-standards.md

# Customize hooks
edit .kiro/hooks/lint-on-save.json

# Restart Kiro
```

### For an Existing Project

```bash
# Copy specific files
cp templates/example-typescript-standards.md .kiro/steering/
cp templates/example-lint-on-save.json .kiro/hooks/

# Customize for your project
edit .kiro/steering/typescript-standards.md
edit .kiro/hooks/lint-on-save.json

# Restart Kiro
```

## File Structure

```
templates/
├── README.md (comprehensive guide)
├── steering-template.md (template)
├── hook-template.json (template)
├── example-typescript-standards.md (ready to use)
├── example-architecture-patterns.md (ready to use)
├── example-lint-on-save.json (ready to use)
├── example-test-after-task.json (ready to use)
└── example-review-write-ops.json (ready to use)
```

## Steering Files

Steering files provide project-specific guidance that Kiro references during all sessions.

### What They Do

- Document coding standards
- Explain architecture patterns
- Define testing conventions
- Describe deployment procedures
- Capture domain glossary

### Example: TypeScript Standards

```markdown
---
inclusion: auto
---

# TypeScript Coding Standards

## Quick Start
Use camelCase for variables/functions, PascalCase for classes/types.

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Async/await patterns
- Type definitions

## Advanced Features
- Generics
- Utility types
- Advanced patterns

## Reference
- ESLint configuration
- Prettier configuration
```

### How to Create

1. Copy `steering-template.md`
2. Edit with your project's standards
3. Save to `.kiro/steering/`
4. Restart Kiro

## Hooks

Hooks automate agent actions based on IDE events.

### What They Do

- Run linter on file save
- Run tests after task completion
- Review write operations before execution
- Generate documentation
- Validate code quality

### Example: Lint on Save

```json
{
  "name": "Lint on Save",
  "version": "1.0.0",
  "description": "Run ESLint on TypeScript files when saved",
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

### How to Create

1. Copy `hook-template.json`
2. Edit with your project's configuration
3. Save to `.kiro/hooks/`
4. Restart Kiro

## Transferring to Other Projects

### Step 1: Copy Templates

```bash
cp -r templates /path/to/new-project/.kiro/
```

### Step 2: Customize

Edit files to match the new project's:
- Technology stack
- Coding standards
- Tool configuration
- Workflow preferences

### Step 3: Test

- Restart Kiro
- Verify steering files are loaded
- Verify hooks trigger correctly

See [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md) for detailed instructions.

## Common Customizations

### For Different Languages

#### Python
```markdown
# Python Coding Standards

## Quick Start
Use snake_case for variables/functions, PascalCase for classes.

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Type hints
- Docstrings
```

#### Go
```markdown
# Go Coding Standards

## Quick Start
Use camelCase for variables/functions, PascalCase for exported names.

## Common Patterns
- Naming conventions
- File structure
- Error handling
- Interfaces
- Concurrency
```

### For Different Tools

#### Using Prettier
```json
{
  "name": "Format on Save",
  "command": "npx prettier --write",
  "patterns": ["**/*.ts", "**/*.tsx", "**/*.json"]
}
```

#### Using Jest
```json
{
  "name": "Run Tests After Task",
  "command": "npm run test -- --passWithNoTests"
}
```

## Best Practices

### Steering Files

✅ **Do:**
- Keep focused (one domain per file)
- Include concrete examples
- Use progressive disclosure
- Reference external resources
- Update regularly

❌ **Don't:**
- Mix multiple domains
- Use vague descriptions
- Include time-sensitive info
- Make files too detailed
- Forget to update

### Hooks

✅ **Do:**
- Keep simple (one action per hook)
- Set appropriate timeouts
- Use specific patterns
- Test thoroughly
- Document purpose

❌ **Don't:**
- Make hooks too complex
- Set timeouts too short
- Use overly broad patterns
- Skip testing
- Leave undocumented

## Troubleshooting

### Steering File Not Loading

1. Check file is in `.kiro/steering/`
2. Verify front-matter is correct
3. Check file name ends with `.md`
4. Restart Kiro session

### Hook Not Triggering

1. Check hook is in `.kiro/hooks/`
2. Verify JSON syntax is valid
3. Check event type matches action
4. Verify file patterns match files

### Command Not Found

1. Verify command is installed
2. Use full path to command
3. Use `npm run` for npm scripts
4. Test command manually

## Examples

### Example 1: TypeScript Project

```bash
# Copy example files
cp templates/example-typescript-standards.md .kiro/steering/
cp templates/example-lint-on-save.json .kiro/hooks/
cp templates/example-test-after-task.json .kiro/hooks/

# Customize for your project
edit .kiro/steering/typescript-standards.md
edit .kiro/hooks/lint-on-save.json
edit .kiro/hooks/test-after-task.json

# Restart Kiro
```

### Example 2: Python Project

```bash
# Copy template
cp templates/steering-template.md .kiro/steering/python-standards.md

# Customize for Python
edit .kiro/steering/python-standards.md

# Copy hook template
cp templates/hook-template.json .kiro/hooks/lint-on-save.json

# Customize for Python tools
edit .kiro/hooks/lint-on-save.json

# Restart Kiro
```

### Example 3: Multi-Language Project

```bash
# Copy templates for each language
cp templates/example-typescript-standards.md .kiro/steering/
cp templates/steering-template.md .kiro/steering/python-standards.md
cp templates/steering-template.md .kiro/steering/go-standards.md

# Customize each file
edit .kiro/steering/typescript-standards.md
edit .kiro/steering/python-standards.md
edit .kiro/steering/go-standards.md

# Copy hooks
cp templates/example-lint-on-save.json .kiro/hooks/
cp templates/example-test-after-task.json .kiro/hooks/

# Restart Kiro
```

## Next Steps

1. **Read the comprehensive guide** — See [README.md](./README.md)
2. **Copy templates to your project** — Use quick transfer process
3. **Customize for your project** — Edit files to match your standards
4. **Test thoroughly** — Verify steering files and hooks work correctly
5. **Share with team** — Commit to repository and document
6. **Iterate** — Update files as project standards evolve

## See Also

- [Templates README](./README.md) — Comprehensive guide
- [Transfer Guide](./TRANSFER-GUIDE.md) — Detailed transfer instructions
- [Write-A-Skill for Kiro](./write-a-skill-for-kiro.md) — How to create skills
- [Kiro Steering Files Documentation](https://kiro.dev/docs/steering)
- [Kiro Hooks Documentation](https://kiro.dev/docs/hooks)
