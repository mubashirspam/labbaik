# Production-Level Architecture Explained

## Why We Keep What We Keep

### 1. **Exceptions Only (No Failures)**

**Question**: Why do we have Exceptions but removed Failures?

**Answer**: 
- **Exceptions** are thrown in the **Data Layer** when API calls fail
- **Failures** were meant for the **Domain Layer** but we're **not using them**
- In this architecture, exceptions propagate directly to the presentation layer
- **Result**: Simpler, more direct error handling - removed unused code

```dart
// Data Layer throws exceptions
throw ServerException(message: 'Login failed');

// Presentation Layer catches exceptions
on ServerException catch (e) {
  _updateState(AuthState.unauthenticated(e.message));
}
```

---

### 2. **Entity vs Model - Why Both?**

**Question**: Why have both `User` entity and `UserModel`?

**Answer**: **Separation of Concerns**

#### **User Entity** (`domain/entities/user.dart`)
- **Pure business object**
- No dependencies on JSON, Dio, or any external packages
- Can be used in business logic without worrying about data source
- **Testable** without mocking HTTP clients

```dart
class User {
  final String id;
  final String email;
  // Pure Dart, no JSON dependencies
}
```

#### **UserModel** (`data/models/user_model.dart`)
- **Data Transfer Object (DTO)**
- Handles JSON serialization/deserialization
- A standalone DTO that mirrors the API envelope (`message`, `statuscode`, `success`, `responses`)
- Exposes an explicit `toEntity()` to convert API format → domain format

```dart
class UserModel {
  final String? message;
  final int? statuscode;
  final bool? success;
  final UserResponses? responses;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Parses the API envelope, including the nested `responses` object
  }
}

// The nested payload knows how to produce a pure domain entity
class UserResponses {
  User toEntity() => User(/* maps API fields → domain fields */);
}
```

> The repository performs the mapping at the boundary, e.g.
> `return ApiResponse.completed(userModel.responses!.toEntity());`

**Benefits**:
1. **Swap data sources easily**: REST API → GraphQL → Local DB without changing domain layer
2. **API changes don't affect business logic**: If API response format changes, only model changes
3. **Clean testing**: Test business logic with entities, test API parsing with models

**Example**:
```dart
// API returns: {"user_id": "123", "email_address": "test@test.com"}
// Model handles the mapping
class UserModel extends User {
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user_id'], // API uses 'user_id'
      email: json['email_address'], // API uses 'email_address'
    );
  }
}

// Entity stays clean
class User {
  final String id; // Domain uses 'id'
  final String email; // Domain uses 'email'
}
```

---

### 3. **ApiErrorHandler - Centralized Error Handling**

**Question**: Why create a separate `ApiErrorHandler` class?

**Answer**: **DRY Principle** - Don't Repeat Yourself

**Before** (duplicated in every data source):
```dart
// In AuthRemoteDataSource
Exception _handleDioException(DioException e) { /* 30 lines */ }

// In ProfileRemoteDataSource  
Exception _handleDioException(DioException e) { /* same 30 lines */ }

// In OrdersRemoteDataSource
Exception _handleDioException(DioException e) { /* same 30 lines */ }
```

**After** (centralized):
```dart
// In ApiErrorHandler (one place)
static Exception handleDioException(DioException e) { /* 30 lines */ }

// Used everywhere
throw ApiErrorHandler.handleDioException(e);
```

**Benefits**:
- **Single source of truth** for error handling
- **Consistent error messages** across the app
- **Easy to update**: Change error handling in one place
- **Testable**: Test error handling logic once

---

### 4. **ApiResponse - Standardized API Responses**

**Question**: Why have `ApiResponse` wrapper?

**Answer**: **Consistent API contract**

Many backends return responses in this format:
```json
{
  "success": true,
  "data": { "user": {...} },
  "message": "Login successful"
}
```

**ApiResponse** handles this pattern:
```dart
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse(
      success: json['success'] ?? true,
      data: fromJsonT != null ? fromJsonT(json['data']) : null,
      message: json['message'],
    );
  }
}
```

**Usage**:
```dart
final response = await _dioClient.post('/login', data: {...});
final apiResponse = ApiResponse.fromJson(
  response.data,
  (data) => AuthResponseModel.fromJson(data),
);

if (apiResponse.isSuccess) {
  return apiResponse.data!;
}
```

---

## Clean Architecture Layers

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (Widgets, Providers, State)            │
│  - Handles UI and user interactions     │
│  - Catches Exceptions                   │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│          Domain Layer                   │
│  (Entities, Repository Interfaces)      │
│  - Pure business logic                  │
│  - No dependencies on frameworks        │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│           Data Layer                    │
│  (Models, DataSources, Repositories)    │
│  - API calls, database operations       │
│  - Throws Exceptions                    │
│  - Converts Models to Entities          │
└─────────────────────────────────────────┘
```

---

## What We Removed (Dead Code)

✅ **Removed**: `failures.dart` - Not used, exceptions are sufficient
✅ **Removed**: Duplicate `_handleDioException` methods - Centralized in `ApiErrorHandler`

---

## What We Use (Production Code)

✅ **Exceptions** - Error handling in data layer
✅ **Entities** - Pure business objects
✅ **Models** - API data transfer objects
✅ **ApiErrorHandler** - Centralized error handling
✅ **ApiResponse** - Standardized API response wrapper
✅ **Providers** - Riverpod dependency injection

---

## Key Principles

1. **DRY** - Don't Repeat Yourself
2. **SOLID** - Single Responsibility, Open/Closed, etc.
3. **Clean Architecture** - Separation of concerns
4. **Type Safety** - Compile-time error checking
5. **Testability** - Easy to mock and test each layer

This is **production-level** code that scales with your app!
