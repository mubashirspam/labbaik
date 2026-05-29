# AI Agent Enforcement System for Labbaik

This repository uses a multi-layered approach to keep AI agents aligned with our clean architecture principles.

---

## 📁 System Components

### 1. **AGENTS.md** (Primary Contract)
**Location**: `/AGENTS.md`

**Purpose**: The definitive rulebook for AI agents. This is not documentation for humans—it's a contract that every AI agent must follow.

**Contains**:
- Layer import boundaries (CRITICAL)
- Folder structure template
- Naming conventions
- State management patterns
- API & error handling patterns
- Entity/Model conversion rules
- UI/Theming guidelines
- Navigation patterns
- Anti-patterns to avoid

**When to reference**: Every time an AI agent generates or modifies code.

---

### 2. **.windsurfrules** (Automated Enforcement)
**Location**: `/.windsurfrules`

**Purpose**: Windsurf-specific rules that fire automatically during code generation without needing to repeat yourself.

**Contains**:
- Concise architecture constraints
- Import restrictions
- Naming patterns
- Error handling requirements
- Theme usage rules
- Navigation rules
- Anti-patterns

**When it fires**: Automatically during every Windsurf AI code generation session.

---

### 3. **MODULE_CONTEXT.md** (Feature-Specific Patterns)
**Location**: `/lib/features/{feature_name}/MODULE_CONTEXT.md`

**Purpose**: Provides module-specific context, patterns, and constraints for individual features.

**Example**: `/lib/features/auth/MODULE_CONTEXT.md`

**Contains**:
- Module overview and purpose
- State management approach
- Entities and models
- API endpoints
- Navigation flow
- Error handling strategy
- Validation rules
- Testing checklist

**When to create**: For each major feature module (auth, orders, payments, etc.)

**When to reference**: When working on a specific feature.

---

### 4. **Workflow: new-feature.md** (Scaffolding Template)
**Location**: `/.windsurf/workflows/new-feature.md`

**Purpose**: Step-by-step guide to scaffold a new feature following clean architecture.

**Usage**:
```
Use workflow: /new-feature
```

**Contains**:
- Folder structure creation
- Entity template
- Repository interface template
- Model template
- Data source template
- Repository implementation template
- State class template
- Provider template
- Screen template
- Route setup
- Verification checklist

**When to use**: Starting a new feature from scratch.

---

### 5. **Workflow: review-architecture.md** (Violation Detection)
**Location**: `/.windsurf/workflows/review-architecture.md`

**Purpose**: Automated and manual checks to catch architecture violations.

**Usage**:
```
Use workflow: /review-architecture
```

**Contains**:
- Automated shell scripts for violation detection
- Manual review checklist
- Quick fix guide
- Git hook integration

**When to use**: After every AI code generation session, before committing.

---

## 🚀 Quick Start Guide

### For AI Agents

1. **Read AGENTS.md first** - This is your contract
2. **Check .windsurfrules** - These rules auto-apply
3. **Reference MODULE_CONTEXT.md** - For feature-specific patterns
4. **Use /new-feature workflow** - When scaffolding new features
5. **Run /review-architecture** - After code generation

### For Developers

1. **Read ARCHITECTURE.md** - Understand the "why"
2. **Read AGENTS.md** - Understand the "how"
3. **Use workflows** - Scaffold features consistently
4. **Run review script** - Before committing

---

## 🎯 The Enforcement Stack

```
┌─────────────────────────────────────────┐
│         AI Code Generation              │
│                                         │
│  ┌───────────────────────────────┐     │
│  │   .windsurfrules              │     │ ← Auto-fires during generation
│  │   (Automatic enforcement)     │     │
│  └───────────────────────────────┘     │
│                                         │
│  ┌───────────────────────────────┐     │
│  │   AGENTS.md                   │     │ ← Referenced by AI
│  │   (Primary contract)          │     │
│  └───────────────────────────────┘     │
│                                         │
│  ┌───────────────────────────────┐     │
│  │   MODULE_CONTEXT.md           │     │ ← Feature-specific context
│  │   (Feature patterns)          │     │
│  └───────────────────────────────┘     │
└─────────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────┐
│         Code Review                     │
│                                         │
│  ┌───────────────────────────────┐     │
│  │   /review-architecture        │     │ ← Run after generation
│  │   (Violation detection)       │     │
│  └───────────────────────────────┘     │
│                                         │
│  ┌───────────────────────────────┐     │
│  │   Git pre-commit hook         │     │ ← Prevent bad commits
│  │   (Automated checks)          │     │
│  └───────────────────────────────┘     │
└─────────────────────────────────────────┘
```

---

## 🔒 Critical Architecture Rules

### Layer Boundaries (NEVER VIOLATE)

```dart
// ✅ ALLOWED
presentation/ → domain/
data/ → domain/
presentation/ → core/
data/ → core/

// ❌ FORBIDDEN
domain/ → data/
domain/ → presentation/
presentation/ → data/  // Use repository interface from domain instead
```

### Entity vs Model

```dart
// ✅ Entity (domain/entities/) - Pure Dart
class User {
  final String id;
  final String email;
  
  const User({required this.id, required this.email});
  
  User copyWith({String? id, String? email}) { }
}

// ✅ Model (data/models/) - Extends entity, adds JSON
class UserModel extends User {
  const UserModel({required super.id, required super.email});
  
  factory UserModel.fromJson(Map<String, dynamic> json) { }
  Map<String, dynamic> toJson() { }
  User toEntity() => this;
}
```

### Error Handling

```dart
// ✅ Data layer - Throw exceptions
throw ServerException(message: 'Login failed');
throw ApiErrorHandler.handleDioException(e);

// ✅ Presentation layer - Catch exceptions
try {
  await repository.login(email, password);
} on ServerException catch (e) {
  state = AuthState.error(e.message);
}

// ❌ NEVER use Failure classes or Either<L, R>
```

### State Management

```dart
// ✅ Use sealed classes
sealed class AuthState { }
class AuthInitial extends AuthState { }
class AuthAuthenticated extends AuthState {
  final User user;
  const AuthAuthenticated(this.user);
}

// ✅ Use NotifierProvider
final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
```

### Theme Usage

```dart
// ✅ Use theme constants
Text('Hello', style: AppTextStyles.titleLarge)
Container(color: AppColors.primary)
SizedBox(height: AppSpacing.md)
Container(width: 200.w, height: 100.h)

// ❌ NEVER hardcode
Container(color: Color(0xFF6C63FF))
Text('Hello', style: TextStyle(fontSize: 24))
Container(width: 200, height: 100)
```

---

## 📋 Workflows

### Creating a New Feature

```bash
# Use the workflow
/new-feature

# Or manually follow the steps in:
.windsurf/workflows/new-feature.md
```

### Reviewing Code

```bash
# Use the workflow
/review-architecture

# Or run the script
./scripts/review_architecture.sh

# Or manually follow checklist in:
.windsurf/workflows/review-architecture.md
```

---

## 🧪 Testing the System

### Test Layer Boundaries

```bash
# Should find NO results
grep -r "import.*features/.*/data/" lib/features/*/presentation/
grep -r "import.*features/.*/data/" lib/features/*/domain/
grep -r "import.*features/.*/presentation/" lib/features/*/domain/
```

### Test Entity Purity

```bash
# Should find NO results
grep -r "fromJson\|toJson" lib/features/*/domain/entities/
grep -r "import 'dart:convert'" lib/features/*/domain/entities/
```

### Test Error Handling

```bash
# Should find NO results
grep -r "class.*Failure" lib/
grep -r "Either<" lib/
```

---

## 🎓 Learning Resources

### For Understanding "Why"
- **ARCHITECTURE.md** - Explains the reasoning behind each pattern
- **features/auth/** - Reference implementation

### For Understanding "How"
- **AGENTS.md** - Complete rulebook with examples
- **.windsurfrules** - Concise rules
- **MODULE_CONTEXT.md** - Feature-specific patterns

### For Doing
- **.windsurf/workflows/new-feature.md** - Scaffolding guide
- **.windsurf/workflows/review-architecture.md** - Review checklist

---

## 🔧 Maintenance

### Adding a New Rule

1. **Update AGENTS.md** - Add detailed explanation with examples
2. **Update .windsurfrules** - Add concise rule
3. **Update review workflow** - Add automated check if possible
4. **Update new-feature workflow** - Add to verification checklist

### Updating Existing Patterns

1. **Update reference implementation** (features/auth/)
2. **Update AGENTS.md** - Reflect new pattern
3. **Update MODULE_CONTEXT.md** - Update examples
4. **Update workflows** - Update templates

---

## 📊 Metrics

Track these to measure enforcement effectiveness:

- **Layer boundary violations**: Should be 0
- **Entity purity violations**: Should be 0
- **Failure class usage**: Should be 0
- **Hardcoded values**: Minimize
- **Architecture review pass rate**: Target 100%

---

## 🤝 Contributing

When adding new features:

1. Follow `/new-feature` workflow
2. Create MODULE_CONTEXT.md for the feature
3. Use features/auth/ as reference
4. Run `/review-architecture` before committing
5. Update this README if adding new patterns

---

## 🐛 Troubleshooting

### "AI keeps violating layer boundaries"
- Ensure AGENTS.md is at repository root
- Check .windsurfrules is present
- Reference AGENTS.md explicitly in prompts

### "AI creates Failure classes"
- Point AI to error handling section in AGENTS.md
- Show examples from features/auth/
- Run review workflow to catch violations

### "Inconsistent naming"
- Reference naming conventions table in AGENTS.md
- Use /new-feature workflow for consistency
- Add automated checks to review workflow

### "Hardcoded values everywhere"
- Point AI to UI/Theming section
- Show AppColors, AppTextStyles, AppSpacing usage
- Add stricter checks in review workflow

---

## 📞 Support

- **Architecture questions**: See ARCHITECTURE.md
- **Pattern questions**: See AGENTS.md
- **Feature-specific questions**: See MODULE_CONTEXT.md
- **Scaffolding help**: Use /new-feature workflow
- **Review help**: Use /review-architecture workflow

---

## 🎯 Success Criteria

Your enforcement system is working if:

- ✅ AI agents consistently follow architecture rules
- ✅ No layer boundary violations in new code
- ✅ Entities remain pure (no JSON)
- ✅ Models always extend entities
- ✅ Exceptions used instead of Failures
- ✅ Theme constants used everywhere
- ✅ Responsive sizing (.w/.h/.r/.sp) used
- ✅ RoutePath constants used for navigation
- ✅ Review workflow passes on first run

---

**This system prevents architecture drift by making rules explicit, automated, and enforceable.**

**For AI Agents**: Follow AGENTS.md religiously. It's your contract.

**For Developers**: Trust the system. It keeps your codebase clean and maintainable.
