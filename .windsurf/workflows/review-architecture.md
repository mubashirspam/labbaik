---
description: Review code changes against Labbaik architecture rules
---

# Architecture Review Workflow

Run this after any code generation or modification to catch architecture violations before they accumulate.

## Review Checklist

### 1. Layer Boundary Violations

Check for forbidden imports:

```bash
# Check presentation importing data
grep -r "import.*features/.*/data/" lib/features/*/presentation/ && echo "❌ VIOLATION: Presentation importing data layer" || echo "✅ No presentation→data imports"

# Check domain importing data
grep -r "import.*features/.*/data/" lib/features/*/domain/ && echo "❌ VIOLATION: Domain importing data layer" || echo "✅ No domain→data imports"

# Check domain importing presentation
grep -r "import.*features/.*/presentation/" lib/features/*/domain/ && echo "❌ VIOLATION: Domain importing presentation layer" || echo "✅ No domain→presentation imports"
```

**Expected**: All checks should pass (✅)

### 2. Entity Purity Check

Entities should have NO JSON logic:

```bash
# Check for fromJson in entities
grep -r "fromJson" lib/features/*/domain/entities/ && echo "❌ VIOLATION: Entity has JSON logic" || echo "✅ Entities are pure"

# Check for toJson in entities
grep -r "toJson" lib/features/*/domain/entities/ && echo "❌ VIOLATION: Entity has JSON logic" || echo "✅ Entities are pure"

# Check for dart:convert in entities
grep -r "import 'dart:convert'" lib/features/*/domain/entities/ && echo "❌ VIOLATION: Entity imports dart:convert" || echo "✅ No JSON imports in entities"
```

**Expected**: All checks should pass (✅)

### 3. Model Structure Check

Models must extend entities:

```bash
# Check models extend entities
grep -r "class.*Model" lib/features/*/data/models/ | grep -v "extends" && echo "❌ VIOLATION: Model doesn't extend entity" || echo "✅ Models extend entities"
```

**Expected**: Should pass (✅)

### 4. Exception Handling Check

No Failure classes should exist:

```bash
# Check for Failure classes
grep -r "class.*Failure" lib/ && echo "❌ VIOLATION: Failure class found (use exceptions)" || echo "✅ No Failure classes"

# Check for Either usage
grep -r "Either<" lib/ && echo "❌ VIOLATION: Either<L,R> found (use exceptions)" || echo "✅ No Either usage"
```

**Expected**: All checks should pass (✅)

### 5. Error Handler Usage

Data sources must use ApiErrorHandler:

```bash
# Check data sources use ApiErrorHandler
for file in lib/features/*/data/datasources/*.dart; do
  if grep -q "on DioException" "$file"; then
    if ! grep -q "ApiErrorHandler.handleDioException" "$file"; then
      echo "❌ VIOLATION: $file doesn't use ApiErrorHandler"
    fi
  fi
done
echo "✅ Data sources use ApiErrorHandler"
```

**Expected**: Should pass (✅)

### 6. Theme Constants Check

No hardcoded colors or styles:

```bash
# Check for hardcoded colors
grep -r "Color(0x" lib/features/ && echo "❌ VIOLATION: Hardcoded colors found" || echo "✅ No hardcoded colors"

# Check for hardcoded TextStyle
grep -r "TextStyle(" lib/features/ | grep -v "copyWith" && echo "⚠️  WARNING: Possible hardcoded TextStyle" || echo "✅ No hardcoded TextStyles"
```

**Expected**: Should pass (✅) or show only acceptable warnings

### 7. Responsive Sizing Check

Fixed pixel values should use .w/.h/.r/.sp:

```bash
# Check for potential fixed values (this is a heuristic)
grep -r "width: [0-9]" lib/features/ | grep -v ".w" && echo "⚠️  WARNING: Possible fixed width values" || echo "✅ Using responsive sizing"
grep -r "height: [0-9]" lib/features/ | grep -v ".h" && echo "⚠️  WARNING: Possible fixed height values" || echo "✅ Using responsive sizing"
```

**Expected**: Should pass (✅) or show minimal warnings

### 8. Navigation Check

No hardcoded route strings:

```bash
# Check for hardcoded routes
grep -r "context.go('/" lib/features/ && echo "❌ VIOLATION: Hardcoded route strings" || echo "✅ Using RoutePath constants"
grep -r "context.push('/" lib/features/ && echo "❌ VIOLATION: Hardcoded route strings" || echo "✅ Using RoutePath constants"
```

**Expected**: All checks should pass (✅)

### 9. State Management Check

No StateProvider for complex state:

```bash
# Check for StateProvider usage
grep -r "StateProvider<" lib/features/ && echo "⚠️  WARNING: StateProvider found (use NotifierProvider)" || echo "✅ Using NotifierProvider"

# Check state classes are sealed
grep -r "class.*State extends" lib/features/ | grep -v "sealed" && echo "⚠️  WARNING: State class not sealed" || echo "✅ State classes are sealed"
```

**Expected**: Should pass (✅)

### 10. Dependency Injection Check

No direct instantiation:

```bash
# Check for 'new' keyword (Dart 2+)
grep -r " new " lib/features/ && echo "⚠️  WARNING: Using 'new' keyword" || echo "✅ No 'new' keyword"

# Check for get_it usage (we use Riverpod)
grep -r "get_it" lib/ && echo "❌ VIOLATION: Using get_it (use Riverpod)" || echo "✅ No get_it usage"
```

**Expected**: Should pass (✅)

---

## Manual Review Points

After automated checks, manually verify:

### Code Structure
- [ ] Feature follows folder structure template
- [ ] Files are in correct layer (data/domain/presentation)
- [ ] Naming conventions followed exactly

### Entity/Model Pattern
- [ ] Entity is pure Dart (no JSON, no packages)
- [ ] Entity has copyWith method
- [ ] Model extends entity
- [ ] Model has fromJson/toJson
- [ ] Model has toEntity method
- [ ] API field mapping is correct

### Repository Pattern
- [ ] Interface in domain/repositories/
- [ ] Implementation in data/repositories/
- [ ] Interface methods return entities
- [ ] Implementation converts models to entities
- [ ] No try-catch in repository (let exceptions propagate)

### Data Source Pattern
- [ ] Accepts DioClient in constructor
- [ ] Uses ApiResponse wrapper
- [ ] Checks isSuccess before returning
- [ ] Throws ServerException on failure
- [ ] Uses ApiErrorHandler.handleDioException()

### State Management
- [ ] State class is sealed
- [ ] State variants are separate classes
- [ ] Provider uses NotifierProvider or AsyncNotifierProvider
- [ ] Presentation catches specific exceptions
- [ ] State updates based on exception type

### UI/Theming
- [ ] Uses AppColors.* for colors
- [ ] Uses AppTextStyles.* for text styles
- [ ] Uses AppSpacing.* for spacing
- [ ] Uses .w/.h/.r/.sp for sizing
- [ ] No hardcoded values

### Navigation
- [ ] Routes defined in RoutePath
- [ ] Uses RoutePath constants in navigation
- [ ] Parent routes use pageBuilder if they have children
- [ ] Leaf routes can use builder or pageBuilder

### Testing
- [ ] Entity tests don't require mocking
- [ ] Model tests verify JSON parsing
- [ ] Repository mocked in presentation tests
- [ ] Error scenarios tested

---

## Quick Fix Guide

### If you find violations:

**Presentation importing data**
```dart
// ❌ WRONG
import 'package:labbaik/features/auth/data/models/user_model.dart';

// ✅ CORRECT
import 'package:labbaik/features/auth/domain/entities/user.dart';
import 'package:labbaik/features/auth/domain/repositories/auth_repository.dart';
```

**Entity with JSON**
```dart
// ❌ WRONG - in entity
factory User.fromJson(Map<String, dynamic> json) { }

// ✅ CORRECT - move to model
class UserModel extends User {
  factory UserModel.fromJson(Map<String, dynamic> json) { }
}
```

**Hardcoded colors**
```dart
// ❌ WRONG
Container(color: Color(0xFF6C63FF))

// ✅ CORRECT
Container(color: AppColors.primary)
```

**Hardcoded routes**
```dart
// ❌ WRONG
context.go('/dashboard/foodandgrocery?t=1')

// ✅ CORRECT
context.go(RoutePath.foodAndGrocery(1))
```

**Using Failure classes**
```dart
// ❌ WRONG
return Left(ServerFailure('Error'));

// ✅ CORRECT
throw ServerException(message: 'Error');
```

**Not using ApiErrorHandler**
```dart
// ❌ WRONG
on DioException catch (e) {
  throw ServerException(message: e.message);
}

// ✅ CORRECT
on DioException catch (e) {
  throw ApiErrorHandler.handleDioException(e);
}
```

---

## Automated Review Script

Save this as `scripts/review_architecture.sh`:

```bash
#!/bin/bash

echo "🔍 Running Labbaik Architecture Review..."
echo ""

VIOLATIONS=0

# Layer boundaries
echo "📦 Checking layer boundaries..."
if grep -r "import.*features/.*/data/" lib/features/*/presentation/ 2>/dev/null; then
  echo "❌ Presentation importing data layer"
  ((VIOLATIONS++))
fi

if grep -r "import.*features/.*/data/" lib/features/*/domain/ 2>/dev/null; then
  echo "❌ Domain importing data layer"
  ((VIOLATIONS++))
fi

if grep -r "import.*features/.*/presentation/" lib/features/*/domain/ 2>/dev/null; then
  echo "❌ Domain importing presentation layer"
  ((VIOLATIONS++))
fi

# Entity purity
echo ""
echo "🎯 Checking entity purity..."
if grep -r "fromJson\|toJson" lib/features/*/domain/entities/ 2>/dev/null; then
  echo "❌ Entities have JSON logic"
  ((VIOLATIONS++))
fi

# Failure classes
echo ""
echo "⚠️  Checking for Failure classes..."
if grep -r "class.*Failure\|Either<" lib/ 2>/dev/null; then
  echo "❌ Failure classes or Either found"
  ((VIOLATIONS++))
fi

# Hardcoded values
echo ""
echo "🎨 Checking for hardcoded values..."
if grep -r "Color(0x" lib/features/ 2>/dev/null; then
  echo "❌ Hardcoded colors found"
  ((VIOLATIONS++))
fi

if grep -r "context.go('/\|context.push('/" lib/features/ 2>/dev/null; then
  echo "❌ Hardcoded routes found"
  ((VIOLATIONS++))
fi

echo ""
if [ $VIOLATIONS -eq 0 ]; then
  echo "✅ All checks passed! Architecture is clean."
  exit 0
else
  echo "❌ Found $VIOLATIONS violation(s). Please fix before committing."
  exit 1
fi
```

Make it executable:
```bash
chmod +x scripts/review_architecture.sh
```

Run before commits:
```bash
./scripts/review_architecture.sh
```

---

## Integration with Git Hooks

Add to `.git/hooks/pre-commit`:

```bash
#!/bin/bash
./scripts/review_architecture.sh
```

This will prevent commits with architecture violations.

---

**Use this workflow after every AI-generated code session to maintain architecture integrity.**
