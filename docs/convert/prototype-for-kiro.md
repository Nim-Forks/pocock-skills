# Converting Prototype Skill to Kiro

## Overview

The **prototype** skill is a methodology for building throwaway code to answer design questions before committing to a spec. It integrates with Kiro as a **pre-spec exploration tool** — use it to validate design decisions, then formalize them in a Kiro spec.

## How Prototype Fits in Kiro

Prototype is **not part of the spec workflow**. Instead, it's a **decision-making tool** you use:

1. **Before creating a spec** — to explore design options
2. **During design phase** — to validate architectural decisions
3. **During task execution** — to spike on uncertain implementation details

## Kiro Integration Points

### 1. Pre-Spec Prototyping

**Scenario:** You have a rough idea but aren't sure about the design.

```
Rough idea: "Add real-time notifications to the dashboard"

Step 1: Use prototype skill
- Build a throwaway prototype exploring WebSocket vs polling
- Test with realistic data volumes
- Measure latency and CPU usage

Step 2: Capture the decision
- Document which approach won (WebSocket)
- Note why (lower latency, better scalability)
- Save this as a decision for the spec

Step 3: Create Kiro spec
- Use the prototype findings to inform design.md
- Reference the prototype decision in design rationale
- Delete the prototype code
```

### 2. Design-First Workflow with Prototype

When using Kiro's design-first workflow:

```
Step 1: Create spec with design-first workflow
/spec feature
Workflow: Design-First
Feature name: real-time-notifications

Step 2: Generate design.md
- Includes architectural decisions
- References prototype findings

Step 3: Generate requirements.md
- Derived from the design

Step 4: Generate tasks.md
- Ready for implementation
```

### 3. Prototype Branches in Kiro

The prototype skill has two branches. Use them based on your question:

#### Branch A: Logic Prototype
**Question:** "Does this state machine / business logic feel right?"

```markdown
## Prototype: Notification state machine

**Question:** Should notifications have states (pending, sent, failed, archived)?

**Prototype location:** `src/notifications/state-machine.prototype.ts`

**How to run:**
```bash
npm run prototype:notifications
```

**What it does:**
- Interactive terminal app
- Push notifications through different state transitions
- Verify edge cases (retry logic, expiration, etc.)

**Decision:** Yes, state machine is correct. Transitions are:
- pending → sent (on success)
- pending → failed (on error)
- sent → archived (after 30 days)
- failed → pending (on retry)
```

#### Branch B: UI Prototype
**Question:** "What should this UI look like?"

```markdown
## Prototype: Notification UI variations

**Question:** How should notifications be displayed? (toast, banner, sidebar, modal?)

**Prototype location:** `src/notifications/ui.prototype.tsx`

**How to run:**
```bash
npm run dev
# Visit http://localhost:3000/prototype/notifications
```

**What it does:**
- Renders 3 different UI variations
- Toggle between them with URL param: `?variant=toast|banner|sidebar`
- Floating bottom bar to switch variants

**Decision:** Toast notifications are best because:
- Non-intrusive (don't block content)
- Stack naturally (multiple notifications)
- Mobile-friendly (fit on small screens)
```

## Workflow Example

### Scenario: Exploring a complex feature

**Step 1: Identify the question**
```
Feature idea: "Add user preferences system"
Uncertain about: "How should preferences be stored and synced?"
```

**Step 2: Build logic prototype**
```
Create: src/preferences/storage.prototype.ts

Questions to answer:
- Should preferences be stored locally, server-side, or both?
- How should conflicts be resolved?
- What's the sync strategy?

Prototype explores:
- Local storage + server sync
- Conflict resolution (server wins, client wins, merge)
- Sync timing (immediate, debounced, on-demand)
```

**Step 3: Run prototype and gather data**
```bash
npm run prototype:preferences

# Test scenarios:
# 1. User changes preference offline, then goes online
# 2. User changes preference on two devices simultaneously
# 3. User changes preference, server rejects it
# 4. Network is slow/unreliable
```

**Step 4: Document findings**
```markdown
## Prototype Findings

**Question:** How should preferences be stored and synced?

**Findings:**
- Local storage + server sync works well
- Conflict resolution: server wins (simpler, more predictable)
- Sync timing: debounced (100ms) to avoid excessive requests

**Decision:** Implement with:
- IndexedDB for local storage (larger capacity than localStorage)
- Debounced sync to server (100ms)
- Server-wins conflict resolution
- Optimistic UI updates (show change immediately, revert if rejected)
```

**Step 5: Create Kiro spec**
```
/spec feature
Workflow: Design-First
Feature name: user-preferences

# In design.md, reference the prototype:
## Storage Strategy

Based on prototype exploration (see src/preferences/storage.prototype.ts),
we decided on:
- IndexedDB for local storage
- Debounced sync to server (100ms)
- Server-wins conflict resolution
```

**Step 6: Delete prototype**
```bash
rm src/preferences/storage.prototype.ts
```

## Best Practices for Kiro

### 1. Prototype Location

Keep prototypes close to where they'll be used:

```
✅ GOOD:
src/
├── notifications/
│   ├── notifications.ts (production)
│   ├── notifications.test.ts
│   └── notifications.prototype.ts (throwaway)

❌ BAD:
prototypes/
└── notifications-prototype.ts (too far from context)
```

### 2. Clear Naming

Make it obvious this is a prototype:

```
✅ GOOD:
- notifications.prototype.ts
- storage.prototype.ts
- ui.prototype.tsx

❌ BAD:
- notifications-v2.ts (looks like a real version)
- storage-experimental.ts (ambiguous)
- ui-new.tsx (could be production)
```

### 3. One Command to Run

Document how to run the prototype:

```markdown
## Prototype: Notification UI

**How to run:**
```bash
npm run prototype:notifications
```

Or manually:
```bash
npm run dev
# Visit http://localhost:3000/prototype/notifications
```
```

### 4. Surface the State

After every action, show what changed:

```typescript
// GOOD: Show full state after each action
console.log('Current notification state:', {
  id: notification.id,
  status: notification.status,
  retries: notification.retries,
  lastAttempt: notification.lastAttempt,
});

// BAD: Just log the action
console.log('Retrying notification');
```

### 5. Capture Decisions

Before deleting the prototype, document the decision:

```markdown
## Prototype: Notification state machine

**Question:** Should notifications have states?

**Answer:** Yes. Transitions:
- pending → sent (on success)
- pending → failed (on error)
- sent → archived (after 30 days)
- failed → pending (on retry)

**Why:** Clearer logic, easier to test, handles edge cases.

**Where this decision appears:**
- design.md: "Notification State Machine" section
- Task: "Implement notification state machine"
```

### 6. Delete or Absorb

After the prototype answers its question:

```
Option A: Delete
- rm src/notifications/notifications.prototype.ts
- Commit with message: "Remove prototype (decision captured in design.md)"

Option B: Absorb
- If the prototype is actually good code, move it to production
- Rename: notifications.prototype.ts → notifications.ts
- Add tests
- Commit with message: "Promote prototype to production"
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: user-preferences

Step 2: Generate requirements.md
- Document user stories

Step 3: Realize you need to validate design
- Pause spec creation
- Build prototype to explore storage strategy

Step 4: Resume spec creation
- Generate design.md (informed by prototype)
- Generate tasks.md

Step 5: Delete prototype
- rm src/preferences/storage.prototype.ts
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
/spec feature
Workflow: Design-First
Feature name: user-preferences

Step 2: Build prototype to validate design
- Explore storage strategy
- Validate conflict resolution

Step 3: Generate design.md
- Reference prototype findings

Step 4: Generate requirements.md
- Derived from design

Step 5: Generate tasks.md
- Ready for implementation

Step 6: Delete prototype
- rm src/preferences/storage.prototype.ts
```

### With Task Execution

```
Step 1: Execute task from tasks.md
Task: "Implement notification retry logic"

Step 2: Realize implementation is uncertain
- Pause task
- Build prototype to explore retry strategies

Step 3: Complete prototype
- Document findings
- Delete prototype

Step 4: Resume task
- Implement based on prototype findings
```

## Common Pitfalls

### ❌ Don't: Keep prototypes in production

Prototypes are throwaway. Delete them when done.

```
❌ WRONG:
- Prototype code left in codebase
- No clear indication it's temporary
- Gets accidentally used in production

✅ RIGHT:
- Prototype deleted after decision is captured
- Decision documented in design.md or ADR
- Production code is clean
```

### ❌ Don't: Spend too much time polishing

Prototypes are for learning, not production quality.

```
❌ WRONG:
- Add error handling
- Write tests
- Optimize performance
- Add abstractions

✅ RIGHT:
- Skip error handling (just crash if something's wrong)
- No tests (prototype is the test)
- Don't optimize (just measure)
- Keep it simple
```

### ❌ Don't: Forget to document the decision

If you don't capture the decision, the prototype was wasted effort.

```
❌ WRONG:
- Delete prototype without documenting why
- Next person re-explores the same question

✅ RIGHT:
- Document decision in design.md
- Reference prototype in the documentation
- Next person understands the reasoning
```

### ✅ Do: Use prototypes to validate assumptions

Before committing to a design, validate it with code.

### ✅ Do: Keep prototypes small and focused

One question per prototype. If you have multiple questions, build multiple prototypes.

### ✅ Do: Share prototype findings

If the prototype revealed something important, share it with the team:
- Document in design.md
- Reference in PR description
- Mention in team meeting

## Kiro Commands

### Create a feature spec (after prototype)
```
/spec feature
Workflow: Design-First
Feature name: user-preferences
```

### Run a prototype
```bash
npm run prototype:notifications
```

### Delete a prototype
```bash
rm src/notifications/notifications.prototype.ts
```

## See Also

- [Prototype Skill](../skills/engineering/prototype/SKILL.md)
- [Prototype: Logic Branch](../skills/engineering/prototype/LOGIC.md)
- [Prototype: UI Branch](../skills/engineering/prototype/UI.md)
- [Kiro Design-First Workflow](https://kiro.dev/docs/spec-workflows/design-first)
- [Kiro Requirements-First Workflow](https://kiro.dev/docs/spec-workflows/requirements-first)
