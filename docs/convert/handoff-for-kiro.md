# Converting Handoff Skill to Kiro

## Overview

The **handoff** skill compacts the current conversation into a handoff document for another agent to pick up. In Kiro, this translates to **documenting spec progress** — use it to hand off incomplete specs or implementation work to another session.

## How Handoff Fits in Kiro

Handoff is **not part of the spec workflow**. Instead, it's a **continuity tool** you use:

1. **Between spec phases** — to hand off from requirements to design
2. **Between sessions** — to continue work in a new session
3. **Between team members** — to transfer work to another developer

## Kiro Integration Points

### 1. Between Spec Phases

When handing off from one phase to the next:

```
Step 1: Complete requirements phase
- requirements.md is done
- User has approved

Step 2: Create handoff document
/handoff

What will the next session be used for?
"Generate design.md for user-authentication feature"

Step 3: Handoff document created
- Summarizes requirements phase
- References requirements.md
- Suggests skills for design phase (grill-with-docs, prototype)
- Ready for next session
```

### 2. Between Sessions

When continuing work in a new session:

```
Session 1:
- Create spec
- Generate requirements.md
- Partial design work

Step 1: Create handoff document
/handoff

What will the next session be used for?
"Complete design.md and generate tasks.md"

Session 2:
- Read handoff document
- Continue from where Session 1 left off
- Complete design.md
- Generate tasks.md
```

### 3. Between Team Members

When transferring work to another developer:

```
Developer 1:
- Create spec
- Generate requirements.md
- Generate design.md

Step 1: Create handoff document
/handoff

What will the next session be used for?
"Implement tasks from user-authentication spec"

Developer 2:
- Read handoff document
- Understand context and decisions
- Execute tasks.md
```

## Workflow Example

### Scenario: Handing off between spec phases

**Step 1: Complete requirements phase**

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

# Generate requirements.md
# User approves requirements
```

**Step 2: Create handoff document**

```
/handoff

What will the next session be used for?
"Generate design.md for user-authentication feature"
```

**Step 3: Handoff document created**

```markdown
# Handoff: User Authentication Feature

## Current Status
- Spec created: user-authentication
- Phase: Requirements complete
- Next phase: Design

## What's Done
- requirements.md: Complete and approved
- User stories: 5 stories defined
- Acceptance criteria: All stories have criteria

## What's Next
- Generate design.md
- Document architecture decisions
- Identify modules to build/modify
- Suggest ADRs if needed

## Key Decisions Made
- Authentication includes: signup, login, logout, password reset
- Sessions: JWT tokens, 30-day expiry
- Passwords: 8+ chars, uppercase, number, special char
- Password reset: Email verification, 24-hour token

## Suggested Skills
- grill-with-docs: Sharpen terminology during design
- prototype: Validate session management approach
- improve-codebase-architecture: Identify deep modules

## References
- Spec: .kiro/specs/user-authentication/
- Requirements: .kiro/specs/user-authentication/requirements.md
- CONTEXT.md: CONTEXT.md (for domain glossary)
- ADRs: docs/adr/ (for existing decisions)

## Notes
- User approved all requirements
- No blockers identified
- Ready to proceed with design phase
```

**Step 4: Next session reads handoff**

```
Session 2 starts:
- Read handoff document
- Understand current status
- Know what's next
- Continue with design phase

/spec feature
Feature name: user-authentication

# Generate design.md
# (Informed by handoff document)
```

## Best Practices for Kiro

### 1. Create Handoff at Phase Boundaries

Create handoff documents when transitioning between phases:

```markdown
✅ GOOD:
- After requirements phase → handoff for design
- After design phase → handoff for tasks
- After task execution → handoff for next task

❌ BAD:
- In the middle of a phase
- Without clear next steps
```

### 2. Reference Existing Artifacts

Don't duplicate content. Reference existing files:

```markdown
✅ GOOD:
"See requirements.md for user stories"
"See design.md for architecture"
"See tasks.md for implementation tasks"

❌ BAD:
Copy entire requirements.md into handoff
Duplicate content in multiple places
```

### 3. Summarize Key Decisions

Include key decisions made so far:

```markdown
## Key Decisions Made
- Authentication includes: signup, login, logout, password reset
- Sessions: JWT tokens, 30-day expiry
- Passwords: 8+ chars, uppercase, number, special char
- Password reset: Email verification, 24-hour token
```

### 4. Suggest Relevant Skills

Recommend skills for the next session:

```markdown
## Suggested Skills
- grill-with-docs: Sharpen terminology during design
- prototype: Validate session management approach
- improve-codebase-architecture: Identify deep modules
```

### 5. Include Clear Next Steps

Make it obvious what the next session should do:

```markdown
## What's Next
1. Generate design.md
2. Document architecture decisions
3. Identify modules to build/modify
4. Suggest ADRs if needed
5. Generate tasks.md
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
Step 2: Generate requirements.md
Step 3: Create handoff for design phase
/handoff

Step 4: Next session reads handoff
Step 5: Generate design.md
Step 6: Create handoff for tasks phase
/handoff

Step 7: Next session reads handoff
Step 8: Generate tasks.md
Step 9: Execute tasks
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
Step 2: Generate design.md
Step 3: Create handoff for requirements phase
/handoff

Step 4: Next session reads handoff
Step 5: Generate requirements.md
Step 6: Create handoff for tasks phase
/handoff

Step 7: Next session reads handoff
Step 8: Generate tasks.md
Step 9: Execute tasks
```

### With Task Execution

```
Step 1: Execute Task 1
Step 2: Create handoff for Task 2
/handoff

What will the next session be used for?
"Execute Task 2 of user-authentication spec"

Step 3: Next session reads handoff
Step 4: Execute Task 2
Step 5: Create handoff for Task 3
/handoff
```

## Common Pitfalls

### ❌ Don't: Duplicate content in handoff

Reference existing files instead of copying content.

```
❌ WRONG:
Copy entire requirements.md into handoff document

✅ RIGHT:
"See requirements.md for user stories"
"See design.md for architecture"
```

### ❌ Don't: Create handoff without clear next steps

Make it obvious what the next session should do.

```
❌ WRONG:
"Continue working on the feature"

✅ RIGHT:
"Generate design.md with architecture decisions"
"Identify modules to build/modify"
"Suggest ADRs if needed"
```

### ❌ Don't: Forget to include key decisions

Document decisions made so far.

```
❌ WRONG:
Handoff without summarizing decisions

✅ RIGHT:
Include "Key Decisions Made" section
```

### ✅ Do: Create handoff at phase boundaries

Handoff documents are most useful between phases.

### ✅ Do: Reference existing artifacts

Link to requirements.md, design.md, tasks.md, etc.

### ✅ Do: Suggest relevant skills

Recommend skills for the next session.

## Handoff Document Template

```markdown
# Handoff: [Feature Name]

## Current Status
- Spec: [feature-name]
- Phase: [requirements/design/tasks/implementation]
- Status: [% complete]

## What's Done
- [Artifact 1]: [Status]
- [Artifact 2]: [Status]

## What's Next
1. [Next step 1]
2. [Next step 2]
3. [Next step 3]

## Key Decisions Made
- [Decision 1]
- [Decision 2]
- [Decision 3]

## Suggested Skills
- [Skill 1]: [Why]
- [Skill 2]: [Why]

## References
- Spec: .kiro/specs/[feature-name]/
- Requirements: .kiro/specs/[feature-name]/requirements.md
- Design: .kiro/specs/[feature-name]/design.md
- Tasks: .kiro/specs/[feature-name]/tasks.md
- CONTEXT.md: CONTEXT.md
- ADRs: docs/adr/

## Notes
- [Any important notes]
- [Blockers or dependencies]
- [Assumptions made]
```

## Kiro Commands

### Create handoff document
```
/handoff

What will the next session be used for?
"[Description of next session's work]"
```

### View handoff document
```
# Handoff documents are saved to:
# /tmp/handoff-XXXXXX.md (or similar temp location)

# Read the file to see the handoff content
```

### Continue from handoff
```
# In next session:
# 1. Read the handoff document
# 2. Understand current status
# 3. Follow "What's Next" section
# 4. Continue work
```

## See Also

- [Handoff Skill](../skills/productivity/handoff/SKILL.md)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
- [Kiro Requirements Phase](https://kiro.dev/docs/spec-workflows/requirements)
- [Kiro Design Phase](https://kiro.dev/docs/spec-workflows/design)
- [Kiro Task Execution](https://kiro.dev/docs/spec-workflows/tasks)
