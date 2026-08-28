# Converting To-Issues Skill to Kiro

## Overview

The **to-issues** skill breaks plans into independently-grabbable issues using vertical slices. In Kiro, this translates to **generating tasks.md** — the same vertical-slice logic applies, but the output format is Kiro tasks instead of GitHub issues.

## How To-Issues Fits in Kiro

To-issues is **not a separate skill in Kiro**. Instead, its methodology is **built into Kiro's task generation**:

1. **Kiro's task generation** already uses vertical slices
2. **tasks.md** is the Kiro equivalent of GitHub issues
3. **Task dependencies** replace GitHub issue blocking relationships

## Kiro Integration Points

### 1. Task Generation in Kiro

When you generate `tasks.md` in Kiro, the subagent already applies vertical-slice logic:

```markdown
## Task 1: Create password validator module
- Vertical slice: schema + validation logic + tests
- Demoable: Can test validator in isolation

## Task 2: Integrate validator into login form
- Vertical slice: form UI + validation integration + tests
- Demoable: Can test form with validator

## Task 3: Add password reset flow
- Vertical slice: reset endpoint + email + form + tests
- Demoable: Can test full reset flow
```

### 2. When to Use To-Issues Methodology

Use the to-issues skill when:

1. **You have a plan outside Kiro** (from a meeting, email, or conversation)
2. **You want to convert it to Kiro tasks** (instead of GitHub issues)
3. **You need to validate the breakdown** before creating the spec

### 3. Workflow: Plan → Prototype → Spec → Tasks

```
Step 1: Have a plan
"Add user authentication with password reset"

Step 2: Use to-issues methodology
- Break into vertical slices
- Identify dependencies
- Quiz the user on granularity

Step 3: Create Kiro spec
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 4: Generate tasks.md
- Kiro generates tasks using the same vertical-slice logic
- Tasks match your to-issues breakdown

Step 5: Execute tasks
- Run each task through Kiro
```

## Workflow Example

### Scenario: Converting a plan to Kiro tasks

**Step 1: You have a plan**
```
Feature: "Add user authentication"

Requirements:
- Users can sign up with email/password
- Users can log in with email/password
- Users can reset forgotten password
- Users can log out
- Sessions persist across page reloads
```

**Step 2: Apply to-issues methodology**

Break into vertical slices:

```markdown
## Proposed Vertical Slices

### Slice 1: User signup (HITL)
- Schema: User table with email/password
- API: POST /auth/signup
- UI: Signup form
- Tests: Integration tests for signup flow
- Blocked by: None
- User stories: "As a new user, I want to sign up with email/password"

### Slice 2: User login (AFK)
- Schema: Session table
- API: POST /auth/login
- UI: Login form
- Tests: Integration tests for login flow
- Blocked by: Slice 1 (User table must exist)
- User stories: "As a user, I want to log in with email/password"

### Slice 3: Session persistence (AFK)
- Schema: Session tokens
- API: GET /auth/session
- UI: Check session on app load
- Tests: Integration tests for session persistence
- Blocked by: Slice 2 (Sessions must exist)
- User stories: "As a user, I want to stay logged in across page reloads"

### Slice 4: Password reset (AFK)
- Schema: Password reset tokens
- API: POST /auth/forgot-password, POST /auth/reset-password
- UI: Forgot password form, reset form
- Tests: Integration tests for reset flow
- Blocked by: Slice 1 (User table must exist)
- User stories: "As a user, I want to reset my forgotten password"

### Slice 5: Logout (AFK)
- Schema: None (uses existing session)
- API: POST /auth/logout
- UI: Logout button
- Tests: Integration tests for logout
- Blocked by: Slice 2 (Sessions must exist)
- User stories: "As a user, I want to log out"
```

**Step 3: Quiz the user**

```
Questions:
1. Does the granularity feel right? (too coarse / too fine)
   → User: "Looks good, but can we combine password reset with login?"
   
2. Are the dependency relationships correct?
   → User: "Yes, but password reset should be independent of login"
   
3. Should any slices be merged or split further?
   → User: "Split session persistence into its own task"
   
4. Are the correct slices marked as HITL and AFK?
   → User: "Signup should be HITL (needs design review)"
```

**Step 4: Revise based on feedback**

```markdown
## Revised Vertical Slices

### Slice 1: User signup (HITL)
- Blocked by: None
- Reason: Needs design review on password requirements

### Slice 2: User login (AFK)
- Blocked by: Slice 1

### Slice 3: Session persistence (AFK)
- Blocked by: Slice 2

### Slice 4: Password reset (AFK)
- Blocked by: Slice 1 (User table)
- Note: Independent of login flow

### Slice 5: Logout (AFK)
- Blocked by: Slice 2 (Sessions)
```

**Step 5: Create Kiro spec**

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

**Step 6: Generate tasks.md**

Kiro generates tasks that match your vertical slices:

```markdown
## Task 1: Create user signup flow (HITL)
- [ ] Design password requirements
- [ ] Create User schema
- [ ] Implement POST /auth/signup
- [ ] Create signup form UI
- [ ] Write integration tests

## Task 2: Create user login flow (AFK)
- [ ] Create Session schema
- [ ] Implement POST /auth/login
- [ ] Create login form UI
- [ ] Write integration tests
- Blocked by: Task 1

## Task 3: Implement session persistence (AFK)
- [ ] Implement GET /auth/session
- [ ] Check session on app load
- [ ] Write integration tests
- Blocked by: Task 2

## Task 4: Create password reset flow (AFK)
- [ ] Create PasswordReset schema
- [ ] Implement POST /auth/forgot-password
- [ ] Implement POST /auth/reset-password
- [ ] Create forgot password form
- [ ] Create reset password form
- [ ] Write integration tests
- Blocked by: Task 1

## Task 5: Implement logout (AFK)
- [ ] Implement POST /auth/logout
- [ ] Add logout button to UI
- [ ] Write integration tests
- Blocked by: Task 2
```

**Step 7: Execute tasks**

Run each task through Kiro, in dependency order.

## Best Practices for Kiro

### 1. Vertical Slices, Not Horizontal Layers

```markdown
❌ WRONG (horizontal slices):
- Task 1: Create all database schemas
- Task 2: Create all API endpoints
- Task 3: Create all UI forms
- Task 4: Write all tests

✅ RIGHT (vertical slices):
- Task 1: Signup (schema + API + UI + tests)
- Task 2: Login (schema + API + UI + tests)
- Task 3: Password reset (schema + API + UI + tests)
```

### 2. Each Task is Demoable

After completing a task, you should be able to demo it:

```markdown
✅ GOOD:
Task: "Create user signup flow"
After completion: Can sign up a new user, see it in database, get session token

❌ BAD:
Task: "Create User schema"
After completion: Schema exists, but can't actually sign up
```

### 3. Identify Dependencies Clearly

```markdown
## Task 2: Create user login flow

Blocked by: Task 1 (User schema must exist)

Why: Login requires User table to query against
```

### 4. Mark HITL vs AFK

```markdown
## Task 1: Create user signup flow (HITL)
Reason: Needs design review on password requirements

## Task 2: Create user login flow (AFK)
Reason: Can be implemented without human interaction
```

### 5. Acceptance Criteria Per Task

Each task should have clear acceptance criteria:

```markdown
## Task 1: Create user signup flow

**Acceptance criteria:**
- [ ] User can submit signup form with email/password
- [ ] Form validates email format
- [ ] Form validates password strength
- [ ] User is created in database
- [ ] Session token is returned
- [ ] Integration tests pass
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 2: Generate requirements.md
- Document user stories

Step 3: Generate design.md
- Document architecture

Step 4: Generate tasks.md
- Kiro uses vertical-slice logic (same as to-issues)
- Tasks are ready for execution
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
/spec feature
Workflow: Design-First
Feature name: user-authentication

Step 2: Generate design.md
- Document architecture

Step 3: Generate requirements.md
- Derived from design

Step 4: Generate tasks.md
- Kiro uses vertical-slice logic
- Tasks are ready for execution
```

### Converting Existing GitHub Issues

If you have GitHub issues and want to convert them to Kiro tasks:

```
Step 1: Read GitHub issues
- Understand the plan
- Note dependencies

Step 2: Create Kiro spec
/spec feature
Workflow: Requirements-First
Feature name: [from GitHub issue]

Step 3: Generate tasks.md
- Kiro generates tasks from requirements/design
- Tasks should match GitHub issue structure

Step 4: Execute Kiro tasks
- Run each task through Kiro
- Reference GitHub issue in task comments
```

## Common Pitfalls

### ❌ Don't: Create horizontal slices

Horizontal slices (all schemas, then all APIs, then all UI) don't work in Kiro.

```
❌ WRONG:
- Task 1: Create all schemas
- Task 2: Create all APIs
- Task 3: Create all UI

✅ RIGHT:
- Task 1: Signup (schema + API + UI)
- Task 2: Login (schema + API + UI)
```

### ❌ Don't: Create tasks that aren't demoable

Each task should be independently verifiable.

```
❌ WRONG:
Task: "Create User schema"
(Can't demo anything after this task)

✅ RIGHT:
Task: "Create user signup flow"
(Can demo: sign up a user, see it in database)
```

### ❌ Don't: Ignore dependencies

If Task B depends on Task A, document it clearly.

```
❌ WRONG:
Task 2: Create user login flow
(No mention of dependency on Task 1)

✅ RIGHT:
Task 2: Create user login flow
Blocked by: Task 1 (User schema must exist)
```

### ✅ Do: Break tasks into thin slices

Many thin slices are better than few thick ones.

### ✅ Do: Validate with the user

Before creating the spec, quiz the user on the breakdown.

### ✅ Do: Use domain language

Use the project's domain glossary in task names and descriptions.

## Kiro Commands

### Create a feature spec
```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

### View tasks.md
```
Open: .kiro/specs/user-authentication/tasks.md
```

### Execute a task
```
Click "Run Task" in Kiro UI
Or manually: npm run task:1
```

## See Also

- [To-Issues Skill](../skills/engineering/to-issues/SKILL.md)
- [Kiro Task Execution](https://kiro.dev/docs/spec-workflows/tasks)
- [Kiro Requirements-First Workflow](https://kiro.dev/docs/spec-workflows/requirements-first)
- [Kiro Design-First Workflow](https://kiro.dev/docs/spec-workflows/design-first)
