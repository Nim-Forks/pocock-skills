# Converting Grill-Me Skill to Kiro

## Overview

The **grill-me** skill is a methodology for getting relentlessly interviewed about a plan or design until reaching shared understanding. It's similar to grill-with-docs but focused on **user input** rather than documentation. In Kiro, use it to validate specs before implementation.

## How Grill-Me Fits in Kiro

Grill-me is **not part of the spec workflow**. Instead, it's a **validation tool** you use:

1. **Before creating a spec** — to validate rough ideas
2. **During design phase** — to stress-test design decisions
3. **Before task execution** — to ensure clarity

## Kiro Integration Points

### 1. Pre-Spec Validation

Before creating a Kiro spec, use grill-me to validate your idea:

```
Rough idea: "Add user authentication"

Step 1: Use grill-me
/grill-me

Step 2: Get interviewed
- What does authentication include? (signup, login, logout, password reset?)
- How should sessions work? (JWT, cookies, localStorage?)
- What about password requirements? (length, complexity?)
- How long should sessions last? (30 days, 1 hour?)

Step 3: Reach shared understanding
- All decisions clarified
- All branches of decision tree explored

Step 4: Create Kiro spec
- Now you have clear requirements
- Create spec with confidence
```

### 2. During Design Phase

When designing a feature, use grill-me to stress-test design:

```
Step 1: Generate design.md
Feature: "Add two-factor authentication"

Step 2: Use grill-me
/grill-me

Step 3: Get interviewed
- How should 2FA integrate with existing auth?
- What methods? (SMS, email, authenticator app?)
- What if user loses their 2FA device?
- How long should 2FA codes be valid?

Step 4: Refine design
- Design is now stress-tested
- All edge cases considered
```

### 3. Before Task Execution

Before executing tasks, use grill-me to ensure clarity:

```
Step 1: Generate tasks.md
Feature: "Add user authentication"

Step 2: Use grill-me
/grill-me

Step 3: Get interviewed
- Are task dependencies correct?
- Is granularity right? (too coarse/too fine?)
- Are acceptance criteria clear?
- Any ambiguities in task descriptions?

Step 4: Execute tasks
- Now you understand exactly what to build
```

## Workflow Example

### Scenario: Validating a feature idea with grill-me

**Step 1: Have a rough idea**

```
"We need to add user authentication to our app"
```

**Step 2: Use grill-me to validate**

```
/grill-me

# Grill-me starts interviewing
```

**Step 3: Get interviewed**

```
Question 1: What does authentication include?
- Just login/logout?
- Or also signup, password reset, email verification?

Recommendation: Include signup, login, logout, password reset

Question 2: How should sessions work?
- JWT tokens?
- Session cookies?
- localStorage?

Recommendation: JWT tokens (stateless, scalable)

Question 3: What about password requirements?
- Minimum length?
- Complexity requirements?

Recommendation: 8+ chars, uppercase, number, special char

Question 4: How long should sessions last?
- 30 days?
- 1 hour?
- Configurable?

Recommendation: 30 days for web, 1 hour for sensitive operations

Question 5: What about password reset?
- Email verification?
- Security questions?
- SMS verification?

Recommendation: Email verification with 24-hour token expiry

Question 6: Should we support social login?
- Google?
- GitHub?
- Facebook?

Recommendation: Not in v1, add later if needed

Question 7: What about two-factor authentication?
- Required or optional?
- Which methods? (SMS, email, authenticator app?)

Recommendation: Optional, support authenticator app first
```

**Step 4: Reach shared understanding**

```
All questions answered. Decision tree fully explored.

Summary:
- Authentication includes: signup, login, logout, password reset
- Sessions: JWT tokens, 30-day expiry
- Passwords: 8+ chars, uppercase, number, special char
- Password reset: Email verification, 24-hour token
- Social login: Not in v1
- 2FA: Optional, authenticator app only
```

**Step 5: Create Kiro spec**

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

# Now you have clear requirements from grill-me session
# Create spec with confidence
```

**Step 6: Generate requirements.md**

```markdown
# User Authentication

## Overview
Add user authentication system with signup, login, logout, and password reset.

## User Stories
1. As a new user, I want to sign up with email/password
2. As a user, I want to log in with email/password
3. As a user, I want to reset my forgotten password
4. As a user, I want to stay logged in across page reloads
5. As a user, I want to log out

## Implementation Decisions
(Based on grill-me session)
- Sessions: JWT tokens, 30-day expiry
- Passwords: 8+ chars, uppercase, number, special char
- Password reset: Email verification, 24-hour token
- Social login: Not in v1
- 2FA: Optional, authenticator app only
```

## Best Practices for Kiro

### 1. Use Grill-Me Before Creating Spec

Don't create a spec without validating your idea first:

```markdown
❌ WRONG:
Create spec immediately

✅ RIGHT:
1. Use grill-me to validate idea
2. Reach shared understanding
3. Create spec with clarity
```

### 2. Ask One Question at a Time

Grill-me asks questions one at a time, waiting for your answer:

```markdown
✅ GOOD:
Question 1: What does authentication include?
[Wait for answer]

Question 2: How should sessions work?
[Wait for answer]

❌ BAD:
Ask all questions at once
```

### 3. Explore Codebase When Needed

If a question can be answered by exploring the codebase, grill-me will do that:

```markdown
Question: How does the current session system work?

Grill-me: Let me explore the codebase...
[Reads existing session code]

Based on existing code, I recommend...
```

### 4. Reach Shared Understanding

The goal is to reach shared understanding, not just answer questions:

```markdown
✅ GOOD:
- All questions answered
- All branches of decision tree explored
- Shared understanding reached
- Ready to create spec

❌ BAD:
- Questions answered but unclear
- Some branches unexplored
- Ambiguities remain
```

### 5. Document Decisions

After grill-me session, document the decisions:

```markdown
## Grill-Me Session Summary

**Decisions made:**
- Authentication includes: signup, login, logout, password reset
- Sessions: JWT tokens, 30-day expiry
- Passwords: 8+ chars, uppercase, number, special char
- Password reset: Email verification, 24-hour token

**Deferred to v2:**
- Social login
- Two-factor authentication
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Have rough idea
Step 2: Use grill-me to validate
Step 3: Create spec (requirements-first)
Step 4: Generate requirements.md
Step 5: Generate design.md
Step 6: Generate tasks.md
```

### With Design-First Workflow

```
Step 1: Have rough idea
Step 2: Use grill-me to validate
Step 3: Create spec (design-first)
Step 4: Generate design.md
Step 5: Generate requirements.md
Step 6: Generate tasks.md
```

### With Prototype

```
Step 1: Have rough idea
Step 2: Use prototype to explore design
Step 3: Use grill-me to validate design
Step 4: Create Kiro spec
Step 5: Generate spec documents
```

## Common Pitfalls

### ❌ Don't: Skip grill-me for simple features

Even simple features benefit from grill-me validation.

```
❌ WRONG:
"This is simple, I don't need grill-me"

✅ RIGHT:
Use grill-me to catch edge cases and clarify assumptions
```

### ❌ Don't: Create spec without grill-me

Specs created without validation often have ambiguities.

```
❌ WRONG:
Create spec immediately

✅ RIGHT:
Use grill-me first, then create spec
```

### ❌ Don't: Ignore grill-me recommendations

Grill-me provides recommendations based on experience.

```
❌ WRONG:
Ignore recommendations

✅ RIGHT:
Consider recommendations, discuss if you disagree
```

### ✅ Do: Use grill-me for validation

Grill-me catches ambiguities and edge cases.

### ✅ Do: Reach shared understanding

The goal is shared understanding, not just answers.

### ✅ Do: Document decisions

Capture decisions from grill-me session for spec.

## Kiro Commands

### Start grill-me session
```
/grill-me
```

### During grill-me session
```
# Answer questions one at a time
# Grill-me will ask follow-up questions
# Continue until shared understanding is reached
```

### After grill-me session
```
# Create Kiro spec with validated idea
/spec feature
Workflow: Requirements-First
Feature name: [from grill-me session]
```

## See Also

- [Grill-Me Skill](../skills/productivity/grill-me/SKILL.md)
- [Grill-With-Docs Skill](../skills/engineering/grill-with-docs/SKILL.md)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
- [Kiro Requirements Phase](https://kiro.dev/docs/spec-workflows/requirements)
