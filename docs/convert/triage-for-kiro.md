# Converting Triage Skill to Kiro

## Overview

The **triage** skill moves issues through a state machine of triage roles on an issue tracker. It's designed for GitHub/GitLab issue management. In Kiro, triage is **not directly applicable** since Kiro uses specs instead of issues. However, the triage methodology can inform **spec prioritization and status tracking**.

## How Triage Fits in Kiro

Triage is **not part of the Kiro spec workflow**. Instead, its concepts can be adapted for:

1. **Spec prioritization** — which specs to work on first
2. **Spec status tracking** — where specs are in the workflow
3. **Issue-to-spec conversion** — converting GitHub issues to Kiro specs

## Kiro Integration Points

### 1. Spec Prioritization

When you have multiple specs, use triage concepts to prioritize:

```markdown
## Spec Triage

### Needs Triage (maintainer evaluation)
- spec: user-authentication
- reason: New feature, needs prioritization

### Ready for Implementation (AFK)
- spec: password-reset
- reason: Fully specified, ready for tasks

### Ready for Human Review (HITL)
- spec: payment-processing
- reason: Needs design review before implementation

### Blocked
- spec: analytics-dashboard
- reason: Waiting on data warehouse setup
```

### 2. Spec Status Tracking

Track specs through a state machine similar to triage:

```markdown
## Spec States

- **needs-triage**: Spec created, needs prioritization
- **in-progress**: Spec is being worked on
- **ready-for-implementation**: All phases complete, ready for tasks
- **blocked**: Waiting on external dependency
- **completed**: All tasks done, feature shipped
- **wontfix**: Spec cancelled or deprioritized
```

### 3. Converting GitHub Issues to Kiro Specs

When you have GitHub issues and want to convert them to Kiro specs:

```
Step 1: Triage GitHub issue
- Understand the issue
- Determine if it's a bug or feature

Step 2: Create Kiro spec
- If bug: /spec bugfix
- If feature: /spec feature

Step 3: Generate spec documents
- requirements.md
- design.md
- tasks.md

Step 4: Reference GitHub issue
- Link to GitHub issue in spec
- Close GitHub issue with reference to Kiro spec
```

## Workflow Example

### Scenario: Triaging GitHub issues and converting to Kiro specs

**Step 1: Review GitHub issues**

```
Issue #42: "Add user authentication"
- Category: enhancement
- State: needs-triage
- Description: Users should be able to sign up, log in, reset password

Issue #43: "Login form crashes on mobile"
- Category: bug
- State: needs-triage
- Description: Login form throws error on mobile devices

Issue #44: "Add two-factor authentication"
- Category: enhancement
- State: needs-triage
- Description: Users should be able to enable 2FA
```

**Step 2: Triage issues**

```
Issue #42: "Add user authentication"
- Category: enhancement
- Recommendation: ready-for-agent (fully specified)
- Action: Create Kiro spec

Issue #43: "Login form crashes on mobile"
- Category: bug
- Recommendation: needs-info (need reproduction steps)
- Action: Ask for more details

Issue #44: "Add two-factor authentication"
- Category: enhancement
- Recommendation: ready-for-human (needs design review)
- Action: Schedule design review
```

**Step 3: Create Kiro specs for ready-for-agent issues**

```
Issue #42: "Add user authentication"
→ Create Kiro spec

/spec feature
Workflow: Requirements-First
Feature name: user-authentication

# Generate requirements.md, design.md, tasks.md
```

**Step 4: Reference GitHub issue in Kiro spec**

```markdown
# User Authentication

## GitHub Issue
Reference: #42 - Add user authentication

## Overview
Add user authentication system allowing users to sign up, log in, reset passwords...
```

**Step 5: Close GitHub issue with reference**

```
GitHub Issue #42 Comment:
"This feature is now tracked in Kiro spec: user-authentication
See: .kiro/specs/user-authentication/

Closing this issue in favor of Kiro spec workflow."
```

## Best Practices for Kiro

### 1. Adapt Triage States to Specs

Map GitHub triage states to Kiro spec states:

```markdown
GitHub Triage State → Kiro Spec State

needs-triage → needs-triage
  (Spec created, needs prioritization)

ready-for-agent → ready-for-implementation
  (Spec complete, ready for tasks)

ready-for-human → ready-for-human
  (Spec needs human review before implementation)

needs-info → blocked
  (Spec waiting on information)

wontfix → wontfix
  (Spec cancelled or deprioritized)
```

### 2. Prioritize Specs

When you have multiple specs, prioritize them:

```markdown
## Spec Priority

### P0 (Critical)
- spec: user-authentication
- reason: Blocks other features

### P1 (High)
- spec: password-reset
- reason: Important for user experience

### P2 (Medium)
- spec: two-factor-authentication
- reason: Nice to have, can wait

### P3 (Low)
- spec: analytics-dashboard
- reason: Not blocking anything
```

### 3. Track Spec Status

Maintain a spec status board:

```markdown
## Spec Status

### In Progress
- user-authentication: 60% complete (design phase)
- password-reset: 30% complete (requirements phase)

### Ready for Implementation
- email-verification: 100% complete (all phases done)

### Blocked
- two-factor-authentication: Waiting on security review

### Completed
- user-signup: Shipped in v1.0
```

### 4. Convert Issues to Specs

When converting GitHub issues to Kiro specs:

```markdown
## Issue to Spec Conversion

GitHub Issue #42: "Add user authentication"
↓
Kiro Spec: user-authentication
↓
requirements.md: User stories and acceptance criteria
design.md: Architecture and technical decisions
tasks.md: Implementation tasks
↓
Close GitHub issue with reference to Kiro spec
```

### 5. Reference GitHub Issues in Specs

When creating a Kiro spec from a GitHub issue:

```markdown
# User Authentication

## GitHub Issue
Reference: #42 - Add user authentication
Link: https://github.com/org/repo/issues/42

## Overview
Add user authentication system...
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Triage GitHub issue
- Determine if it's ready for implementation

Step 2: Create Kiro spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 3: Generate requirements.md
- Document user stories

Step 4: Generate design.md
- Document architecture

Step 5: Generate tasks.md
- Ready for implementation

Step 6: Close GitHub issue
- Reference Kiro spec
- Link to tasks.md
```

### With Design-First Workflow

```
Step 1: Triage GitHub issue
- Determine if design review is needed

Step 2: Create Kiro spec (design-first)
/spec feature
Workflow: Design-First
Feature name: user-authentication

Step 3: Generate design.md
- Document architecture

Step 4: Generate requirements.md
- Derived from design

Step 5: Generate tasks.md
- Ready for implementation

Step 6: Close GitHub issue
- Reference Kiro spec
```

## Common Pitfalls

### ❌ Don't: Keep issues and specs in sync

Choose one system: either GitHub issues or Kiro specs.

```
❌ WRONG:
Maintain both GitHub issues and Kiro specs for same feature

✅ RIGHT:
Convert GitHub issue to Kiro spec
Close GitHub issue with reference to Kiro spec
```

### ❌ Don't: Triage without understanding

Always explore the issue before triaging.

```
❌ WRONG:
Triage issue without reading full description

✅ RIGHT:
Read issue, explore codebase, understand impact, then triage
```

### ❌ Don't: Ignore dependencies

When triaging, consider dependencies between issues.

```
❌ WRONG:
Prioritize password-reset before user-authentication

✅ RIGHT:
Prioritize user-authentication first (password-reset depends on it)
```

### ✅ Do: Prioritize specs

Maintain a clear priority order for specs.

### ✅ Do: Track spec status

Keep specs moving through the workflow.

### ✅ Do: Reference GitHub issues

Link Kiro specs to GitHub issues for traceability.

## Kiro Commands

### Create a feature spec from GitHub issue
```
/spec feature
Workflow: Requirements-First
Feature name: [from GitHub issue]
```

### View spec status
```
Open: .kiro/specs/
```

### Reference GitHub issue in spec
```
Edit: .kiro/specs/{feature-name}/requirements.md
Add: ## GitHub Issue
     Reference: #42 - Issue title
```

## See Also

- [Triage Skill](../skills/engineering/triage/SKILL.md)
- [Triage: Agent Brief](../skills/engineering/triage/AGENT-BRIEF.md)
- [Triage: Out of Scope](../skills/engineering/triage/OUT-OF-SCOPE.md)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
- [Kiro Requirements Phase](https://kiro.dev/docs/spec-workflows/requirements)
