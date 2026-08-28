# Converting Improve-Codebase-Architecture Skill to Kiro

## Overview

The **improve-codebase-architecture** skill finds deepening opportunities in a codebase — refactors that turn shallow modules into deep ones. It integrates with Kiro as a **post-implementation skill** — use it after completing features to identify architectural improvements.

## How Improve-Codebase-Architecture Fits in Kiro

Improve-codebase-architecture is **not part of the spec workflow**. Instead, it's a **refinement skill** you invoke:

1. **After completing a feature** — to identify refactoring opportunities
2. **During code review** — to suggest architectural improvements
3. **When code feels hard to test** — to find better seams

## Kiro Integration Points

### 1. Post-Feature Refactoring

After completing a Kiro feature:

```
Step 1: Complete all tasks in tasks.md
- All acceptance criteria pass
- All tests pass
- Feature is ready for merge

Step 2: Use improve-codebase-architecture
- Identify shallow modules
- Find deepening opportunities
- Propose refactors

Step 3: Create new Kiro spec for refactoring
/spec feature
Feature name: refactor-auth-architecture
Workflow: Design-First

Step 4: Execute refactoring tasks
- Implement deepening opportunities
- Maintain test coverage
- Improve code quality
```

### 2. Mapping Skill Phases to Kiro

| Skill Phase | Kiro Equivalent |
|---|---|
| Phase 1: Explore | Pre-spec research |
| Phase 2: Present candidates | Design.md section |
| Phase 3: Grilling loop | Design phase + user feedback |
| Side effects: Update CONTEXT.md | Steering file updates |
| Side effects: Create ADRs | docs/adr/ updates |

### 3. Deepening Opportunities in Kiro

When the skill identifies a deepening opportunity, document it in a new Kiro spec:

```markdown
## Deepening Opportunity: Extract PasswordValidator

**Current state (shallow):**
- PasswordValidator checks length, uppercase, numbers, special chars
- LoginForm duplicates some checks
- PasswordResetForm duplicates some checks
- No clear interface, high coupling

**Proposed state (deep):**
- PasswordRules module defines all rules (deep, simple interface)
- PasswordValidator uses PasswordRules (shallow, delegates)
- LoginForm uses PasswordRules (shallow, delegates)
- PasswordResetForm uses PasswordRules (shallow, delegates)

**Benefits:**
- Locality: All password rules in one place
- Leverage: Reusable across forms
- Testability: Can test PasswordRules in isolation
- Maintainability: Changes to rules only affect one module

**Kiro spec:**
/spec feature
Feature name: refactor-password-validation
Workflow: Design-First
```

## Workflow Example

### Scenario: Post-feature refactoring

**Step 1: Complete user authentication feature**

```
Completed tasks:
- Task 1: Create user signup flow ✓
- Task 2: Create user login flow ✓
- Task 3: Implement session persistence ✓
- Task 4: Create password reset flow ✓
- Task 5: Implement logout ✓

All tests pass, feature is ready for merge.
```

**Step 2: Use improve-codebase-architecture**

```
Exploration findings:

1. PasswordValidator is shallow
   - Interface: validate(password) → boolean
   - Implementation: 4 separate checks
   - Used in: LoginForm, SignupForm, PasswordResetForm
   - Problem: Each form duplicates validation logic

2. SessionManager is shallow
   - Interface: getSession(), setSession(), clearSession()
   - Implementation: localStorage + API calls
   - Used in: App.tsx, ProtectedRoute.tsx, AuthContext.tsx
   - Problem: Session logic scattered across components

3. AuthService is deep (good!)
   - Interface: signup(), login(), logout(), resetPassword()
   - Implementation: Handles all auth flows
   - Used in: Forms, components
   - Benefit: Centralized auth logic, easy to test
```

**Step 3: Present candidates to user**

```markdown
## Deepening Opportunities

### Candidate 1: Extract PasswordRules module
- **Problem:** Password validation logic duplicated across forms
- **Solution:** Create PasswordRules module with all rules
- **Benefits:** 
  - Locality: All rules in one place
  - Leverage: Reusable across forms
  - Testability: Can test rules in isolation

### Candidate 2: Extract SessionManager module
- **Problem:** Session logic scattered across components
- **Solution:** Create SessionManager module with clear interface
- **Benefits:**
  - Locality: All session logic in one place
  - Leverage: Consistent session handling
  - Testability: Can test session logic in isolation

### Candidate 3: Keep AuthService as-is
- **Status:** Already deep, no changes needed
- **Reason:** Good interface, centralized logic, easy to test
```

**Step 4: User selects candidates**

```
User: "Let's do Candidate 1 (PasswordRules) and Candidate 2 (SessionManager)"
```

**Step 5: Grilling loop for PasswordRules**

```
Question 1: What should the PasswordRules interface look like?
Recommendation: 
  interface PasswordRules {
    validate(password: string): ValidationResult
    getRequirements(): Requirement[]
  }

Question 2: Should validation be synchronous or async?
Recommendation: Synchronous (no I/O needed)

Question 3: How should validation errors be reported?
Recommendation: Return ValidationResult with specific error codes

Question 4: Should PasswordRules be a class or functions?
Recommendation: Class with static methods (easier to test, no state)
```

**Step 6: Update CONTEXT.md**

```markdown
## PasswordRules

A module that encapsulates all password validation rules.

**Interface:**
- `validate(password: string): ValidationResult`
- `getRequirements(): Requirement[]`

**Responsibilities:**
- Define password requirements (length, uppercase, numbers, etc.)
- Validate passwords against requirements
- Provide human-readable error messages

**Used by:**
- LoginForm
- SignupForm
- PasswordResetForm
```

**Step 7: Create Kiro spec for refactoring**

```
/spec feature
Workflow: Design-First
Feature name: refactor-password-validation

# In design.md:
## PasswordRules Module

Extract password validation logic into a reusable module.

**Current state:**
- Validation logic duplicated in LoginForm, SignupForm, PasswordResetForm
- No clear interface
- Hard to test

**New state:**
- PasswordRules module with clear interface
- Forms use PasswordRules for validation
- Validation logic tested in isolation

**Interface:**
```typescript
class PasswordRules {
  static validate(password: string): ValidationResult
  static getRequirements(): Requirement[]
}
```

**Benefits:**
- Locality: All password rules in one place
- Leverage: Reusable across forms
- Testability: Can test rules in isolation
```

**Step 8: Generate tasks.md**

```markdown
## Task 1: Create PasswordRules module

**What to build:**
Extract password validation logic into a reusable PasswordRules module.

**Acceptance criteria:**
- [ ] PasswordRules class created with validate() method
- [ ] PasswordRules class created with getRequirements() method
- [ ] Unit tests for PasswordRules pass
- [ ] All password requirements documented

## Task 2: Update LoginForm to use PasswordRules

**What to build:**
Refactor LoginForm to use PasswordRules for validation.

**Acceptance criteria:**
- [ ] LoginForm uses PasswordRules.validate()
- [ ] LoginForm displays requirements from PasswordRules.getRequirements()
- [ ] All LoginForm tests pass
- [ ] No duplicate validation logic

## Task 3: Update SignupForm to use PasswordRules

**What to build:**
Refactor SignupForm to use PasswordRules for validation.

**Acceptance criteria:**
- [ ] SignupForm uses PasswordRules.validate()
- [ ] SignupForm displays requirements from PasswordRules.getRequirements()
- [ ] All SignupForm tests pass
- [ ] No duplicate validation logic

## Task 4: Update PasswordResetForm to use PasswordRules

**What to build:**
Refactor PasswordResetForm to use PasswordRules for validation.

**Acceptance criteria:**
- [ ] PasswordResetForm uses PasswordRules.validate()
- [ ] PasswordResetForm displays requirements from PasswordRules.getRequirements()
- [ ] All PasswordResetForm tests pass
- [ ] No duplicate validation logic
```

**Step 9: Execute refactoring tasks**

Run each task through Kiro, maintaining test coverage throughout.

## Best Practices for Kiro

### 1. Explore Before Proposing

Don't propose refactors without exploring the codebase:

```markdown
❌ WRONG:
"I think you should extract a PasswordValidator module"

✅ RIGHT:
"I explored the codebase and found:
- PasswordValidator logic duplicated in 3 places
- No clear interface
- Hard to test
- Extraction would improve locality and testability"
```

### 2. Use Domain Language

When proposing refactors, use the project's domain glossary:

```markdown
❌ WRONG:
"Extract the FooBarHandler class"

✅ RIGHT:
"Extract the PasswordRules module (using domain term from CONTEXT.md)"
```

### 3. Document Deepening Opportunities

When identifying a deepening opportunity, document:

```markdown
## Deepening Opportunity: Extract PasswordRules

**Current state (shallow):**
- Interface: validate(password) → boolean
- Implementation: 4 separate checks
- Used in: 3 different forms
- Problem: Duplicated logic, hard to test

**Proposed state (deep):**
- Interface: validate(password) → ValidationResult
- Implementation: Centralized rules
- Used in: 3 different forms (via PasswordRules)
- Benefit: Locality, leverage, testability

**Deletion test:**
If we deleted PasswordRules, complexity would reappear in 3 forms.
This means PasswordRules is earning its keep.
```

### 4. Create ADRs for Hard Decisions

If a refactoring involves a hard decision, create an ADR:

```markdown
# ADR-XXXX: Password Validation Architecture

## Context
During refactoring of password validation, we discovered duplicated logic
across LoginForm, SignupForm, and PasswordResetForm.

## Decision
We extracted password validation into a PasswordRules module with a clear interface.

## Consequences
- Positive: Centralized password rules, easier to test, reusable
- Negative: Requires refactoring 3 forms
- Neutral: No performance impact
```

### 5. Update CONTEXT.md Inline

When discovering new domain concepts, update CONTEXT.md:

```markdown
## PasswordRules

A module that encapsulates all password validation rules.

**Responsibilities:**
- Define password requirements
- Validate passwords
- Provide error messages

**Used by:**
- LoginForm
- SignupForm
- PasswordResetForm
```

## Integration with Other Skills

### With TDD

When refactoring with TDD:

```
Step 1: Write test for new PasswordRules module
Step 2: Implement PasswordRules
Step 3: Update LoginForm to use PasswordRules
Step 4: Verify LoginForm tests still pass
Step 5: Repeat for SignupForm and PasswordResetForm
```

### With Diagnose

If a bug is discovered during refactoring:

```
Step 1: Use diagnose skill to debug
Step 2: Fix the bug
Step 3: Resume refactoring
```

### With Prototype

If you're uncertain about the refactoring approach:

```
Step 1: Build prototype to explore options
Step 2: Validate approach with prototype
Step 3: Create Kiro spec for refactoring
Step 4: Execute refactoring tasks
```

## Common Pitfalls

### ❌ Don't: Refactor without exploring

Don't propose refactors based on intuition. Explore the codebase first.

### ❌ Don't: Create ADRs for trivial decisions

Only create ADRs for hard decisions with real trade-offs.

### ❌ Don't: Ignore test coverage

Maintain test coverage during refactoring. Don't break existing tests.

### ✅ Do: Use the deletion test

If deleting a module would concentrate complexity, it's earning its keep.

### ✅ Do: Document findings

After exploring, document what you found and why refactoring would help.

### ✅ Do: Validate with the user

Before creating a spec, quiz the user on the proposed refactoring.

## Kiro Commands

### Create a refactoring spec
```
/spec feature
Workflow: Design-First
Feature name: refactor-password-validation
```

### View CONTEXT.md
```
Open: CONTEXT.md
```

### View ADRs
```
Open: docs/adr/
```

## See Also

- [Improve-Codebase-Architecture Skill](../skills/engineering/improve-codebase-architecture/SKILL.md)
- [Deep Modules](../skills/engineering/tdd/deep-modules.md)
- [Interface Design](../skills/engineering/improve-codebase-architecture/INTERFACE-DESIGN.md)
- [Language](../skills/engineering/improve-codebase-architecture/LANGUAGE.md)
- [Kiro Design-First Workflow](https://kiro.dev/docs/spec-workflows/design-first)
