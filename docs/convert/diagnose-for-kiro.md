# Converting Diagnose Skill to Kiro

## Overview

The **diagnose** skill is a disciplined debugging methodology for hard bugs and performance regressions. It translates well to Kiro because both emphasize systematic problem-solving with clear feedback loops.

## How Diagnose Fits in Kiro

Diagnose is **not** part of the spec workflow (requirements → design → tasks). Instead, it's a **standalone skill** you invoke when:

- A bug is discovered during task execution
- A performance regression appears
- Existing functionality breaks unexpectedly

## Kiro Integration Points

### 1. During Task Execution

When running a Kiro task and you encounter a bug:

1. **Pause the task** — don't continue implementing
2. **Create a bugfix spec** using Kiro's bugfix workflow
3. **Use diagnose as the methodology** for the bugfix requirements phase

### 2. Mapping Diagnose Phases to Kiro

| Diagnose Phase | Kiro Equivalent |
|---|---|
| Phase 1: Build feedback loop | Pre-requirements research |
| Phase 2: Reproduce | Bugfix requirements (bug condition) |
| Phase 3: Hypothesise | Design exploration |
| Phase 4: Instrument | Implementation (debugging code) |
| Phase 5: Fix + regression test | Task implementation |
| Phase 6: Cleanup + post-mortem | Task completion + ADR |

### 3. Feedback Loop Construction

When building your Phase 1 feedback loop, use Kiro's task execution environment:

- **Failing test** — write a test in your test suite (best option)
- **CLI invocation** — use your project's build/run commands
- **Headless browser script** — use Playwright/Puppeteer in your test environment
- **Throwaway harness** — create a temporary script in your project

All of these should be **runnable from Kiro's task execution context**.

### 4. Hypothesis Generation

In the diagnose workflow, you generate 3-5 ranked hypotheses. In Kiro:

- Document these in the **design.md** file under a "Debugging Hypotheses" section
- Include the prediction each hypothesis makes
- Reference the feedback loop that will test each one

### 5. Instrumentation

When adding debug logging or instrumentation:

- Use the `[DEBUG-xxx]` tagging convention from diagnose
- Add these to your implementation code
- Document in the task that cleanup is required before merge
- Use a pre-commit hook or task checklist to ensure removal

### 6. Regression Testing

After fixing the bug:

- Add a regression test to your test suite
- Reference it in the task's acceptance criteria
- Document why the test is at this particular seam (why this location catches the bug)

## Workflow Example

### Scenario: Task execution reveals a bug

**Step 1: Recognize the bug**
```
Running task: "Add user authentication"
Test fails: "Login with invalid password should reject"
Actual: Login succeeds with any password
```

**Step 2: Create a bugfix spec**
- Use Kiro's bugfix workflow
- Feature name: `auth-password-validation-bug`
- This creates `bugfix.md` with bug condition

**Step 3: Apply diagnose methodology**

In `bugfix.md`, document:
- **Bug condition C(X)**: "When user submits login with any password, authentication succeeds"
- **Expected behavior**: "Authentication should only succeed with correct password"

In `design.md`, document:
- **Feedback loop**: "Run test: `npm test -- auth.test.js`"
- **Hypotheses**:
  1. Password validation is skipped entirely
  2. Password comparison uses wrong algorithm
  3. Authentication middleware is bypassed
  4. Test fixture has wrong expected password

In `tasks.md`, create implementation tasks:
1. Build feedback loop (run test, confirm failure)
2. Instrument code with `[DEBUG-auth-001]` logs
3. Test each hypothesis
4. Apply fix
5. Verify regression test passes
6. Remove debug logs

**Step 4: Execute tasks**
- Run each task through Kiro
- Use the feedback loop to validate progress
- Document findings in task comments

**Step 5: Complete and document**
- Ensure regression test is in place
- Remove all `[DEBUG-xxx]` instrumentation
- Update the original task to reference the bugfix
- Consider: should this become an ADR about password validation?

## Best Practices for Kiro

### 1. Feedback Loop as a Task

Make "Build feedback loop" your first task in the bugfix spec. This ensures:
- The loop is documented and reproducible
- Other tasks can reference it
- The loop is validated before hypothesis testing

### 2. Hypothesis Documentation

In `design.md`, create a section:

```markdown
## Debugging Hypotheses

### Hypothesis 1: [Title]
- **Prediction**: If X is true, then Y will happen
- **Test**: Run [feedback loop], observe [specific output]
- **Status**: [Untested / Confirmed / Rejected]

### Hypothesis 2: [Title]
...
```

### 3. Instrumentation Cleanup

Add a task at the end:

```markdown
## Task: Remove debug instrumentation

- [ ] Search codebase for `[DEBUG-` prefix
- [ ] Remove all debug logs
- [ ] Verify tests still pass
- [ ] Commit with message: "Remove debug instrumentation from auth fix"
```

### 4. Post-Mortem as ADR

After the bugfix is complete, consider creating an ADR:

```markdown
# ADR-XXXX: Password Validation Architecture

## Context
During bugfix of auth-password-validation-bug, we discovered...

## Decision
We decided to...

## Consequences
- Positive: Better testability of password validation
- Negative: Requires refactoring of authentication middleware
```

## Kiro Commands

### Create a bugfix spec
```
/spec bugfix
Feature name: auth-password-validation-bug
```

### Run the feedback loop
```
npm test -- auth.test.js
```

### Search for debug logs
```
grep -r "\[DEBUG-" src/
```

## Common Pitfalls

### ❌ Don't: Skip the feedback loop
Creating a bugfix spec without a reproducible feedback loop means you're guessing. Invest time in Phase 1.

### ❌ Don't: Leave debug logs in production code
Use the cleanup task to ensure all `[DEBUG-xxx]` tags are removed before merging.

### ❌ Don't: Forget the regression test
The regression test is what prevents this bug from reappearing. It's not optional.

### ✅ Do: Document the hypothesis that was correct
In your commit message or PR description, state which hypothesis turned out to be correct. This helps future debuggers.

### ✅ Do: Consider architectural implications
After fixing the bug, ask: "What would have prevented this?" If the answer is architectural, create an ADR and hand off to the improve-codebase-architecture skill.

## See Also

- [Diagnose Skill](../skills/engineering/diagnose/SKILL.md)
- [Kiro Bugfix Workflow](https://kiro.dev/docs/spec-workflows/bugfix)
- [ADR Format](../adr/ADR-FORMAT.md)
