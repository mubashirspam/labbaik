# AI Agent Architecture Constraints for Labbaik

> **This document is not for humans. It is a contract for AI agents working on this codebase.**
> **Every file you touch, every line you generate must comply with these rules.**

---

## 🚨 CRITICAL: Architecture Boundaries

### **Layer Import Rules (NEVER VIOLATE)**

```dart
// ✅ ALLOWED
presentation/ → domain/
data/ → domain/
data/ → core/error/
presentation/ → core/

// ❌ FORBIDDEN - Will break the build
domain/ → data/          // Domain NEVER imports data
domain/ → presentation/  // Domain NEVER imports presentation
presentation/ → data/    // Presentation NEVER imports data directly
```

**Enforcement**: If you catch yourself importing `data/` from `presentation/`, STOP. Use the repository interface from `domain/` instead.

---

## 📁 Folder Structure (Immutable)

```
lib/
├── core/                          # Shared utilities, no business logic
│   ├── config/                    # App configuration
│   ├── constants/                 # App-wide constants
│   ├── error/                     # Exceptions only (no Failures)
│   │   ├── exceptions.dart        # ServerException, CacheException, etc.
│   │   └── api_error_handler.dart # Centralized Dio error handling
│   ├── network/                   # DioClient, ApiResponse, Interceptors
│   ├── router/                    # GoRouter setup
│   ├── storage/                   # SecureStorage wrapper
│   ├── theme/                     # AppColors, AppTextStyles, AppSpacing
│   ├── utils/                     # Validators, formatters
│   └── widgets/                   # Reusable UI components
│
└── features/
    └── {feature_name}/            # e.g., auth, home, food_grocery
        ├── data/
        │   ├── datasources/       # API calls, local storage
        │   │   └── {feature}_remote_data_source.dart
        │   ├── models/            # JSON serialization (extends Entity)
        │   │   └── {model}_model.dart
        │   └── repositories/      # Repository implementation
        │       └── {feature}_repository_impl.dart
        │
        ├── domain/
        │   ├── entities/          # Pure Dart classes (no JSON, no Dio)
        │   │   └── {entity}.dart
        │   └── repositories/      # Abstract repository interfaces
        │       └── {feature}_repository.dart
        │
        └── presentation/
            ├── providers/         # Riverpod providers & notifiers
            │   └── {feature}_provider.dart
            ├── screens/           # Full-page widgets
            │   └── {screen}_screen.dart
            └── widgets/           # Feature-specific components
                └── {widget}_widget.dart
```

---

## 🔒 Naming Conventions (Non-Negotiable)

| Type | Pattern | Example |
|------|---------|---------|
| **Entity** | `{Name}` | `User`, `Service`, `Order` |
| **Model** | `{Name}Model` | `UserModel`, `ServiceModel` |
| **Repository Interface** | `{Feature}Repository` | `AuthRepository`, `HomeRepository` |
| **Repository Impl** | `{Feature}RepositoryImpl` | `AuthRepositoryImpl` |
| **Data Source** | `{Feature}RemoteDataSource` | `AuthRemoteDataSource` |
| **Provider** | `{feature}Provider` | `authNotifierProvider`, `servicesProvider` |
| **Notifier** | `{Feature}Notifier` | `AuthNotifier`, `ServicesNotifier` |
| **Screen** | `{Name}Screen` | `LoginScreen`, `HomeScreen` |
| **Widget** | `{Name}Widget` | `ServiceGridWidget`, `HomeAppbar` |
| **Exception** | `{Type}Exception` | `ServerException`, `CacheException` |

---

## 🎯 State Management Rules (Riverpod)

### **Provider Types**

```dart
// ✅ For simple read-only state
final configProvider = Provider<AppConfig>((ref) => AppConfig());

// ✅ For mutable state with business logic
final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

// ✅ For async data fetching
final servicesProvider = AsyncNotifierProvider<ServicesNotifier, ServicesState>(
  ServicesNotifier.new,
);

// ❌ NEVER use StateProvider for complex state
// ❌ NEVER use ChangeNotifier (this is Riverpod, not Provider package)
```

### **State Classes**

```dart
// ✅ ALWAYS use sealed classes for state
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthAuthenticated extends AuthState {
  final User user;
  const AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
  final String? errorMessage;
  const AuthUnauthenticated([this.errorMessage]);
}

// ❌ NEVER use enums for state with data
// ❌ NEVER use Map<String, dynamic> for state
```

---

## 🌐 API & Error Handling

### **Data Source Pattern**

```dart
class AuthRemoteDataSource {
  final DioClient _dioClient;
  
  AuthRemoteDataSource(this._dioClient);
  
  Future<AuthResponseModel> login(LoginRequest request) async {
    try {
      final response = await _dioClient.post(
        ApiEndpoints.login,
        data: request.toJson(),
      );
      
      // ✅ Use ApiResponse wrapper for standardized responses
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => AuthResponseModel.fromJson(data),
      );
      
      if (apiResponse.isSuccess) {
        return apiResponse.data!;
      } else {
        throw ServerException(message: apiResponse.message);
      }
    } on DioException catch (e) {
      // ✅ ALWAYS use ApiErrorHandler for Dio errors
      throw ApiErrorHandler.handleDioException(e);
    }
  }
}
```

### **Exception Handling (NEVER use try-catch in domain layer)**

```dart
// ✅ Data layer throws exceptions
throw ServerException(message: 'Login failed');
throw NetworkException();
throw CacheException();

// ✅ Presentation layer catches exceptions
try {
  await ref.read(authRepositoryProvider).login(email, password);
} on ServerException catch (e) {
  state = AuthState.unauthenticated(e.message);
} on NetworkException {
  state = AuthState.unauthenticated('No internet connection');
}

// ❌ NEVER create Failure classes
// ❌ NEVER return Either<Failure, Success> (we removed this pattern)
```

---

## 🔄 Entity ↔ Model Conversion

### **Model Structure**

```dart
// ✅ Model extends Entity and adds JSON serialization
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.name,
  });
  
  // ✅ Factory for JSON deserialization
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['user_id'] as String,           // API field mapping
      email: json['email_address'] as String,  // API field mapping
      name: json['full_name'] as String,       // API field mapping
    );
  }
  
  // ✅ Method for JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'user_id': id,
      'email_address': email,
      'full_name': name,
    };
  }
  
  // ✅ Convert to entity (usually just returns this)
  User toEntity() => this;
}

// ❌ NEVER add JSON logic to Entity classes
// ❌ NEVER import dart:convert in domain layer
```

### **Entity Structure**

```dart
// ✅ Pure Dart class, no external dependencies
class User {
  final String id;
  final String email;
  final String name;
  
  const User({
    required this.id,
    required this.email,
    required this.name,
  });
  
  // ✅ CopyWith for immutability
  User copyWith({
    String? id,
    String? email,
    String? name,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
    );
  }
}

// ❌ NEVER add fromJson/toJson to entities
// ❌ NEVER import packages in entities (except dart:core)
```

---

## 🎨 UI & Theming

### **Theme Usage**

```dart
// ✅ ALWAYS use theme constants
Text('Hello', style: AppTextStyles.titleLarge)
Container(color: AppColors.primary)
SizedBox(height: AppSpacing.md)

// ❌ NEVER hardcode colors
Container(color: Color(0xFF6C63FF))  // WRONG

// ❌ NEVER hardcode text styles
Text('Hello', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))  // WRONG

// ❌ NEVER hardcode spacing
SizedBox(height: 16)  // WRONG
```

### **Responsive Sizing**

```dart
// ✅ Use flutter_screenutil for responsive sizing
Container(
  width: 200.w,    // Responsive width
  height: 100.h,   // Responsive height
  padding: EdgeInsets.all(16.r),  // Responsive padding
)

Text('Hello', style: AppTextStyles.bodyLarge.copyWith(fontSize: 14.sp))

// ❌ NEVER use fixed pixel values
Container(width: 200, height: 100)  // WRONG
```

---

## 🧭 Navigation (GoRouter)

### **Route Definition**

```dart
// ✅ Define routes in RoutePath class
abstract class RoutePath {
  static const String login = '/login';
  static String dashboard(int tabIndex) => '/dashboard?t=$tabIndex';
  static String foodAndGrocery(int tabIndex) => '/dashboard/foodandgrocery?t=$tabIndex';
}

// ✅ Use in router
GoRoute(
  path: '/dashboard',
  pageBuilder: (context, state) {
    final tabIndex = int.tryParse(state.uri.queryParameters['t'] ?? '') ?? 0;
    return _noTransitionPage(MainScreen(tabIndex: tabIndex));
  },
  routes: [
    GoRoute(
      path: 'foodandgrocery',
      builder: (context, state) {
        final tabIndex = int.tryParse(state.uri.queryParameters['t'] ?? '') ?? 0;
        return FoodMainScreen(tabIndex: tabIndex);
      },
    ),
  ],
)

// ❌ NEVER hardcode routes in widgets
context.go('/dashboard?t=0')  // WRONG
```

### **Navigation Usage**

```dart
// ✅ Use RoutePath constants
context.go(RoutePath.dashboard(0))
context.push(RoutePath.login)

// ✅ For nested routes, use pageBuilder on parent
GoRoute(
  path: '/dashboard',
  pageBuilder: (context, state) => _noTransitionPage(MainScreen()),  // ✅
  routes: [...]
)

// ❌ NEVER use builder on parent with nested routes
GoRoute(
  path: '/dashboard',
  builder: (context, state) => MainScreen(),  // ❌ Breaks nested navigation
  routes: [...]
)
```

---

## 🧪 Testing Principles

```dart
// ✅ Test entities without mocking
test('User copyWith updates fields', () {
  final user = User(id: '1', email: 'test@test.com', name: 'Test');
  final updated = user.copyWith(name: 'Updated');
  expect(updated.name, 'Updated');
});

// ✅ Test models with JSON
test('UserModel fromJson parses correctly', () {
  final json = {'user_id': '1', 'email_address': 'test@test.com'};
  final model = UserModel.fromJson(json);
  expect(model.id, '1');
});

// ✅ Mock repositories in presentation tests
test('AuthNotifier handles login success', () async {
  final mockRepo = MockAuthRepository();
  when(mockRepo.login(any, any)).thenAnswer((_) async => mockUser);
  // ... test logic
});
```

---

## 🚫 Anti-Patterns (NEVER DO THIS)

### **Import Violations**
```dart
// ❌ FORBIDDEN
import 'package:labbaik/features/auth/data/models/user_model.dart';  // in presentation
import 'package:labbaik/features/auth/presentation/providers/auth_provider.dart';  // in domain
```

### **State Management**
```dart
// ❌ NEVER use setState in StatelessWidget
// ❌ NEVER use global variables for state
// ❌ NEVER use Singleton pattern for state (use Riverpod providers)
```

### **Error Handling**
```dart
// ❌ NEVER create Failure classes
class LoginFailure extends Failure {}  // REMOVED

// ❌ NEVER use Either<Failure, Success>
Future<Either<Failure, User>> login();  // REMOVED

// ✅ Use exceptions instead
Future<User> login();  // Throws exceptions on error
```

### **JSON Handling**
```dart
// ❌ NEVER add JSON logic to entities
class User {
  factory User.fromJson(Map<String, dynamic> json) {}  // WRONG
}

// ✅ Keep JSON in models only
class UserModel extends User {
  factory UserModel.fromJson(Map<String, dynamic> json) {}  // CORRECT
}
```

---

## 📦 Dependency Injection

```dart
// ✅ Use Riverpod providers for DI
final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.read(dioClientProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.read(authRemoteDataSourceProvider),
  );
});

// ❌ NEVER use get_it or injectable (we use Riverpod)
// ❌ NEVER instantiate dependencies directly
final repo = AuthRepositoryImpl(AuthRemoteDataSource(DioClient()));  // WRONG
```

---

## 🔍 Code Review Checklist

Before committing, verify:

- [ ] No `data/` imports in `presentation/`
- [ ] No `presentation/` or `data/` imports in `domain/`
- [ ] All models extend their corresponding entity
- [ ] All exceptions use `ApiErrorHandler.handleDioException()`
- [ ] All state classes are sealed
- [ ] All colors use `AppColors.*`
- [ ] All text styles use `AppTextStyles.*`
- [ ] All spacing uses `AppSpacing.*` or `.w/.h/.r/.sp`
- [ ] All routes use `RoutePath.*`
- [ ] No hardcoded strings (use localization or constants)
- [ ] No `Failure` classes (use exceptions)
- [ ] No `Either<L, R>` return types (use exceptions)

---

## 🎯 When Adding a New Feature

1. **Create folder structure**:
   ```
   features/{feature_name}/
   ├── data/datasources/
   ├── data/models/
   ├── data/repositories/
   ├── domain/entities/
   ├── domain/repositories/
   ├── presentation/providers/
   ├── presentation/screens/
   └── presentation/widgets/
   ```

2. **Create entity first** (domain/entities/)
3. **Create repository interface** (domain/repositories/)
4. **Create model** (data/models/) - extends entity
5. **Create data source** (data/datasources/)
6. **Create repository implementation** (data/repositories/)
7. **Create provider** (presentation/providers/)
8. **Create UI** (presentation/screens/ & widgets/)

---

## 📚 Key Files Reference

| Purpose | Location |
|---------|----------|
| Exceptions | `core/error/exceptions.dart` |
| Error Handler | `core/error/api_error_handler.dart` |
| API Response Wrapper | `core/network/api_response.dart` |
| Dio Client | `core/network/dio_client.dart` |
| Theme Colors | `core/theme/app_colors.dart` |
| Text Styles | `core/theme/app_text_styles.dart` |
| Spacing | `core/theme/app_spacing.dart` |
| Routes | `core/router/route_path.dart` |
| Router Config | `core/router/app_router.dart` |

---

## 🤖 Agent Instructions

**When you generate code:**
1. Check layer boundaries FIRST
2. Use existing patterns (don't invent new ones)
3. Follow naming conventions EXACTLY
4. Use theme constants, never hardcode
5. Throw exceptions, don't return failures
6. Models extend entities, entities stay pure
7. Use Riverpod providers for DI
8. Use sealed classes for state
9. Use RoutePath for navigation
10. Use ApiErrorHandler for errors

**If you're unsure:**
- Look at `features/auth/` as the reference implementation
- Check `ARCHITECTURE.md` for the "why"
- This file (`AGENTS.md`) is the "how"

---

**This is production code. Follow these rules or the build will break.**
