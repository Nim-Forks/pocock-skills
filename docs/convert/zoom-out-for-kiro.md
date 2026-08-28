# Converting Zoom-Out Skill to Kiro

## Overview

The **zoom-out** skill is a lightweight request to get broader context or a higher-level perspective on an unfamiliar section of code. It's a **meta-skill** that works with Kiro — use it when you need to understand how code fits into the bigger picture.

## How Zoom-Out Fits in Kiro

Zoom-out is **not part of the spec workflow**. Instead, it's a **navigation aid** you use:

1. **During task execution** — when you encounter unfamiliar code
2. **During design phase** — when you need to understand existing architecture
3. **During exploration** — when you need context before making changes

## Kiro Integration Points

### 1. During Task Execution

When executing a Kiro task and you encounter unfamiliar code:

```
Step 1: Execute task
Task: "Add password validation to login form"

Step 2: Encounter unfamiliar code
"I need to understand how the authentication module works"

Step 3: Use zoom-out
"I don't know this area of code well. Go up a layer of abstraction.
Give me a map of all the relevant modules and callers, using the
project's domain glossary vocabulary."

Step 4: Get broader context
"The authentication module has these components:
- AuthService: Main entry point for auth operations
- PasswordValidator: Validates password strength
- SessionManager: Manages user sessions
- TokenProvider: Issues JWT tokens

Callers:
- LoginForm: Uses AuthService.login()
- SignupForm: Uses AuthService.signup()
- ProtectedRoute: Uses SessionManager.getSession()
- App: Uses TokenProvider.refreshToken()"

Step 5: Resume task with better understanding
```

### 2. During Design Phase

When designing a feature and you need to understand existing architecture:

```
Step 1: Generate design.md
Feature: "Add two-factor authentication"

Step 2: Need to understand existing auth architecture
"I don't know this area of code well. Go up a layer of abstraction.
Give me a map of all the relevant modules and callers."

Step 3: Get broader context
"The authentication system has these layers:
- API layer: /auth/login, /auth/signup, /auth/logout
- Service layer: AuthService, SessionManager
- Data layer: User table, Session table
- UI layer: LoginForm, SignupForm, ProtectedRoute

Current flow:
1. User submits LoginForm
2. Form calls AuthService.login()
3. AuthService queries User table
4. AuthService creates Session
5. SessionManager stores session token
6. UI redirects to dashboard"

Step 4: Design two-factor auth integration
"Two-factor auth should integrate at:
- API layer: Add /auth/verify-2fa endpoint
- Service layer: Add TwoFactorService
- Data layer: Add UserTwoFactorSecret table
- UI layer: Add VerifyTwoFactorForm"
```

### 3. During Exploration

When exploring the codebase before creating a spec:

```
Step 1: Understand existing code
"I don't know this area of code well. Go up a layer of abstraction.
Give me a map of all the relevant modules and callers."

Step 2: Get broader context
"The payment system has these components:
- PaymentService: Main entry point
- StripeAdapter: Integrates with Stripe
- PaymentRepository: Stores payment records
- WebhookHandler: Handles Stripe webhooks

Callers:
- CheckoutForm: Calls PaymentService.processPayment()
- OrderService: Calls PaymentService.refund()
- StripeWebhookEndpoint: Calls WebhookHandler.handle()"

Step 3: Understand before making changes
"Now I understand the payment system. I can design the new feature
without breaking existing functionality."
```

## Workflow Example

### Scenario: Task execution with zoom-out

**Step 1: Execute task**

```
Task: "Add email verification to signup flow"

Acceptance criteria:
- [ ] User receives verification email after signup
- [ ] User can verify email by clicking link
- [ ] User cannot log in until email is verified
- [ ] Verification link expires after 24 hours
```

**Step 2: Start implementation**

```
I need to understand:
1. How does the current signup flow work?
2. Where should email verification fit?
3. What existing email infrastructure exists?
```

**Step 3: Use zoom-out**

```
"I don't know this area of code well. Go up a layer of abstraction.
Give me a map of all the relevant modules and callers, using the
project's domain glossary vocabulary."
```

**Step 4: Get broader context**

```
The signup system has these components:

**API Layer:**
- POST /auth/signup: Creates user, returns session token

**Service Layer:**
- AuthService.signup(): Validates input, creates user, creates session
- UserRepository: Stores user records

**Email Layer:**
- EmailService: Sends emails
- EmailTemplates: Email templates

**Current signup flow:**
1. User submits SignupForm
2. Form calls AuthService.signup()
3. AuthService validates input
4. AuthService creates User record
5. AuthService creates Session
6. User is logged in immediately

**Callers:**
- SignupForm: Calls AuthService.signup()
- AuthService: Calls UserRepository.create()
- AuthService: Calls SessionManager.create()
```

**Step 5: Design email verification integration**

```
Email verification should integrate at:

1. API Layer:
   - POST /auth/signup: Create user, send verification email
   - POST /auth/verify-email: Verify email token

2. Service Layer:
   - AuthService.signup(): Create user, send verification email
   - AuthService.verifyEmail(): Mark email as verified
   - EmailService: Send verification email

3. Data Layer:
   - User table: Add email_verified boolean
   - EmailVerification table: Store verification tokens

4. UI Layer:
   - SignupForm: Submit signup
   - VerifyEmailForm: Enter verification code or click link

5. Modified signup flow:
   - User submits SignupForm
   - AuthService.signup() creates user (email_verified = false)
   - AuthService sends verification email
   - User is NOT logged in yet
   - User clicks verification link or enters code
   - AuthService.verifyEmail() marks email as verified
   - User is logged in
```

**Step 6: Resume task with understanding**

Now I can implement the task with full understanding of the existing architecture.

## Best Practices for Kiro

### 1. Use Zoom-Out When Unfamiliar

When you encounter code you don't understand:

```markdown
❌ WRONG:
Guess at how the code works
Make changes without understanding

✅ RIGHT:
Use zoom-out to get broader context
Understand the architecture
Then make informed changes
```

### 2. Ask for Domain Glossary Vocabulary

When using zoom-out, request domain-specific terms:

```markdown
❌ WRONG:
"Give me a map of the modules"

✅ RIGHT:
"Give me a map of all the relevant modules and callers,
using the project's domain glossary vocabulary."
```

### 3. Map Modules and Callers

When you get the broader context, understand:

```markdown
- What modules exist?
- What are their responsibilities?
- Who calls them?
- What's the data flow?
- What's the control flow?
```

### 4. Identify Integration Points

When designing changes, identify where they fit:

```markdown
"Email verification should integrate at:
- API layer: Add /auth/verify-email endpoint
- Service layer: Add email verification logic
- Data layer: Add email_verified column
- UI layer: Add verification form"
```

## Integration with Kiro Workflows

### With Task Execution

```
Step 1: Execute task
Step 2: Encounter unfamiliar code
Step 3: Use zoom-out to get context
Step 4: Resume task with understanding
```

### With Design Phase

```
Step 1: Generate design.md
Step 2: Need to understand existing architecture
Step 3: Use zoom-out to get context
Step 4: Design feature with understanding
```

### With Exploration

```
Step 1: Explore codebase before creating spec
Step 2: Use zoom-out to understand architecture
Step 3: Create spec with full understanding
```

## Common Pitfalls

### ❌ Don't: Make changes without understanding

Always use zoom-out when you encounter unfamiliar code.

```
❌ WRONG:
See unfamiliar code, make changes anyway

✅ RIGHT:
See unfamiliar code, use zoom-out, understand, then change
```

### ❌ Don't: Ignore domain glossary

Always ask for domain-specific terminology.

```
❌ WRONG:
"Give me a map of the modules"

✅ RIGHT:
"Give me a map using the project's domain glossary vocabulary"
```

### ❌ Don't: Make isolated changes

Understand how your changes fit into the broader architecture.

```
❌ WRONG:
Add email verification without understanding signup flow

✅ RIGHT:
Use zoom-out to understand signup flow
Design email verification to integrate cleanly
```

### ✅ Do: Use zoom-out proactively

When you encounter unfamiliar code, use zoom-out immediately.

### ✅ Do: Map the architecture

Understand modules, responsibilities, callers, and data flow.

### ✅ Do: Identify integration points

Know where your changes fit into the existing architecture.

## Kiro Commands

### Use zoom-out during task execution
```
"I don't know this area of code well. Go up a layer of abstraction.
Give me a map of all the relevant modules and callers, using the
project's domain glossary vocabulary."
```

### View CONTEXT.md for domain glossary
```
Open: CONTEXT.md
```

### View architecture documentation
```
Open: docs/adr/
```

## See Also

- [Zoom-Out Skill](../skills/engineering/zoom-out/SKILL.md)
- [CONTEXT Format](../skills/engineering/grill-with-docs/CONTEXT-FORMAT.md)
- [Kiro Task Execution](https://kiro.dev/docs/spec-workflows/tasks)
- [Kiro Design Phase](https://kiro.dev/docs/spec-workflows/design)
