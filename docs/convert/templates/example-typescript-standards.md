---
inclusion: auto
---

# TypeScript Coding Standards

## Quick Start

Use camelCase for variables/functions, PascalCase for classes/types, UPPER_SNAKE_CASE for constants.

```typescript
// ✅ Good
const userName = "Alice";
class UserService {}
type UserData = { name: string };
const MAX_RETRIES = 3;

// ❌ Bad
const user_name = "Alice";
class userService {}
type userData = { name: string };
const maxRetries = 3;
```

## Common Patterns

### Naming Conventions

#### Variables and Functions
- Use camelCase for variables and functions
- Use descriptive names that indicate purpose
- Avoid single-letter names except in loops

```typescript
// ✅ Good
const userCount = 42;
function calculateTotal(items: Item[]): number {}
for (let i = 0; i < items.length; i++) {}

// ❌ Bad
const uc = 42;
function calc(i: Item[]): number {}
const i = getUserCount();
```

#### Classes and Types
- Use PascalCase for class names
- Use PascalCase for type/interface names
- Use descriptive names indicating what the class/type represents

```typescript
// ✅ Good
class UserService {}
interface UserData {}
type ValidationResult = { isValid: boolean; errors: string[] };

// ❌ Bad
class userService {}
interface userData {}
type validationResult = { isValid: boolean; errors: string[] };
```

#### Constants
- Use UPPER_SNAKE_CASE for constants
- Use descriptive names indicating the constant's purpose

```typescript
// ✅ Good
const MAX_RETRIES = 3;
const DEFAULT_TIMEOUT_MS = 5000;
const API_BASE_URL = "https://api.example.com";

// ❌ Bad
const maxRetries = 3;
const default_timeout_ms = 5000;
const apiBaseUrl = "https://api.example.com";
```

### File Structure

Organize files by feature/module:

```
src/
├── modules/
│   ├── auth/
│   │   ├── auth.service.ts
│   │   ├── auth.controller.ts
│   │   ├── auth.test.ts
│   │   └── types.ts
│   ├── users/
│   │   ├── users.service.ts
│   │   ├── users.controller.ts
│   │   ├── users.test.ts
│   │   └── types.ts
│   └── products/
│       ├── products.service.ts
│       ├── products.controller.ts
│       ├── products.test.ts
│       └── types.ts
├── utils/
│   ├── logger.ts
│   ├── errors.ts
│   └── validation.ts
├── types/
│   └── common.ts
└── index.ts
```

### Error Handling

Create custom error classes for different error types:

```typescript
// ✅ Good
class ValidationError extends Error {
  constructor(message: string, public code: string = "VALIDATION_ERROR") {
    super(message);
    this.name = "ValidationError";
  }
}

class NotFoundError extends Error {
  constructor(message: string, public code: string = "NOT_FOUND") {
    super(message);
    this.name = "NotFoundError";
  }
}

// Usage
try {
  validateUser(user);
} catch (error) {
  if (error instanceof ValidationError) {
    logger.warn(`Validation failed: ${error.message}`, { code: error.code });
    return res.status(400).json({ error: error.message });
  }
}
```

### Async/Await Patterns

Use async/await instead of .then() chains:

```typescript
// ✅ Good
async function fetchUser(id: string): Promise<User> {
  try {
    const response = await fetch(`/api/users/${id}`);
    if (!response.ok) {
      throw new NotFoundError(`User ${id} not found`);
    }
    return await response.json();
  } catch (error) {
    logger.error("Failed to fetch user", { id, error });
    throw error;
  }
}

// ❌ Bad
function fetchUser(id: string): Promise<User> {
  return fetch(`/api/users/${id}`)
    .then(response => response.json())
    .catch(error => {
      logger.error("Failed to fetch user", { id, error });
      throw error;
    });
}
```

## Advanced Features

### Type Definitions

Use strict typing to catch errors at compile time:

```typescript
// ✅ Good
interface User {
  id: string;
  name: string;
  email: string;
  createdAt: Date;
}

function getUser(id: string): Promise<User> {
  // ...
}

// ❌ Bad
function getUser(id: any): Promise<any> {
  // ...
}
```

### Generics

Use generics for reusable, type-safe code:

```typescript
// ✅ Good
interface ApiResponse<T> {
  data: T;
  status: number;
  message: string;
}

async function fetchData<T>(url: string): Promise<ApiResponse<T>> {
  const response = await fetch(url);
  return response.json();
}

// Usage
const users = await fetchData<User[]>("/api/users");
```

### Utility Types

Use TypeScript utility types to reduce boilerplate:

```typescript
// ✅ Good
interface User {
  id: string;
  name: string;
  email: string;
}

type UserPreview = Pick<User, "id" | "name">;
type UserUpdate = Partial<User>;
type ReadonlyUser = Readonly<User>;

// ❌ Bad
interface UserPreview {
  id: string;
  name: string;
}

interface UserUpdate {
  id?: string;
  name?: string;
  email?: string;
}
```

## Reference

### ESLint Configuration

Use ESLint to enforce these standards:

```json
{
  "extends": ["eslint:recommended", "plugin:@typescript-eslint/recommended"],
  "rules": {
    "camelcase": ["error", { "properties": "never" }],
    "@typescript-eslint/naming-convention": [
      "error",
      {
        "selector": "variable",
        "format": ["camelCase"]
      },
      {
        "selector": "typeLike",
        "format": ["PascalCase"]
      }
    ]
  }
}
```

### Prettier Configuration

Use Prettier for consistent formatting:

```json
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 100,
  "tabWidth": 2
}
```

## See Also

- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [ESLint Rules](https://eslint.org/docs/rules/)
- [Prettier Documentation](https://prettier.io/docs/en/index.html)
- [Google TypeScript Style Guide](https://google.github.io/styleguide/tsguide.html)
