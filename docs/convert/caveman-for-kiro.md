# Converting Caveman Skill to Kiro

## Overview

The **caveman** skill is an ultra-compressed communication mode that cuts token usage by ~75% while maintaining technical accuracy. It's a **meta-skill** that works with Kiro — use it to reduce context overhead during long spec sessions or complex implementations.

## How Caveman Fits in Kiro

Caveman is **not part of the spec workflow**. Instead, it's a **communication optimization** you use:

1. **During long spec sessions** — to reduce token usage
2. **During complex implementations** — to keep context focused
3. **When context is tight** — to maximize information density

## Kiro Integration Points

### 1. During Spec Creation

When creating a complex spec, use caveman mode to reduce overhead:

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

# During design phase, activate caveman mode
/caveman

# Responses become terse but technically accurate
# Token usage drops ~75%
# Context stays focused on technical substance
```

### 2. During Task Execution

When executing long task sequences, use caveman mode:

```
Task 1: Create password validator module
# Use caveman mode for implementation

/caveman

# Responses are compressed
# Technical accuracy maintained
# Context preserved for next tasks
```

### 3. When Context is Tight

If you're approaching context limits:

```
# Activate caveman mode
/caveman

# All responses become ultra-compressed
# No filler, articles, pleasantries
# Full technical substance preserved
```

## Workflow Example

### Scenario: Long spec session with caveman mode

**Step 1: Create spec normally**

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

# Generate requirements.md
# Generate design.md
```

**Step 2: Activate caveman mode**

```
/caveman

# All subsequent responses use caveman style
```

**Step 3: Continue with compressed communication**

```
Normal response:
"Sure, I'd be happy to help you with that. The issue you're experiencing 
is likely caused by the authentication middleware not properly validating 
the token expiry. I recommend using a comparison operator that checks if 
the token is less than or equal to the current time."

Caveman response:
"Auth middleware bug. Token expiry check use `<` not `<=`. Fix:"
```

**Step 4: Generate tasks.md**

```
# With caveman mode active, task descriptions are compressed
# But technically complete

Task 1: Create password validator
- Validate length (8+ chars)
- Check uppercase, number, special char
- Return specific error codes
- Unit tests required
```

**Step 5: Execute tasks**

```
# Caveman mode stays active
# Responses remain compressed
# Context preserved for implementation
```

**Step 6: Deactivate caveman mode**

```
/normal mode

# Or: stop caveman

# Responses return to normal verbosity
```

## Best Practices for Kiro

### 1. Activate Caveman for Long Sessions

Use caveman mode when you have many tasks or complex implementations:

```markdown
✅ GOOD:
- Long spec session (10+ tasks)
- Complex feature with many decisions
- Context approaching limits

❌ BAD:
- Short, simple tasks
- First-time explanation needed
- Security-sensitive operations
```

### 2. Understand Caveman Rules

Caveman mode drops:
- Articles (a, an, the)
- Filler (just, really, basically, actually, simply)
- Pleasantries (sure, certainly, of course, happy to)
- Hedging (might, could, probably)

Caveman keeps:
- Technical terms (exact)
- Code blocks (unchanged)
- Error messages (quoted exact)
- Clarity for security/destructive ops

### 3. Use Caveman Patterns

Caveman uses patterns like:

```markdown
[thing] [action] [reason]. [next step].

Examples:
- "Bug in auth middleware. Token expiry check use `<` not `<=`. Fix:"
- "Pool = reuse DB conn. Skip handshake -> fast under load."
- "Inline obj prop -> new ref -> re-render. `useMemo`."
```

### 4. Know When to Exit Caveman

Caveman automatically exits for:
- Security warnings
- Irreversible action confirmations
- Multi-step sequences where clarity is critical
- User asks to clarify or repeats question

Then resumes caveman after clarity is achieved.

### 5. Monitor Context Usage

Use caveman mode to monitor context:

```markdown
Before caveman:
- Context: 150k tokens used
- Remaining: 50k tokens

After caveman activation:
- Context: 120k tokens used (30k saved)
- Remaining: 80k tokens

Result: Can continue longer without context compaction
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 2: Generate requirements.md
# Normal mode

Step 3: Activate caveman mode
/caveman

Step 4: Generate design.md
# Compressed responses

Step 5: Generate tasks.md
# Compressed responses

Step 6: Execute tasks
# Caveman mode stays active
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
/spec feature
Workflow: Design-First
Feature name: user-authentication

Step 2: Activate caveman mode
/caveman

Step 3: Generate design.md
# Compressed responses

Step 4: Generate requirements.md
# Compressed responses

Step 5: Generate tasks.md
# Compressed responses
```

### With Long Task Sequences

```
Step 1: Execute Task 1
# Normal mode

Step 2: Activate caveman mode
/caveman

Step 3: Execute Tasks 2-10
# Compressed responses
# Context preserved

Step 4: Deactivate caveman mode
/normal mode

Step 5: Execute final task
# Normal mode for clarity
```

## Common Pitfalls

### ❌ Don't: Use caveman for first explanations

Caveman mode assumes context. Use normal mode for initial explanations.

```
❌ WRONG:
/caveman
# Then explain complex concept

✅ RIGHT:
# Explain complex concept in normal mode
# Then activate caveman for implementation
/caveman
```

### ❌ Don't: Use caveman for security operations

Always use normal mode for security warnings and destructive operations.

```
❌ WRONG:
/caveman
# Then: "Drop table users. Confirm?"

✅ RIGHT:
# Caveman auto-exits for destructive ops
# Shows full warning in normal mode
# Then resumes caveman after confirmation
```

### ❌ Don't: Forget to deactivate caveman

Caveman stays active until explicitly deactivated.

```
❌ WRONG:
/caveman
# ... many tasks ...
# Forget to deactivate
# Next session inherits caveman mode

✅ RIGHT:
/caveman
# ... many tasks ...
/normal mode
# Or: stop caveman
```

### ✅ Do: Use caveman for long sessions

Caveman mode is designed for long, complex work.

### ✅ Do: Monitor context usage

Use caveman to extend context availability.

### ✅ Do: Exit caveman for clarity

When clarity is needed, caveman auto-exits.

## Kiro Commands

### Activate caveman mode
```
/caveman
```

### Deactivate caveman mode
```
/normal mode
```

Or:
```
stop caveman
```

### Check if caveman is active
```
# Caveman mode is active if responses are terse
# No filler, articles, or pleasantries
```

## Token Usage Comparison

### Normal Mode
```
"Sure, I'd be happy to help you with that. The issue you're experiencing 
is likely caused by the authentication middleware not properly validating 
the token expiry. I recommend using a comparison operator that checks if 
the token is less than or equal to the current time. This is a common 
mistake that can lead to security vulnerabilities."

Tokens: ~80
```

### Caveman Mode
```
"Auth middleware bug. Token expiry check use `<` not `<=`. Fix:"

Tokens: ~20
```

**Savings: ~75% token reduction**

## See Also

- [Caveman Skill](../skills/productivity/caveman/SKILL.md)
- [Kiro Spec Workflows](https://kiro.dev/docs/spec-workflows)
- [Kiro Task Execution](https://kiro.dev/docs/spec-workflows/tasks)
