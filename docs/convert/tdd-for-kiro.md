# Converting TDD Skill to Kiro

## Overview

The **TDD (Test-Driven Development)** skill is a red-green-refactor methodology that aligns naturally with Kiro's task-based execution model. Both emphasize vertical slices, incremental progress, and continuous validation.

## How TDD Fits in Kiro

TDD is the **recommended implementation methodology** for Kiro tasks. When you execute a task from `tasks.md`, you should follow the TDD cycle:

1. **RED** — Write a failing test for the next behavior
2. **GREEN** — Write minimal code to pass the test
3. **REFACTOR** — Clean up without changing behavior

## Kiro Integration Points

### 1. Task Structure

Each Kiro task should be a **vertical slice** that can be completed in one TDD cycle:

```markdown
## Task: Add password validation to login form

**What to build:**
User can submit login form with password, and form rejects invalid passwords.

**Acceptance criteria:**
- [ ] Form has password input field
- [ ] Form validates password is not empty
- [ ] Form shows error message for empty password
- [ ] Form submits successfully with valid password

**Test seam:**
Write integration test: `tests/auth/login-form.test.ts`
```

### 2. Mapping TDD Phases to Kiro Tasks

| TDD Phase | Kiro Task Step |
|---|---|
| Planning | Task description + acceptance criteria |
| Tracer bullet (RED→GREEN) | First acceptance criterion |
| Incremental loop (RED→GREEN) | Remaining acceptance criteria |
| Refactor | Final task step |

### 3. Test Seams in Kiro

When writing a task, identify the **correct seam** for testing:

- **Unit test seam** — Test a single function or class in isolation
- **Integration test seam** — Test through a public API (preferred)
- **E2E test seam** — Test through the UI or full system

Document this in the task:

```markdown
## Task: Implement password hashing

**Test seam:** Integration test in `tests/auth/password-hashing.test.ts`
- Tests the public `hashPassword()` function
- Does NOT test internal bcrypt calls
- Verifies: same input → same hash, different input → different hash
```

### 4. Acceptance Criteria as Test Cases

Each acceptance criterion should map to a test case:

```markdown
**Acceptance criteria:**
- [ ] Form has password input field
  → Test: `test('renders password input field')`
  
- [ ] Form validates password is not empty
  → Test: `test('rejects empty password')`
  
- [ ] Form shows error message for empty password
  → Test: `test('displays error message for empty password')`
  
- [ ] Form submits successfully with valid password
  → Test: `test('submits form with valid password')`
```

### 5. Refactoring in Kiro

After all acceptance criteria pass, add a refactoring step:

```markdown
## Task: Add password validation to login form

[... acceptance criteria ...]

**Refactoring checklist:**
- [ ] Extract password validation logic to separate function
- [ ] Remove duplication with other form validations
- [ ] Ensure all tests still pass
- [ ] Check for opportunities to deepen modules
```

## Workflow Example

### Scenario: Building a feature with Kiro + TDD

**Step 1: Create feature spec**
```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

**Step 2: Generate requirements.md**
- Document user stories
- Define acceptance criteria

**Step 3: Generate design.md**
- Identify modules: `AuthService`, `LoginForm`, `PasswordValidator`
- Define interfaces
- Identify test seams

**Step 4: Generate tasks.md**
- Each task is a vertical slice
- Each task has acceptance criteria
- Each task identifies its test seam

**Step 5: Execute first task with TDD**

```markdown
## Task 1: Create password validator module

**What to build:**
A `PasswordValidator` module that validates password strength.

**Test seam:**
Unit test: `tests/auth/password-validator.test.ts`

**Acceptance criteria:**
- [ ] Validator rejects passwords shorter than 8 characters
- [ ] Validator rejects passwords without uppercase letter
- [ ] Validator rejects passwords without number
- [ ] Validator accepts valid passwords
```

**TDD Cycle:**

```
RED:   Write test for criterion 1 → test fails
GREEN: Implement minimum code → test passes
RED:   Write test for criterion 2 → test fails
GREEN: Implement minimum code → test passes
RED:   Write test for criterion 3 → test fails
GREEN: Implement minimum code → test passes
RED:   Write test for criterion 4 → test fails
GREEN: Implement minimum code → test passes
REFACTOR: Extract duplication, improve code quality
```

**Step 6: Execute remaining tasks**
- Each task follows the same TDD cycle
- Tests accumulate, providing regression coverage
- Refactoring opportunities emerge as you go

**Step 7: Complete feature**
- All tasks complete
- All tests pass
- Codebase is clean and well-tested

## Best Practices for Kiro

### 1. One Test at a Time

In Kiro, each acceptance criterion should be a separate RED→GREEN cycle:

```markdown
**Acceptance criteria:**
- [ ] Validator rejects short passwords (RED→GREEN cycle 1)
- [ ] Validator rejects passwords without uppercase (RED→GREEN cycle 2)
- [ ] Validator rejects passwords without numbers (RED→GREEN cycle 3)
- [ ] Validator accepts valid passwords (RED→GREEN cycle 4)
```

Don't write all tests first, then all code. This is the "horizontal slicing" anti-pattern.

### 2. Identify Test Seams Early

In `design.md`, document where tests will live:

```markdown
## Test Seams

- **PasswordValidator**: Unit tests in `tests/auth/password-validator.test.ts`
  - Tests the public `validate()` function
  - Does NOT mock internal dependencies
  
- **LoginForm**: Integration tests in `tests/auth/login-form.test.ts`
  - Tests through the form's public API
  - Mocks the PasswordValidator (seam boundary)
  
- **AuthService**: Integration tests in `tests/auth/auth-service.test.ts`
  - Tests through the service's public API
  - Uses real database (or test database)
```

### 3. Acceptance Criteria as Specifications

Write acceptance criteria as **behavior specifications**, not implementation steps:

```markdown
❌ WRONG (implementation-focused):
- [ ] Create PasswordValidator class
- [ ] Add validate() method
- [ ] Check password length
- [ ] Check for uppercase letter

✅ RIGHT (behavior-focused):
- [ ] Validator rejects passwords shorter than 8 characters
- [ ] Validator rejects passwords without uppercase letter
- [ ] Validator rejects passwords without number
- [ ] Validator accepts valid passwords
```

### 4. Refactoring as a Task Step

After all acceptance criteria pass, explicitly refactor:

```markdown
**Refactoring:**
- [ ] Extract password rules to constants
- [ ] Consolidate validation logic
- [ ] Improve error messages
- [ ] Run full test suite
```

### 5. Deep Modules Through TDD

As you implement tasks, look for opportunities to create deep modules:

```markdown
## Task: Refactor password validation

**Opportunity:** The password validation logic is currently scattered.
Create a deep `PasswordRules` module that encapsulates all rules.

**Before:**
- PasswordValidator checks length, uppercase, numbers, special chars
- LoginForm duplicates some checks
- PasswordResetForm duplicates some checks

**After:**
- PasswordRules module defines all rules (deep, simple interface)
- PasswordValidator uses PasswordRules (shallow, delegates)
- LoginForm uses PasswordRules (shallow, delegates)
- PasswordResetForm uses PasswordRules (shallow, delegates)

**Test seam:** Unit test PasswordRules in isolation
```

## Kiro Commands

### Create a feature spec
```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

### Run tests for a task
```
npm test -- tests/auth/password-validator.test.ts
```

### Run all tests
```
npm test
```

### Watch mode (for development)
```
npm test -- --watch
```

## Common Pitfalls

### ❌ Don't: Write all tests first
This is the "horizontal slicing" anti-pattern. You'll write tests for imagined behavior, not actual behavior.

### ❌ Don't: Test implementation details
Test through public interfaces. If your test breaks when you refactor, you were testing implementation.

### ❌ Don't: Skip refactoring
After all tests pass, refactor. This is where code quality improves and deep modules emerge.

### ❌ Don't: Ignore test seams
If you can't identify a good test seam, that's a signal the architecture needs improvement. Flag it for the improve-codebase-architecture skill.

### ✅ Do: Write one test at a time
Each test should verify one behavior. Multiple assertions are OK if they're all testing the same behavior.

### ✅ Do: Keep tests focused on behavior
Tests should read like specifications: "validator rejects short passwords" not "validator calls checkLength() and returns false".

### ✅ Do: Refactor after GREEN
Never refactor while RED. Get to GREEN first, then refactor.

## Integration with Other Skills

### With Diagnose
If a test fails unexpectedly during TDD:
1. Use the diagnose skill to debug
2. Fix the bug
3. Resume TDD cycle

### With Improve-Codebase-Architecture
After completing a feature with TDD:
1. Review the code for architectural opportunities
2. Use improve-codebase-architecture to identify deep modules
3. Create new tasks to refactor

### With Prototype
Before starting a complex feature:
1. Use prototype to explore design options
2. Validate the design with throwaway code
3. Then create the Kiro spec and execute with TDD

## See Also

- [TDD Skill](../skills/engineering/tdd/SKILL.md)
- [TDD: Tests](../skills/engineering/tdd/tests.md)
- [TDD: Deep Modules](../skills/engineering/tdd/deep-modules.md)
- [TDD: Mocking](../skills/engineering/tdd/mocking.md)
- [Kiro Task Execution](https://kiro.dev/docs/spec-workflows/tasks)
