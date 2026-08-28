# Kiro Skills Conversion Guide — Complete Index

This directory contains comprehensive guides for converting engineering and productivity skills to work with Kiro, plus reusable templates for steering files and hooks.

## 📚 Main Documentation

### [README.md](./README.md)
**Comprehensive overview of all skills and their Kiro integration**

- Quick reference table of all skills
- Skill categories (implementation, design, planning, navigation, productivity)
- Typical workflow examples
- When to use each skill
- Key concepts (vertical slices, deep modules, domain language, feedback loops)

### [TEMPLATES-SUMMARY.md](./TEMPLATES-SUMMARY.md)
**Quick summary of templates and how to use them**

- Overview of what's included
- Quick start instructions
- File structure
- Common customizations
- Examples for different languages and tools

### [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)
**Detailed guide for transferring steering files and hooks to other projects**

- Quick transfer process (5 minutes)
- Detailed transfer process
- Common customizations
- Troubleshooting
- Best practices
- Version control

## 🔧 Engineering Skills Conversion Guides

### Implementation Skills

- **[tdd-for-kiro.md](./tdd-for-kiro.md)** — Red-green-refactor cycle for task implementation
- **[diagnose-for-kiro.md](./diagnose-for-kiro.md)** — Systematic debugging when bugs appear

### Design Skills

- **[prototype-for-kiro.md](./prototype-for-kiro.md)** — Validate design with throwaway code
- **[grill-with-docs-for-kiro.md](./grill-with-docs-for-kiro.md)** — Sharpen terminology and decisions
- **[improve-codebase-architecture-for-kiro.md](./improve-codebase-architecture-for-kiro.md)** — Find refactoring opportunities

### Planning Skills

- **[to-issues-for-kiro.md](./to-issues-for-kiro.md)** — Break plans into vertical slices (tasks)
- **[to-prd-for-kiro.md](./to-prd-for-kiro.md)** — Synthesize context into requirements
- **[triage-for-kiro.md](./triage-for-kiro.md)** — Prioritize and manage specs

### Navigation Skills

- **[zoom-out-for-kiro.md](./zoom-out-for-kiro.md)** — Get broader context on unfamiliar code

## 🎯 Productivity Skills Conversion Guides

- **[caveman-for-kiro.md](./caveman-for-kiro.md)** — Ultra-compressed communication to reduce token usage
- **[grill-me-for-kiro.md](./grill-me-for-kiro.md)** — Stress-test plans before creating specs
- **[handoff-for-kiro.md](./handoff-for-kiro.md)** — Hand off work between sessions
- **[write-a-skill-for-kiro.md](./write-a-skill-for-kiro.md)** — Create steering files and hooks

## 📋 Templates Directory

### [templates/README.md](./templates/README.md)
**Comprehensive guide for using templates**

- Creating steering files
- Creating hooks
- Hook event types and actions
- Example steering files
- Example hooks
- Customizing for different languages and tools
- Troubleshooting

### Templates (Customizable)

- **[templates/steering-template.md](./templates/steering-template.md)** — Template for creating steering files
- **[templates/hook-template.json](./templates/hook-template.json)** — Template for creating hooks

### Example Steering Files (Ready to Use)

- **[templates/example-typescript-standards.md](./templates/example-typescript-standards.md)** — TypeScript coding standards
- **[templates/example-architecture-patterns.md](./templates/example-architecture-patterns.md)** — Architecture patterns guide

### Example Hooks (Ready to Use)

- **[templates/example-lint-on-save.json](./templates/example-lint-on-save.json)** — Run linter on file save
- **[templates/example-test-after-task.json](./templates/example-test-after-task.json)** — Run tests after task completion
- **[templates/example-review-write-ops.json](./templates/example-review-write-ops.json)** — Review write operations before execution

## 🚀 Quick Start

### For Understanding Kiro Skills

1. **Start here:** [README.md](./README.md)
2. **Pick a skill:** Choose from engineering or productivity skills
3. **Read the guide:** Understand how to use the skill in Kiro
4. **Apply the skill:** Use it in your Kiro workflow

### For Using Templates in Your Project

1. **Start here:** [TEMPLATES-SUMMARY.md](./TEMPLATES-SUMMARY.md)
2. **Copy templates:** `cp -r templates /path/to/your-project/.kiro/`
3. **Customize:** Edit files to match your project
4. **Test:** Restart Kiro and verify

### For Transferring to Other Projects

1. **Start here:** [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)
2. **Copy files:** `cp -r templates /path/to/new-project/.kiro/`
3. **Customize:** Edit files for the new project
4. **Test:** Verify steering files and hooks work

## 📖 How to Use This Directory

### If You Want to...

**Understand how to use engineering skills in Kiro**
→ Read [README.md](./README.md) and pick a skill guide

**Understand how to use productivity skills in Kiro**
→ Read [README.md](./README.md) and pick a skill guide

**Create steering files for your project**
→ Read [templates/README.md](./templates/README.md) and use templates

**Create hooks for your project**
→ Read [templates/README.md](./templates/README.md) and use templates

**Transfer steering files to another project**
→ Read [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)

**Transfer hooks to another project**
→ Read [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)

**Get a quick overview of everything**
→ Read [TEMPLATES-SUMMARY.md](./TEMPLATES-SUMMARY.md)

## 🎯 Typical Workflows

### Building a Feature with Kiro

```
1. Validate idea with grill-me
2. Prototype design with prototype
3. Create Kiro spec (requirements-first or design-first)
4. Generate requirements.md, design.md, tasks.md
5. Execute tasks using TDD
6. Use zoom-out when encountering unfamiliar code
7. Use diagnose if bugs appear
8. Complete feature
9. Use improve-codebase-architecture to find refactoring opportunities
```

### Setting Up Kiro for Your Project

```
1. Copy templates directory to .kiro/
2. Customize steering files for your project
3. Customize hooks for your project
4. Restart Kiro
5. Verify steering files are loaded
6. Verify hooks trigger correctly
7. Commit to repository
8. Share with team
```

### Transferring Kiro Setup to Another Project

```
1. Copy templates directory from current project
2. Paste into new project's .kiro/
3. Customize steering files for new project
4. Customize hooks for new project
5. Test thoroughly
6. Commit to repository
7. Share with team
```

## 📊 File Organization

```
docs/convert/
├── INDEX.md (this file)
├── README.md (comprehensive overview)
├── TEMPLATES-SUMMARY.md (quick summary)
├── TRANSFER-GUIDE.md (transfer instructions)
│
├── Engineering Skills Guides/
│   ├── tdd-for-kiro.md
│   ├── diagnose-for-kiro.md
│   ├── prototype-for-kiro.md
│   ├── grill-with-docs-for-kiro.md
│   ├── improve-codebase-architecture-for-kiro.md
│   ├── to-issues-for-kiro.md
│   ├── to-prd-for-kiro.md
│   ├── triage-for-kiro.md
│   └── zoom-out-for-kiro.md
│
├── Productivity Skills Guides/
│   ├── caveman-for-kiro.md
│   ├── grill-me-for-kiro.md
│   ├── handoff-for-kiro.md
│   └── write-a-skill-for-kiro.md
│
└── templates/
    ├── README.md
    ├── steering-template.md
    ├── hook-template.json
    ├── example-typescript-standards.md
    ├── example-architecture-patterns.md
    ├── example-lint-on-save.json
    ├── example-test-after-task.json
    └── example-review-write-ops.json
```

## 🔗 Related Resources

- [Engineering Skills](../skills/engineering/README.md) — Original skill documentation
- [Productivity Skills](../skills/productivity/README.md) — Original skill documentation
- [Kiro Documentation](https://kiro.dev/docs) — Official Kiro docs
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows) — Spec workflow documentation
- [Kiro Steering Files](https://kiro.dev/docs/steering) — Steering file documentation
- [Kiro Hooks](https://kiro.dev/docs/hooks) — Hooks documentation

## 💡 Key Concepts

### Vertical Slices
Each task should be a thin vertical slice that cuts through all layers (schema, API, UI, tests). Each slice is independently demoable.

### Deep Modules
Modules with simple interfaces and complex implementations. High leverage for callers, good locality for maintainers, easy to test.

### Domain Language
Use consistent terminology from CONTEXT.md. Helps Kiro understand your project's domain and make better decisions.

### Feedback Loops
Fast, deterministic signals for validation. Used in TDD (red-green-refactor) and diagnose (build feedback loop).

## ✅ Checklist

### For Using Skills in Kiro

- [ ] Read [README.md](./README.md) to understand all skills
- [ ] Pick a skill that matches your current task
- [ ] Read the skill's conversion guide
- [ ] Apply the skill's methodology in Kiro
- [ ] Iterate and refine

### For Setting Up Steering Files & Hooks

- [ ] Read [TEMPLATES-SUMMARY.md](./TEMPLATES-SUMMARY.md)
- [ ] Copy templates to your project
- [ ] Customize steering files for your project
- [ ] Customize hooks for your project
- [ ] Test thoroughly
- [ ] Commit to repository
- [ ] Share with team

### For Transferring to Another Project

- [ ] Read [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)
- [ ] Copy templates from current project
- [ ] Paste into new project's .kiro/
- [ ] Customize for new project
- [ ] Test thoroughly
- [ ] Commit to repository
- [ ] Share with team

## 🆘 Need Help?

### Understanding a Skill

1. Read the skill's conversion guide (e.g., [tdd-for-kiro.md](./tdd-for-kiro.md))
2. Check the "Workflow Example" section
3. Review "Best Practices" and "Common Pitfalls"
4. See "Integration with Kiro Workflows"

### Creating Steering Files

1. Read [templates/README.md](./templates/README.md)
2. Copy [templates/steering-template.md](./templates/steering-template.md)
3. Customize for your project
4. Test in Kiro

### Creating Hooks

1. Read [templates/README.md](./templates/README.md)
2. Copy [templates/hook-template.json](./templates/hook-template.json)
3. Customize for your project
4. Test in Kiro

### Transferring to Another Project

1. Read [TRANSFER-GUIDE.md](./TRANSFER-GUIDE.md)
2. Follow the quick transfer process
3. Customize for the new project
4. Test thoroughly

## 📝 Notes

- All guides are designed to be self-contained and transferable
- Templates can be customized for any language or tool
- Steering files and hooks are project-agnostic and reusable
- All documentation includes examples and best practices
- Troubleshooting sections help resolve common issues

## 🎓 Learning Path

### Beginner

1. Read [README.md](./README.md) — Understand all skills
2. Pick one skill (e.g., TDD)
3. Read [tdd-for-kiro.md](./tdd-for-kiro.md)
4. Apply in a simple task

### Intermediate

1. Use multiple skills together
2. Create steering files for your project
3. Create hooks for your workflow
4. Customize templates for your needs

### Advanced

1. Transfer steering files to other projects
2. Create custom steering files for specialized domains
3. Create custom hooks for complex workflows
4. Extend Kiro with custom capabilities

---

**Last Updated:** May 2026

**Version:** 1.0.0

**Status:** Complete and ready for use
