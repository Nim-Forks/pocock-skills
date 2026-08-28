# Kiro Setup for Skills Repository

This document describes the Kiro configuration implemented for this repository.

## What Was Implemented

### ✅ Steering Files (2 files)

Located in `.kiro/steering/`:

1. **skills-repository-standards.md** (auto-included)
   - Documents standards for creating and maintaining skills
   - Covers skill structure, SKILL.md format, naming conventions
   - Includes domain language usage and ADR references
   - Provides quality checklist for new skills

2. **kiro-conversion-guide.md** (manual reference)
   - Reference guide for Kiro conversion documentation
   - Links to all conversion guides and templates
   - Explains vertical slices, deep modules, domain language
   - Shows how to use skills in Kiro workflows

### ✅ Hooks (3 hooks)

Located in `.kiro/hooks/`:

1. **lint-markdown-on-save.json**
   - Triggered when markdown files are saved
   - Reviews for proper formatting, broken links, documentation standards
   - Helps maintain consistent documentation

2. **validate-skill-format.json**
   - Triggered when SKILL.md files are saved
   - Validates front-matter, description format, content length
   - Ensures all skills follow repository standards

3. **review-conversion-docs.json**
   - Triggered when conversion guide files are saved
   - Reviews for accurate Kiro integration, clear examples, consistency
   - Keeps conversion documentation current and accurate

### ✅ Configuration File

Located in `.kiro/README.md`:
- Explains all steering files and hooks
- Provides quick start instructions
- Includes troubleshooting guide
- Links to related documentation

## How to Use

### For Creating New Skills

1. Read `.kiro/steering/skills-repository-standards.md`
2. Create new skill directory: `skills/[category]/[skill-name]/`
3. Create `SKILL.md` with proper front-matter
4. Save file (hook validates format automatically)
5. Add supporting files if needed

### For Working with Kiro Specs

1. Reference `.kiro/steering/kiro-conversion-guide.md` with `#` in chat
2. Pick a skill from `docs/convert/` conversion guides
3. Follow the workflow examples
4. Use templates from `docs/convert/templates/`

### For Updating Documentation

1. Edit markdown files
2. Save file (hook reviews for consistency automatically)
3. Check suggestions from hook
4. Iterate until satisfied

## File Structure

```
skills/
├── .kiro/
│   ├── README.md (configuration guide)
│   ├── steering/
│   │   ├── skills-repository-standards.md (auto-included)
│   │   └── kiro-conversion-guide.md (manual reference)
│   └── hooks/
│       ├── lint-markdown-on-save.json
│       ├── validate-skill-format.json
│       └── review-conversion-docs.json
├── docs/
│   └── convert/
│       ├── INDEX.md (complete index)
│       ├── README.md (comprehensive overview)
│       ├── TEMPLATES-SUMMARY.md (quick summary)
│       ├── TRANSFER-GUIDE.md (transfer instructions)
│       ├── [14 skill conversion guides]
│       └── templates/
│           ├── [2 customizable templates]
│           ├── [2 example steering files]
│           ├── [3 example hooks]
│           └── README.md (templates guide)
├── skills/
│   ├── engineering/
│   ├── productivity/
│   └── deprecated/
└── KIRO-SETUP.md (this file)
```

## Key Features

### Steering Files

✅ **skills-repository-standards.md**
- Auto-included in all Kiro sessions
- Documents skill structure and standards
- Provides quality checklist
- References domain language and ADRs

✅ **kiro-conversion-guide.md**
- Manual reference (use with `#` in chat)
- Links to all conversion guides
- Explains Kiro workflow patterns
- Shows skill integration examples

### Hooks

✅ **lint-markdown-on-save.json**
- Runs on markdown file save
- Reviews formatting and consistency
- Helps maintain documentation quality

✅ **validate-skill-format.json**
- Runs on SKILL.md file save
- Validates front-matter and format
- Ensures skill standards compliance

✅ **review-conversion-docs.json**
- Runs on conversion guide file save
- Reviews for accuracy and consistency
- Keeps documentation current

## Integration with Conversion Guides

The Kiro setup works with the comprehensive conversion guides in `docs/convert/`:

### Engineering Skills (9 guides)
- tdd-for-kiro.md
- diagnose-for-kiro.md
- prototype-for-kiro.md
- grill-with-docs-for-kiro.md
- improve-codebase-architecture-for-kiro.md
- to-issues-for-kiro.md
- to-prd-for-kiro.md
- triage-for-kiro.md
- zoom-out-for-kiro.md

### Productivity Skills (4 guides)
- caveman-for-kiro.md
- grill-me-for-kiro.md
- handoff-for-kiro.md
- write-a-skill-for-kiro.md

### Templates (8 files)
- steering-template.md (customizable)
- hook-template.json (customizable)
- example-typescript-standards.md (ready to use)
- example-architecture-patterns.md (ready to use)
- example-lint-on-save.json (ready to use)
- example-test-after-task.json (ready to use)
- example-review-write-ops.json (ready to use)
- templates/README.md (comprehensive guide)

## Quick Start

### Step 1: Restart Kiro

Restart your Kiro session to load the new steering files and hooks.

### Step 2: Reference Steering Files

In your Kiro chat, reference the steering files:

```
# Reference the skills repository standards
#skills-repository-standards

# Reference the Kiro conversion guide
#kiro-conversion-guide
```

### Step 3: Use Conversion Guides

When working with Kiro specs, reference the conversion guides:

```
I want to implement user authentication with TDD.
See docs/convert/tdd-for-kiro.md for the methodology.
```

### Step 4: Create New Skills

When creating new skills, the hook will validate format automatically:

1. Create `skills/[category]/[skill-name]/SKILL.md`
2. Save file
3. Hook validates format
4. Follow suggestions if any

## Customization

### Adding New Steering Files

1. Copy `docs/convert/templates/steering-template.md`
2. Create new file in `.kiro/steering/`
3. Add front-matter with `inclusion: auto` or `inclusion: manual`
4. Document your project's standards

### Adding New Hooks

1. Copy `docs/convert/templates/hook-template.json`
2. Create new file in `.kiro/hooks/`
3. Configure event type and action
4. Test by triggering the event

### Transferring to Other Projects

1. Copy `.kiro/` directory to new project
2. Customize steering files for new project
3. Customize hooks for new project's tools
4. Restart Kiro

See `docs/convert/TRANSFER-GUIDE.md` for detailed instructions.

## Troubleshooting

### Steering File Not Loading

1. Check file is in `.kiro/steering/` directory
2. Verify front-matter is correct
3. Check file name ends with `.md`
4. Restart Kiro session

### Hook Not Triggering

1. Check hook is in `.kiro/hooks/` directory
2. Verify JSON syntax is valid
3. Check event type matches your action
4. Verify file patterns match your files
5. Restart Kiro session

### Hook Running Too Slowly

1. Increase `timeout` value in hook
2. Optimize command if using `runCommand`
3. Check system resources
4. Consider running hook less frequently

## Documentation

### In This Repository

- `.kiro/README.md` — Kiro configuration guide
- `docs/convert/INDEX.md` — Complete index of conversion guides
- `docs/convert/README.md` — Comprehensive overview
- `docs/convert/TEMPLATES-SUMMARY.md` — Templates guide
- `docs/convert/TRANSFER-GUIDE.md` — Transfer instructions

### External Resources

- [Kiro Documentation](https://kiro.dev/docs)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
- [Kiro Steering Files](https://kiro.dev/docs/steering)
- [Kiro Hooks](https://kiro.dev/docs/hooks)

## Next Steps

1. **Restart Kiro** — Load the new steering files and hooks
2. **Read steering files** — Understand repository standards
3. **Review conversion guides** — See how to use skills in Kiro
4. **Create new skills** — Follow standards in steering file
5. **Use Kiro specs** — Apply conversion guides to your work

## Summary

The Kiro setup for this repository includes:

✅ **2 steering files** — Repository standards and conversion guide reference
✅ **3 hooks** — Validate skills, review documentation, lint markdown
✅ **14 conversion guides** — How to use engineering and productivity skills in Kiro
✅ **8 templates** — Reusable steering files and hooks for other projects
✅ **Comprehensive documentation** — Guides, examples, and troubleshooting

Everything is ready to use. Restart Kiro and start building with the skills!

---

**Last Updated:** May 2026

**Version:** 1.0.0

**Status:** Complete and ready for use
