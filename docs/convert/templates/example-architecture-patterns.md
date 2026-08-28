---
inclusion: auto
---

# Architecture Patterns

## Quick Start

Organize code into layers: API → Service → Repository → Database.

```
Request
  ↓
API Layer (Controller)
  ↓
Service Layer (Business Logic)
  ↓
Repository Layer (Data Access)
  ↓
Database
```

## Common Patterns

### Layered Architecture

Separate concerns into distinct layers:

```typescript
// API Layer (Controller)
@Controller('/users')
export class UserController {
  constructor(private userService: UserService) {}

  @Get(':id')
  async getUser(@Param('id') id: string): Promise<User> {
    return this.userService.getUser(id);
  }
}

// Service Layer (Business Logic)
@Injectable()
export class UserService {
  constructor(private userRepository: UserRepository) {}

  async getUser(id: string): Promise<User> {
    const user = await this.userRepository.findById(id);
    if (!user) {
      throw new NotFoundError(`User ${id} not found`);
    }
    return user;
  }
}

// Repository Layer (Data Access)
@Injectable()
export class UserRepository {
  constructor(private db: Database) {}

  async findById(id: string): Promise<User | null> {
    return this.db.query('SELECT * FROM users WHERE id = ?', [id]);
  }
}
```

### Dependency Injection

Use dependency injection to decouple components:

```typescript
// ✅ Good (Dependency Injection)
class UserService {
  constructor(private userRepository: UserRepository) {}

  async getUser(id: string): Promise<User> {
    return this.userRepository.findById(id);
  }
}

// ❌ Bad (Tight Coupling)
class UserService {
  private userRepository = new UserRepository();

  async getUser(id: string): Promise<User> {
    return this.userRepository.findById(id);
  }
}
```

### Repository Pattern

Abstract data access behind a repository interface:

```typescript
// Repository Interface
interface IUserRepository {
  findById(id: string): Promise<User | null>;
  findAll(): Promise<User[]>;
  create(user: CreateUserDto): Promise<User>;
  update(id: string, user: UpdateUserDto): Promise<User>;
  delete(id: string): Promise<void>;
}

// Repository Implementation
@Injectable()
export class UserRepository implements IUserRepository {
  constructor(private db: Database) {}

  async findById(id: string): Promise<User | null> {
    return this.db.query('SELECT * FROM users WHERE id = ?', [id]);
  }

  async findAll(): Promise<User[]> {
    return this.db.query('SELECT * FROM users');
  }

  async create(user: CreateUserDto): Promise<User> {
    const result = await this.db.query(
      'INSERT INTO users (name, email) VALUES (?, ?)',
      [user.name, user.email]
    );
    return { id: result.insertId, ...user };
  }

  async update(id: string, user: UpdateUserDto): Promise<User> {
    await this.db.query(
      'UPDATE users SET name = ?, email = ? WHERE id = ?',
      [user.name, user.email, id]
    );
    return this.findById(id);
  }

  async delete(id: string): Promise<void> {
    await this.db.query('DELETE FROM users WHERE id = ?', [id]);
  }
}
```

### Service Layer

Encapsulate business logic in services:

```typescript
@Injectable()
export class UserService {
  constructor(
    private userRepository: UserRepository,
    private emailService: EmailService,
    private logger: Logger
  ) {}

  async createUser(createUserDto: CreateUserDto): Promise<User> {
    // Validate input
    if (!this.isValidEmail(createUserDto.email)) {
      throw new ValidationError('Invalid email address');
    }

    // Check if user already exists
    const existingUser = await this.userRepository.findByEmail(createUserDto.email);
    if (existingUser) {
      throw new ConflictError('User already exists');
    }

    // Create user
    const user = await this.userRepository.create(createUserDto);
    this.logger.info(`User created: ${user.id}`);

    // Send welcome email
    await this.emailService.sendWelcomeEmail(user.email);

    return user;
  }

  private isValidEmail(email: string): boolean {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
  }
}
```

## Advanced Features

### Event-Driven Architecture

Use events to decouple components:

```typescript
// Event Definition
export class UserCreatedEvent {
  constructor(public userId: string, public email: string) {}
}

// Event Publisher
@Injectable()
export class UserService {
  constructor(
    private userRepository: UserRepository,
    private eventBus: EventBus
  ) {}

  async createUser(createUserDto: CreateUserDto): Promise<User> {
    const user = await this.userRepository.create(createUserDto);
    
    // Publish event
    this.eventBus.publish(new UserCreatedEvent(user.id, user.email));
    
    return user;
  }
}

// Event Subscriber
@Injectable()
export class UserCreatedListener {
  constructor(private emailService: EmailService) {}

  @OnEvent(UserCreatedEvent)
  async handleUserCreated(event: UserCreatedEvent) {
    await this.emailService.sendWelcomeEmail(event.email);
  }
}
```

### Middleware Pattern

Use middleware for cross-cutting concerns:

```typescript
// Logging Middleware
@Injectable()
export class LoggingMiddleware implements NestMiddleware {
  constructor(private logger: Logger) {}

  use(req: Request, res: Response, next: NextFunction) {
    const start = Date.now();
    
    res.on('finish', () => {
      const duration = Date.now() - start;
      this.logger.log(
        `${req.method} ${req.path} ${res.statusCode} ${duration}ms`
      );
    });
    
    next();
  }
}

// Error Handling Middleware
@Injectable()
export class ErrorHandlingMiddleware implements NestMiddleware {
  use(req: Request, res: Response, next: NextFunction) {
    try {
      next();
    } catch (error) {
      if (error instanceof ValidationError) {
        res.status(400).json({ error: error.message });
      } else if (error instanceof NotFoundError) {
        res.status(404).json({ error: error.message });
      } else {
        res.status(500).json({ error: 'Internal server error' });
      }
    }
  }
}
```

### Caching Strategy

Use caching to improve performance:

```typescript
@Injectable()
export class UserService {
  private cache = new Map<string, User>();

  async getUser(id: string): Promise<User> {
    // Check cache
    if (this.cache.has(id)) {
      return this.cache.get(id)!;
    }

    // Fetch from repository
    const user = await this.userRepository.findById(id);
    if (!user) {
      throw new NotFoundError(`User ${id} not found`);
    }

    // Store in cache
    this.cache.set(id, user);

    // Invalidate cache after 5 minutes
    setTimeout(() => this.cache.delete(id), 5 * 60 * 1000);

    return user;
  }

  invalidateCache(id: string): void {
    this.cache.delete(id);
  }
}
```

## Reference

### Module Organization

```
src/
├── modules/
│   ├── auth/
│   │   ├── auth.module.ts
│   │   ├── auth.controller.ts
│   │   ├── auth.service.ts
│   │   ├── auth.repository.ts
│   │   └── types.ts
│   ├── users/
│   │   ├── users.module.ts
│   │   ├── users.controller.ts
│   │   ├── users.service.ts
│   │   ├── users.repository.ts
│   │   └── types.ts
│   └── products/
│       ├── products.module.ts
│       ├── products.controller.ts
│       ├── products.service.ts
│       ├── products.repository.ts
│       └── types.ts
├── common/
│   ├── middleware/
│   ├── filters/
│   ├── guards/
│   └── interceptors/
├── config/
│   └── database.config.ts
└── app.module.ts
```

### Design Principles

- **Single Responsibility Principle**: Each class has one reason to change
- **Open/Closed Principle**: Open for extension, closed for modification
- **Liskov Substitution Principle**: Subtypes must be substitutable for base types
- **Interface Segregation Principle**: Clients should not depend on interfaces they don't use
- **Dependency Inversion Principle**: Depend on abstractions, not concretions

## See Also

- [NestJS Documentation](https://docs.nestjs.com/)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)
- [Design Patterns](https://refactoring.guru/design-patterns)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
