---
description: Scaffold a new feature following Labbaik architecture
---

# Create New Feature Workflow

This workflow scaffolds a complete feature module following clean architecture principles.

## Prerequisites

- Feature name decided (e.g., `orders`, `wishlist`, `notifications`)
- Basic understanding of what entities/models are needed
- API endpoints documented (if applicable)

## Steps

### 1. Create Folder Structure

```bash
mkdir -p lib/features/{feature_name}/data/datasources
mkdir -p lib/features/{feature_name}/data/models
mkdir -p lib/features/{feature_name}/data/repositories
mkdir -p lib/features/{feature_name}/domain/entities
mkdir -p lib/features/{feature_name}/domain/repositories
mkdir -p lib/features/{feature_name}/presentation/providers
mkdir -p lib/features/{feature_name}/presentation/screens
mkdir -p lib/features/{feature_name}/presentation/widgets
```

### 2. Create Entity (Domain Layer)

**File**: `lib/features/{feature_name}/domain/entities/{entity_name}.dart`

```dart
class {EntityName} {
  final String id;
  // Add fields here
  
  const {EntityName}({
    required this.id,
    // Add parameters
  });
  
  {EntityName} copyWith({
    String? id,
    // Add nullable parameters
  }) {
    return {EntityName}(
      id: id ?? this.id,
      // Add fields
    );
  }
}
```

**Rules**:
- Pure Dart class
- No JSON logic
- No external dependencies (except dart:core)
- Must have copyWith method
- Use const constructor

### 3. Create Repository Interface (Domain Layer)

**File**: `lib/features/{feature_name}/domain/repositories/{feature_name}_repository.dart`

```dart
abstract class {FeatureName}Repository {
  Future<{Entity}> get{Entity}(String id);
  Future<List<{Entity}>> getAll{Entity}s();
  Future<{Entity}> create{Entity}({Entity} entity);
  Future<{Entity}> update{Entity}({Entity} entity);
  Future<void> delete{Entity}(String id);
}
```

**Rules**:
- Abstract class only
- Method signatures, no implementation
- Return entities, not models
- Throw exceptions (don't return Either)

### 4. Create Model (Data Layer)

**File**: `lib/features/{feature_name}/data/models/{entity_name}_model.dart`

```dart
import 'package:labbaik/features/{feature_name}/domain/entities/{entity_name}.dart';

class {EntityName}Model extends {EntityName} {
  const {EntityName}Model({
    required super.id,
    // Add super parameters
  });
  
  factory {EntityName}Model.fromJson(Map<String, dynamic> json) {
    return {EntityName}Model(
      id: json['id'] as String,
      // Map API fields to entity fields
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      // Map entity fields to API fields
    };
  }
  
  {EntityName} toEntity() => this;
}
```

**Rules**:
- Must extend corresponding entity
- Must have fromJson factory
- Must have toJson method
- Must have toEntity method
- Handle API field name mapping

### 5. Create Remote Data Source (Data Layer)

**File**: `lib/features/{feature_name}/data/datasources/{feature_name}_remote_data_source.dart`

```dart
import 'package:dio/dio.dart';
import 'package:labbaik/core/error/api_error_handler.dart';
import 'package:labbaik/core/error/exceptions.dart';
import 'package:labbaik/core/network/api_response.dart';
import 'package:labbaik/core/network/dio_client.dart';
import '../models/{entity_name}_model.dart';

class {FeatureName}RemoteDataSource {
  final DioClient _dioClient;
  
  {FeatureName}RemoteDataSource(this._dioClient);
  
  Future<{EntityName}Model> get{EntityName}(String id) async {
    try {
      final response = await _dioClient.get('/api/{feature_name}/$id');
      
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => {EntityName}Model.fromJson(data),
      );
      
      if (apiResponse.isSuccess) {
        return apiResponse.data!;
      } else {
        throw ServerException(message: apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiErrorHandler.handleDioException(e);
    }
  }
  
  // Add more methods following the same pattern
}
```

**Rules**:
- Accept DioClient in constructor
- Wrap all calls in try-catch
- Use ApiResponse wrapper
- Check isSuccess before returning
- Throw ServerException if not successful
- Use ApiErrorHandler.handleDioException() for Dio errors

### 6. Create Repository Implementation (Data Layer)

**File**: `lib/features/{feature_name}/data/repositories/{feature_name}_repository_impl.dart`

```dart
import 'package:labbaik/features/{feature_name}/domain/entities/{entity_name}.dart';
import 'package:labbaik/features/{feature_name}/domain/repositories/{feature_name}_repository.dart';
import '../datasources/{feature_name}_remote_data_source.dart';

class {FeatureName}RepositoryImpl implements {FeatureName}Repository {
  final {FeatureName}RemoteDataSource _remoteDataSource;
  
  {FeatureName}RepositoryImpl({
    required {FeatureName}RemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  
  @override
  Future<{Entity}> get{Entity}(String id) async {
    final model = await _remoteDataSource.get{Entity}(id);
    return model.toEntity();
  }
  
  // Implement other methods
}
```

**Rules**:
- Implements repository interface from domain
- Accepts data source in constructor
- Converts models to entities before returning
- Let exceptions propagate (don't catch here)

### 7. Create State Class (Presentation Layer)

**File**: `lib/features/{feature_name}/presentation/providers/{feature_name}_state.dart`

```dart
sealed class {FeatureName}State {
  final bool isLoading;
  final String? errorMessage;
  
  const {FeatureName}State({
    this.isLoading = false,
    this.errorMessage,
  });
}

class {FeatureName}Initial extends {FeatureName}State {
  const {FeatureName}Initial();
}

class {FeatureName}Loading extends {FeatureName}State {
  const {FeatureName}Loading() : super(isLoading: true);
}

class {FeatureName}Loaded extends {FeatureName}State {
  final List<{Entity}> items;
  
  const {FeatureName}Loaded(this.items);
}

class {FeatureName}Error extends {FeatureName}State {
  const {FeatureName}Error(String message) : super(errorMessage: message);
}
```

**Rules**:
- Use sealed class for state hierarchy
- Each variant is a separate class
- Never use enums for state with data
- Include common fields in base class

### 8. Create Provider & Notifier (Presentation Layer)

**File**: `lib/features/{feature_name}/presentation/providers/{feature_name}_provider.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/core/error/exceptions.dart';
import 'package:labbaik/features/{feature_name}/domain/repositories/{feature_name}_repository.dart';
import '{feature_name}_state.dart';

class {FeatureName}Notifier extends Notifier<{FeatureName}State> {
  @override
  {FeatureName}State build() {
    loadItems();
    return const {FeatureName}Initial();
  }
  
  Future<void> loadItems() async {
    state = const {FeatureName}Loading();
    
    try {
      final repository = ref.read({featureName}RepositoryProvider);
      final items = await repository.getAll{Entity}s();
      state = {FeatureName}Loaded(items);
    } on ServerException catch (e) {
      state = {FeatureName}Error(e.message ?? 'Failed to load items');
    } on NetworkException {
      state = const {FeatureName}Error('No internet connection');
    } catch (e) {
      state = {FeatureName}Error('An unexpected error occurred');
    }
  }
  
  // Add more methods
}

final {featureName}NotifierProvider = NotifierProvider<{FeatureName}Notifier, {FeatureName}State>(
  {FeatureName}Notifier.new,
);

// Dependency injection providers
final {featureName}RemoteDataSourceProvider = Provider<{FeatureName}RemoteDataSource>((ref) {
  return {FeatureName}RemoteDataSource(ref.read(dioClientProvider));
});

final {featureName}RepositoryProvider = Provider<{FeatureName}Repository>((ref) {
  return {FeatureName}RepositoryImpl(
    remoteDataSource: ref.read({featureName}RemoteDataSourceProvider),
  );
});
```

**Rules**:
- Use NotifierProvider for mutable state
- Catch specific exceptions
- Update state based on exception type
- Chain providers for dependency injection
- Never instantiate dependencies directly

### 9. Create Screen (Presentation Layer)

**File**: `lib/features/{feature_name}/presentation/screens/{feature_name}_screen.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:labbaik/core/theme/theme.dart';
import '../providers/{feature_name}_provider.dart';

class {FeatureName}Screen extends ConsumerWidget {
  const {FeatureName}Screen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch({featureName}NotifierProvider);
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('{Feature Name}', style: AppTextStyles.titleLarge),
      ),
      body: _buildBody(state, ref),
    );
  }
  
  Widget _buildBody({FeatureName}State state, WidgetRef ref) {
    return switch (state) {
      {FeatureName}Initial() => const SizedBox.shrink(),
      {FeatureName}Loading() => const Center(child: CircularProgressIndicator()),
      {FeatureName}Loaded(:final items) => _buildList(items),
      {FeatureName}Error(:final errorMessage) => _buildError(errorMessage, ref),
    };
  }
  
  Widget _buildList(List<{Entity}> items) {
    return ListView.builder(
      padding: EdgeInsets.all(AppSpacing.md),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Text(items[index].id); // Replace with actual widget
      },
    );
  }
  
  Widget _buildError(String? message, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message ?? 'An error occurred', style: AppTextStyles.bodyLarge),
          SizedBox(height: AppSpacing.md),
          ElevatedButton(
            onPressed: () => ref.read({featureName}NotifierProvider.notifier).loadItems(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
```

**Rules**:
- Use ConsumerWidget for Riverpod
- Use AppColors, AppTextStyles, AppSpacing
- Use .w/.h/.r/.sp for responsive sizing
- Handle all state variants
- Use switch expression for state handling

### 10. Add Routes

**File**: `lib/core/router/route_path.dart`

```dart
// Add to RoutePath class
static const String {featureName} = '/dashboard/{feature_name}';
```

**File**: `lib/core/router/app_router.dart`

```dart
// Add to routes array
GoRoute(
  path: '{feature_name}',
  pageBuilder: (_, _) => _slidePage(const {FeatureName}Screen()),
),
```

### 11. Create Module Context (Optional but Recommended)

**File**: `lib/features/{feature_name}/MODULE_CONTEXT.md`

Document:
- Module purpose
- State management approach
- Entities and their fields
- API endpoints
- Navigation flow
- Error handling strategy
- Validation rules
- Testing checklist

## Verification Checklist

After scaffolding, verify:

- [ ] Folder structure matches template
- [ ] Entity has no JSON logic
- [ ] Model extends entity
- [ ] Repository interface in domain/
- [ ] Repository implementation in data/
- [ ] Data source uses ApiErrorHandler
- [ ] State class is sealed
- [ ] Provider uses Riverpod
- [ ] Screen uses theme constants
- [ ] Routes added to router
- [ ] No layer boundary violations
- [ ] All imports are correct
- [ ] Naming conventions followed

## Common Mistakes to Avoid

1. ❌ Adding JSON to entity
2. ❌ Importing data/ from presentation/
3. ❌ Using builder on parent routes
4. ❌ Hardcoding colors/styles
5. ❌ Creating Failure classes
6. ❌ Using Either<L, R>
7. ❌ Instantiating dependencies directly
8. ❌ Using StateProvider for complex state

## Next Steps

1. Implement business logic in notifier
2. Create feature-specific widgets
3. Add validation if needed
4. Write tests
5. Integrate with existing features
6. Update navigation flows

---

**Reference**: Use `features/auth/` as the canonical example for all patterns.
