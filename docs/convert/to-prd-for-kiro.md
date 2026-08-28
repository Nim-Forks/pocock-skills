# Converting To-PRD Skill to Kiro

## Overview

The **to-prd** skill converts conversation context into a PRD (Product Requirements Document) and publishes it to an issue tracker. In Kiro, this translates to **generating requirements.md** — the same synthesis logic applies, but the output format is a Kiro spec instead of a GitHub issue.

## How To-PRD Fits in Kiro

To-prd is **not a separate skill in Kiro**. Instead, its methodology is **built into Kiro's requirements generation**:

1. **Kiro's requirements phase** already synthesizes context into requirements
2. **requirements.md** is the Kiro equivalent of a PRD
3. **User stories** and **acceptance criteria** replace PRD sections

## Kiro Integration Points

### 1. Requirements Generation in Kiro

When you generate `requirements.md` in Kiro, the subagent already applies to-prd methodology:

```markdown
## User Stories

1. As a customer, I want to sign up with email/password, so that I can create an account
2. As a customer, I want to log in with email/password, so that I can access my account
3. As a customer, I want to reset my forgotten password, so that I can regain access

## Acceptance Criteria

### User Story 1: Sign up
- [ ] User can submit signup form with email/password
- [ ] Form validates email format
- [ ] Form validates password strength
- [ ] User is created in database
- [ ] Session token is returned
```

### 2. When to Use To-PRD Methodology

Use the to-prd skill when:

1. **You have conversation context** (from a meeting, email, or discussion)
2. **You want to convert it to a Kiro spec** (instead of a GitHub issue)
3. **You need to synthesize without interviewing** (just use what you know)

### 3. Workflow: Context → Kiro Spec

```
Step 1: Have conversation context
"We need to add user authentication with password reset"

Step 2: Use to-prd methodology
- Explore codebase to understand current state
- Identify modules to build/modify
- Synthesize into requirements

Step 3: Create Kiro spec
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 4: Generate requirements.md
- Kiro uses to-prd methodology
- Synthesizes context into user stories
- Generates acceptance criteria

Step 5: Generate design.md
- Kiro designs based on requirements

Step 6: Generate tasks.md
- Kiro generates tasks for implementation
```

## Workflow Example

### Scenario: Converting conversation to Kiro spec

**Step 1: You have conversation context**

```
From meeting:
"We need to add user authentication. Users should be able to:
- Sign up with email and password
- Log in with email and password
- Reset forgotten password
- Stay logged in across page reloads
- Log out

We should use JWT tokens for sessions.
Password should be at least 8 characters with uppercase and numbers.
We need to send verification emails for password resets."
```

**Step 2: Explore codebase**

```
Current state:
- No authentication system
- User table doesn't exist
- No email service
- No session management
- No JWT infrastructure

Modules to build:
- AuthService: Main auth entry point
- PasswordValidator: Validate password strength
- SessionManager: Manage JWT sessions
- EmailService: Send verification emails
- User schema: Store user data
```

**Step 3: Create Kiro spec**

```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

**Step 4: Generate requirements.md**

Kiro synthesizes the conversation context:

```markdown
# User Authentication

## Overview

Add user authentication system allowing users to sign up, log in, reset passwords,
and maintain sessions across page reloads.

## User Stories

1. As a new user, I want to sign up with email and password, so that I can create an account
2. As a user, I want to log in with email and password, so that I can access my account
3. As a user, I want to reset my forgotten password, so that I can regain access to my account
4. As a user, I want to stay logged in across page reloads, so that I don't have to log in repeatedly
5. As a user, I want to log out, so that I can end my session

## Acceptance Criteria

### User Story 1: Sign up
- [ ] User can submit signup form with email and password
- [ ] Form validates email format (valid email required)
- [ ] Form validates password strength (8+ chars, uppercase, number)
- [ ] Form rejects duplicate email addresses
- [ ] User is created in database
- [ ] Session token (JWT) is returned
- [ ] User is logged in after signup

### User Story 2: Log in
- [ ] User can submit login form with email and password
- [ ] Form validates email and password match
- [ ] Form rejects invalid credentials
- [ ] Session token (JWT) is returned
- [ ] User is logged in after login

### User Story 3: Password reset
- [ ] User can request password reset with email
- [ ] Verification email is sent to user
- [ ] Email contains reset link with token
- [ ] User can click link and reset password
- [ ] Reset link expires after 24 hours
- [ ] User can log in with new password

### User Story 4: Session persistence
- [ ] Session token is stored in localStorage
- [ ] Session token is sent with each API request
- [ ] User stays logged in across page reloads
- [ ] Session expires after 30 days

### User Story 5: Logout
- [ ] User can click logout button
- [ ] Session token is cleared
- [ ] User is redirected to login page
- [ ] User cannot access protected pages after logout

## Implementation Decisions

### Modules to build/modify:
- User schema: email, password_hash, created_at
- AuthService: signup, login, logout, resetPassword, verifyEmail
- PasswordValidator: validate password strength
- SessionManager: create, verify, refresh JWT tokens
- EmailService: send verification emails
- API endpoints: /auth/signup, /auth/login, /auth/logout, /auth/forgot-password, /auth/reset-password
- UI forms: SignupForm, LoginForm, ForgotPasswordForm, ResetPasswordForm

### Technical decisions:
- JWT tokens for session management
- localStorage for token storage
- bcrypt for password hashing
- 30-day session expiration
- 24-hour password reset token expiration

### Testing decisions:
- Integration tests for auth flows
- Unit tests for password validation
- Unit tests for JWT token generation
- E2E tests for signup/login/logout flows
```

**Step 5: Generate design.md**

```markdown
## Architecture

### Components

**AuthService**
- Handles all authentication operations
- Validates input
- Manages user creation and login
- Coordinates with other services

**PasswordValidator**
- Validates password strength
- Enforces requirements: 8+ chars, uppercase, number
- Returns validation errors

**SessionManager**
- Creates JWT tokens
- Verifies JWT tokens
- Refreshes expired tokens
- Stores session metadata

**EmailService**
- Sends verification emails
- Sends password reset emails
- Uses email templates

**User Schema**
- email: unique, required
- password_hash: bcrypt hash
- email_verified: boolean
- created_at: timestamp

### Data Flow

**Signup:**
1. User submits SignupForm
2. AuthService.signup() validates input
3. PasswordValidator checks password strength
4. AuthService creates User record
5. SessionManager creates JWT token
6. User is logged in

**Login:**
1. User submits LoginForm
2. AuthService.login() validates credentials
3. SessionManager creates JWT token
4. User is logged in

**Password Reset:**
1. User requests password reset
2. AuthService generates reset token
3. EmailService sends reset email
4. User clicks link and submits new password
5. AuthService verifies reset token
6. AuthService updates password
7. User can log in with new password
```

**Step 6: Generate tasks.md**

```markdown
## Task 1: Create User schema and AuthService (HITL)

**What to build:**
Create User table and AuthService module for authentication operations.

**Acceptance criteria:**
- [ ] User table created with email, password_hash, email_verified columns
- [ ] AuthService.signup() creates user and returns JWT token
- [ ] AuthService.login() validates credentials and returns JWT token
- [ ] AuthService.logout() clears session
- [ ] Integration tests pass

## Task 2: Create PasswordValidator module (AFK)

**What to build:**
Create PasswordValidator module to validate password strength.

**Acceptance criteria:**
- [ ] PasswordValidator.validate() checks password length (8+ chars)
- [ ] PasswordValidator.validate() checks for uppercase letter
- [ ] PasswordValidator.validate() checks for number
- [ ] PasswordValidator returns specific error messages
- [ ] Unit tests pass

## Task 3: Create SessionManager module (AFK)

**What to build:**
Create SessionManager module to manage JWT tokens.

**Acceptance criteria:**
- [ ] SessionManager.create() generates JWT token
- [ ] SessionManager.verify() validates JWT token
- [ ] SessionManager.refresh() refreshes expired token
- [ ] Tokens expire after 30 days
- [ ] Unit tests pass

## Task 4: Create signup form and API endpoint (AFK)

**What to build:**
Create signup form UI and API endpoint.

**Acceptance criteria:**
- [ ] SignupForm renders email and password inputs
- [ ] SignupForm validates input before submission
- [ ] SignupForm calls POST /auth/signup
- [ ] API endpoint creates user and returns token
- [ ] User is logged in after signup
- [ ] Integration tests pass

## Task 5: Create login form and API endpoint (AFK)

**What to build:**
Create login form UI and API endpoint.

**Acceptance criteria:**
- [ ] LoginForm renders email and password inputs
- [ ] LoginForm validates input before submission
- [ ] LoginForm calls POST /auth/login
- [ ] API endpoint validates credentials and returns token
- [ ] User is logged in after login
- [ ] Integration tests pass

## Task 6: Implement session persistence (AFK)

**What to build:**
Implement session token storage and persistence.

**Acceptance criteria:**
- [ ] Session token stored in localStorage
- [ ] Session token sent with each API request
- [ ] User stays logged in across page reloads
- [ ] Session expires after 30 days
- [ ] Integration tests pass

## Task 7: Create password reset flow (AFK)

**What to build:**
Create password reset flow with email verification.

**Acceptance criteria:**
- [ ] ForgotPasswordForm renders email input
- [ ] API endpoint generates reset token
- [ ] EmailService sends reset email
- [ ] Reset link contains token
- [ ] ResetPasswordForm validates new password
- [ ] API endpoint verifies token and updates password
- [ ] Reset token expires after 24 hours
- [ ] Integration tests pass

## Task 8: Create logout functionality (AFK)

**What to build:**
Create logout button and API endpoint.

**Acceptance criteria:**
- [ ] Logout button visible in UI
- [ ] Clicking logout calls POST /auth/logout
- [ ] Session token is cleared
- [ ] User is redirected to login page
- [ ] User cannot access protected pages after logout
- [ ] Integration tests pass
```

**Step 7: Execute tasks**

Run each task through Kiro, in dependency order.

## Best Practices for Kiro

### 1. Explore Before Synthesizing

Don't synthesize requirements without exploring the codebase:

```markdown
❌ WRONG:
Create requirements without understanding current state

✅ RIGHT:
1. Explore codebase
2. Understand current architecture
3. Identify modules to build/modify
4. Synthesize requirements
```

### 2. Use Domain Language

When synthesizing requirements, use the project's domain glossary:

```markdown
❌ WRONG:
"Create a FooBarHandler module"

✅ RIGHT:
"Create an AuthService module (using domain term from CONTEXT.md)"
```

### 3. Identify Deep Modules

When exploring, look for opportunities to create deep modules:

```markdown
"Modules to build:
- AuthService: Deep module (simple interface, complex implementation)
- PasswordValidator: Deep module (simple interface, complex validation)
- SessionManager: Deep module (simple interface, complex JWT logic)"
```

### 4. Document Implementation Decisions

When synthesizing, document key decisions:

```markdown
## Implementation Decisions

### Modules to build/modify:
- User schema
- AuthService
- PasswordValidator
- SessionManager
- EmailService

### Technical decisions:
- JWT tokens for sessions
- bcrypt for password hashing
- 30-day session expiration
```

### 5. Identify Test Seams

When synthesizing, identify where tests will live:

```markdown
## Testing Decisions

- Integration tests for auth flows
- Unit tests for password validation
- Unit tests for JWT token generation
- E2E tests for signup/login/logout
```

## Integration with Kiro Workflows

### With Requirements-First Workflow

```
Step 1: Create spec (requirements-first)
/spec feature
Workflow: Requirements-First
Feature name: user-authentication

Step 2: Generate requirements.md
- Kiro uses to-prd methodology
- Synthesizes context into user stories

Step 3: Generate design.md
- Kiro designs based on requirements

Step 4: Generate tasks.md
- Kiro generates tasks for implementation
```

### With Design-First Workflow

```
Step 1: Create spec (design-first)
/spec feature
Workflow: Design-First
Feature name: user-authentication

Step 2: Generate design.md
- Kiro designs based on context

Step 3: Generate requirements.md
- Kiro derives requirements from design

Step 4: Generate tasks.md
- Kiro generates tasks for implementation
```

## Common Pitfalls

### ❌ Don't: Synthesize without exploring

Always explore the codebase before synthesizing requirements.

### ❌ Don't: Skip implementation decisions

Document key technical decisions in requirements.

### ❌ Don't: Ignore test seams

Identify where tests will live when synthesizing.

### ✅ Do: Use domain language

Use the project's domain glossary in requirements.

### ✅ Do: Identify deep modules

Look for opportunities to create deep modules.

### ✅ Do: Document decisions

Capture key technical decisions in requirements.

## Kiro Commands

### Create a feature spec
```
/spec feature
Workflow: Requirements-First
Feature name: user-authentication
```

### View requirements.md
```
Open: .kiro/specs/user-authentication/requirements.md
```

### View CONTEXT.md for domain glossary
```
Open: CONTEXT.md
```

## See Also

- [To-PRD Skill](../skills/engineering/to-prd/SKILL.md)
- [Kiro Requirements Phase](https://kiro.dev/docs/spec-workflows/requirements)
- [Kiro Requirements-First Workflow](https://kiro.dev/docs/spec-workflows/requirements-first)
- [Kiro Design-First Workflow](https://kiro.dev/docs/spec-workflows/design-first)
