# Converting Grill-With-Docs Skill to Kiro

## Overview

The **grill-with-docs** skill is a methodology for stress-testing plans against existing domain models and updating documentation inline. It integrates with Kiro as a **design validation tool** — use it during the design phase to sharpen terminology and document decisions.

## How Grill-With-Docs Fits in Kiro

Grill-with-docs is **not a separate skill in Kiro**. Instead, its methodology is **built into Kiro's design phase**:

1. **Kiro's design phase** already involves questioning and refinement
2. **CONTEXT.md** is the Kiro equivalent of domain glossary
3. **ADRs** capture architectural decisions
4. **Steering files** document project conventions

## Kiro Integration Points

### 1. During Design Phase

When generating `design.md` in Kiro:

```
Step 1: Create spec
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 2: Generate requirements.md
- Document user stories

Step 3: Generate design.md
- Kiro asks clarifying questions
- You answer questions
- Kiro documents decisions

Step 4: Kiro updates CONTEXT.md
- New domain terms added
- Existing terms clarified
- Glossary stays in sync

Step 5: Kiro suggests ADRs
- Hard decisions documented
- Trade-offs recorded
- Future decisions informed
```

### 2. Mapping Grill-With-Docs to Kiro

| Grill-With-Docs Phase | Kiro Equivalent |
|---|---|
| Challenge against glossary | Design phase questions |
| Sharpen fuzzy language | CONTEXT.md updates |
| Discuss concrete scenarios | Design phase scenarios |
| Cross-reference with code | Design phase exploration |
| Update CONTEXT.md inline | Steering file updates |
| Offer ADRs sparingly | ADR suggestions |

### 3. Domain Awareness in Kiro

When creating a Kiro spec, the design phase should:

1. **Read CONTEXT.md** — understand existing domain language
2. **Read docs/adr/** — understand existing decisions
3. **Ask clarifying questions** — sharpen terminology
4. **Update CONTEXT.md** — capture new terms
5. **Suggest ADRs** — document hard decisions

## Workflow Example

### Scenario: Designing a feature with domain awareness

**Step 1: Create spec**

```
/spec feature
Workflow: Requirements-First
Feature name: order-cancellation
```

**Step 2: Generate requirements.md**

```markdown
## User Stories

1. As a customer, I want to cancel my order, so that I don't receive unwanted items
2. As a customer, I want to see cancellation status, so that I know if my order was cancelled
3. As a support agent, I want to cancel customer orders, so that I can help resolve issues
```

**Step 3: Generate design.md**

During design phase, Kiro asks clarifying questions:

```
Question 1: What does "cancel" mean in your domain?
- Can you cancel after payment?
- Can you cancel after shipment?
- Can you cancel after delivery?

Recommendation: Check CONTEXT.md for existing Order definition
```

**Step 4: Explore CONTEXT.md**

```markdown
## Order

An Order represents a customer's purchase.

**States:**
- pending: Order created, awaiting payment
- paid: Payment received
- shipped: Order shipped to customer
- delivered: Order delivered to customer
- cancelled: Order cancelled

**Cancellation rules:**
- Can cancel in pending or paid states
- Cannot cancel after shipped
- Refund issued if paid
```

**Step 5: Refine design based on CONTEXT.md**

```
Question 2: Based on CONTEXT.md, cancellation is only allowed in pending/paid states.
Is this correct?

User: "Yes, but we need to handle partial cancellations for multi-item orders"

Question 3: Should we support partial cancellations?
- Cancel entire order
- Cancel specific items
- Cancel specific quantities

Recommendation: Partial cancellations are more complex. Start with full cancellations.
```

**Step 6: Update CONTEXT.md with new terms**

```markdown
## Order Cancellation

The process of cancelling an Order.

**Allowed states:**
- pending: Can cancel (no payment yet)
- paid: Can cancel (refund issued)
- shipped: Cannot cancel (already in transit)
- delivered: Cannot cancel (already delivered)

**Cancellation flow:**
1. Customer requests cancellation
2. System checks if cancellation is allowed
3. If allowed, mark Order as cancelled
4. If paid, issue refund
5. Notify customer of cancellation

**Future consideration:**
Partial cancellations (cancel specific items) not supported in v1.
```

**Step 7: Suggest ADRs for hard decisions**

```
Question 4: Should we support partial cancellations?

Recommendation: Create ADR-XXXX: Full Cancellations Only (v1)

Reasoning:
- Hard to reverse: Partial cancellations require inventory management
- Surprising without context: Future developers might wonder why
- Result of trade-off: Chose simplicity over flexibility
```

**Step 8: Complete design.md**

```markdown
## Order Cancellation Feature

### Overview
Allow customers to cancel orders in pending or paid states.

### Domain Model
See CONTEXT.md for Order states and cancellation rules.

### API Design
- POST /orders/{id}/cancel
- Returns: Order with cancelled state
- Errors: 400 if cancellation not allowed

### UI Design
- Cancel button on order detail page
- Confirmation dialog
- Success message

### Refund Handling
- If order is paid, issue refund
- Refund processed through payment provider
- Customer notified of refund

### Constraints
- Full cancellations only (no partial cancellations in v1)
- See ADR-XXXX for reasoning
```

**Step 9: Generate tasks.md**

```markdown
## Task 1: Add cancel endpoint to Order API

**What to build:**
Implement POST /orders/{id}/cancel endpoint.

**Acceptance criteria:**
- [ ] Endpoint rejects cancellation if order not in pending/paid state
- [ ] Endpoint marks order as cancelled
- [ ] Endpoint issues refund if order is paid
- [ ] Endpoint returns updated order
- [ ] Integration tests pass

## Task 2: Add cancel button to order detail page

**What to build:**
Add cancel button to order detail UI.

**Acceptance criteria:**
- [ ] Cancel button visible on order detail page
- [ ] Cancel button disabled if order cannot be cancelled
- [ ] Clicking cancel shows confirmation dialog
- [ ] Confirming cancel calls API endpoint
- [ ] Success message shown after cancellation
- [ ] UI tests pass
```

## Best Practices for Kiro

### 1. Read CONTEXT.md Before Designing

Always start by reading the existing domain glossary:

```markdown
❌ WRONG:
Design feature without understanding existing domain terms

✅ RIGHT:
1. Read CONTEXT.md
2. Understand existing Order, Customer, Payment concepts
3. Design feature using existing terminology
4. Update CONTEXT.md with new terms
```

### 2. Challenge Fuzzy Language

When you encounter vague terms, sharpen them:

```markdown
❌ WRONG:
"The order should be cancelled"
(What does cancelled mean? What states allow cancellation?)

✅ RIGHT:
"The order should transition to cancelled state.
Cancellation is allowed in pending and paid states.
If paid, a refund is issued."
```

### 3. Use Concrete Scenarios

When discussing domain relationships, use specific scenarios:

```markdown
❌ WRONG:
"Orders can be cancelled"

✅ RIGHT:
"Scenario 1: Customer cancels pending order (no payment yet)
- Order transitions to cancelled
- No refund needed

Scenario 2: Customer cancels paid order (payment received)
- Order transitions to cancelled
- Refund issued to customer

Scenario 3: Customer tries to cancel shipped order
- System rejects cancellation
- Error message: 'Cannot cancel shipped orders'"
```

### 4. Update CONTEXT.md Inline

When discovering new domain concepts, update CONTEXT.md immediately:

```markdown
## Order Cancellation

The process of cancelling an Order.

**Allowed states:**
- pending: Can cancel (no payment yet)
- paid: Can cancel (refund issued)

**Refund handling:**
- Refunds processed through payment provider
- Customer notified of refund
```

### 5. Create ADRs for Hard Decisions

Only create ADRs when all three conditions are met:

```markdown
1. Hard to reverse: Partial cancellations require inventory management
2. Surprising without context: Future developers might wonder why
3. Result of trade-off: Chose simplicity over flexibility

✅ CREATE ADR:
"ADR-XXXX: Full Cancellations Only (v1)"

❌ DON'T CREATE ADR:
"We decided to use TypeScript" (not surprising, no trade-off)
"We'll add partial cancellations later" (easy to reverse)
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: order-cancellation

Step 2: Generate requirements.md
- Document user stories

Step 3: Generate design.md
- Kiro asks clarifying questions
- You answer based on domain knowledge
- CONTEXT.md is updated
- ADRs are suggested

Step 4: Generate tasks.md
- Ready for implementation
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
/spec feature
Workflow: Design-First
Feature name: order-cancellation

Step 2: Generate design.md
- Kiro asks clarifying questions
- You answer based on domain knowledge
- CONTEXT.md is updated
- ADRs are suggested

Step 3: Generate requirements.md
- Derived from design

Step 4: Generate tasks.md
- Ready for implementation
```

## Common Pitfalls

### ❌ Don't: Skip CONTEXT.md

Always read the existing domain glossary before designing.

```
❌ WRONG:
Design feature without understanding existing terms

✅ RIGHT:
1. Read CONTEXT.md
2. Understand existing concepts
3. Design using existing terminology
```

### ❌ Don't: Use vague language

Sharpen fuzzy terms during design.

```
❌ WRONG:
"The order should be cancelled"

✅ RIGHT:
"The order should transition to cancelled state.
Cancellation is allowed in pending and paid states."
```

### ❌ Don't: Create ADRs for trivial decisions

Only create ADRs for hard decisions with real trade-offs.

```
❌ WRONG:
"ADR-XXXX: We use TypeScript"

✅ RIGHT:
"ADR-XXXX: Full Cancellations Only (v1)"
(Hard to reverse, surprising without context, result of trade-off)
```

### ✅ Do: Use concrete scenarios

When discussing domain relationships, use specific examples.

### ✅ Do: Update CONTEXT.md inline

Capture new domain terms as they emerge.

### ✅ Do: Cross-reference with code

When the user states how something works, check if the code agrees.

## Kiro Commands

### Create a feature spec
```
/spec feature
Workflow: Requirements-First
Feature name: order-cancellation
```

### View CONTEXT.md
```
Open: CONTEXT.md
```

### View ADRs
```
Open: docs/adr/
```

### Update CONTEXT.md
```
Edit: CONTEXT.md
Add new domain terms as they emerge
```

## See Also

- [Grill-With-Docs Skill](../skills/engineering/grill-with-docs/SKILL.md)
- [CONTEXT Format](../skills/engineering/grill-with-docs/CONTEXT-FORMAT.md)
- [ADR Format](../skills/engineering/grill-with-docs/ADR-FORMAT.md)
- [Kiro Design Phase](https://kiro.dev/docs/spec-workflows/design)
- [Kiro Requirements Phase](https://kiro.dev/docs/spec-workflows/requirements)
