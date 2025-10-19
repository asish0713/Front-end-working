# Base Classes Guide

This guide explains how to use the base classes in our Flutter app to maintain consistency and reduce boilerplate code.

## Table of Contents

- [Presentation Layer](#presentation-layer)
  - [BaseWidget](#basewidget)
  - [BasePage](#basepage)
  - [BaseForm](#baseform)
  - [BaseState & CompleteState](#basestate--completestate)
  - [BaseBloc & BaseCompleteBloc](#basebloc--basecompletebloc)
- [Data Layer](#data-layer)
  - [BaseDataSource](#basedatasource)
  - [BaseLocalDataSource](#baselocaldatasource)
  - [BaseRepository](#baserepository)
- [Domain Layer](#domain-layer)
  - [BaseUseCase](#baseusecase)
- [Dependency Injection](#dependency-injection)
  - [BaseInjection](#baseinjection)

## Presentation Layer

### BaseWidget

**Purpose**: Provides common UI widgets and utilities for all widgets.

**Location**: `lib/core/presentation/base/base_widget.dart`

**Usage**:
```dart
class MyWidget extends BaseWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Use built-in loading widget
        buildLoadingWidget(message: 'Loading data...'),
        
        // Use built-in error widget with retry
        buildErrorWidget(
          'Something went wrong',
          onRetry: () => _loadData(),
        ),
        
        // Use built-in empty widget
        buildEmptyWidget(
          message: 'No data available',
          onAction: () => _refreshData(),
          actionText: 'Refresh',
        ),
      ],
    );
  }
}
```

**Available Methods**:
- `buildLoadingWidget({String? message})` - Loading indicator with optional message
- `buildErrorWidget(String message, {VoidCallback? onRetry})` - Error display with retry option
- `buildEmptyWidget({required String message, IconData? icon, VoidCallback? onAction})` - Empty state widget
- `buildSuccessWidget({required String message, IconData? icon, VoidCallback? onAction})` - Success state widget

### BasePage

**Purpose**: Provides common page functionality like navigation, dialogs, and loading overlays.

**Location**: `lib/core/presentation/base/base_page.dart`

**Usage**:
```dart
class MyPage extends BasePage {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Page')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () => showLoadingOverlay(context),
            child: const Text('Show Loading'),
          ),
          ElevatedButton(
            onPressed: () => showErrorDialog(
              context: context,
              title: 'Error',
              message: 'Something went wrong',
              confirmText: 'OK',
            ),
            child: const Text('Show Error'),
          ),
          ElevatedButton(
            onPressed: () => navigateWithReplacement(context, const NextPage()),
            child: const Text('Navigate'),
          ),
        ],
      ),
    );
  }
}
```

**Available Methods**:
- `showLoadingOverlay(BuildContext context)` - Shows loading dialog
- `hideLoadingOverlay(BuildContext context)` - Hides loading dialog
- `showErrorDialog({required BuildContext context, required String title, required String message})` - Shows error dialog
- `navigateWithReplacement(BuildContext context, Widget page)` - Navigate and replace current page
- `navigateForResult<T>(BuildContext context, Widget page)` - Navigate and wait for result
- `goBackWithResult<T>(BuildContext context, [T? result])` - Go back with result
- `goBack(BuildContext context)` - Go back
- `showToast(BuildContext context, String message)` - Show toast message

### BaseForm

**Purpose**: Provides a complete form management system with state management, validation, and common form fields.

**Location**: `lib/core/presentation/base/base_form.dart`

**Usage**:
```dart
class LoginForm extends BaseForm {
  const LoginForm({super.key});

  @override
  BaseFormState createState() => _LoginFormState();
}

class _LoginFormState extends BaseFormState<LoginForm> {
  @override
  Widget buildFormContent() {
    // Add controllers
    addController('email', initialValue: 'user@example.com');
    addController('password', initialValue: 'password');
    
    return Column(
      children: [
        // Use built-in form field with validation
        buildFormField(
          label: 'Email',
          controller: getController('email')!,
          validator: emailValidator,
          keyboardType: TextInputType.emailAddress,
        ),
        
        buildFormField(
          label: 'Password',
          controller: getController('password')!,
          validator: passwordValidator,
          obscureText: true,
        ),
        
        const SizedBox(height: 16),
        
        // Use built-in submit button
        buildSubmitButton(
          text: 'Login',
          onPressed: () => submitForm(),
        ),
        
        // Use built-in cancel button
        buildCancelButton(
          text: 'Cancel',
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  @override
  Future<void> onSubmit() async {
    // Handle form submission
    final email = getTextValue('email');
    final password = getTextValue('password');
    
    // Call your API or BLoC
    await context.read<AuthBloc>().login(email, password);
  }

  @override
  void onError(String error) {
    // Custom error handling
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error)),
    );
  }
}
```

**Available Methods**:
- **State Management**: `setLoading()`, `setError()`, `setSuccess()`, `clearFormState()`
- **Form Controls**: `addController()`, `addFocusNode()`, `getController()`, `getFocusNode()`
- **Form Values**: `getTextValue()`, `setTextValue()`, `clearForm()`, `resetForm()`
- **Validation**: `validateForm()`, `submitForm()`
- **Built-in Validators**: `requiredValidator`, `emailValidator`, `passwordValidator`, `phoneValidator`
- **UI Components**: `buildFormField()`, `buildSubmitButton()`, `buildCancelButton()`

### BaseState & CompleteState

**Purpose**: Provides a standardized state management system with loading, error, and success states.

**Location**: `lib/core/presentation/base/base_state.dart`

**Usage**:
```dart
// Define your state
class UserState extends CompleteState<User> {
  const UserState({
    super.isLoading,
    super.loadingMessage,
    super.errorMessage,
    super.errorCode,
    super.data,
  });

  // Create factory constructors
  factory UserState.initial() => const UserState();
  factory UserState.loading() => const UserState(isLoading: true);
  factory UserState.success(User user) => UserState(data: user);
  factory UserState.error(String message) => UserState(errorMessage: message);
}

// Use in BLoC
class UserBloc extends BaseCompleteBloc<UserEvent, User> {
  UserBloc() : super(UserState.initial());

  @override
  Stream<UserState> mapEventToState(UserEvent event) async* {
    if (event is LoadUser) {
      yield* _mapLoadUserToState(event);
    }
  }

  Stream<UserState> _mapLoadUserToState(LoadUser event) async* {
    yield UserState.loading();
    
    try {
      final user = await userRepository.getUser(event.id);
      yield UserState.success(user);
    } catch (e) {
      yield UserState.error(e.toString());
    }
  }
}
```

**CompleteState Properties**:
- `isLoading` - Loading state
- `loadingMessage` - Loading message
- `errorMessage` - Error message
- `errorCode` - Error code
- `data` - Success data
- `hasData` - Has success data
- `hasError` - Has error
- `isInLoadingState` - Is currently loading
- `isInErrorState` - Is in error state
- `isInSuccessState` - Is in success state
- `isInEmptyState` - Is in empty state

### BaseBloc & BaseCompleteBloc

**Purpose**: Provides base functionality for BLoC pattern with error handling and state management.

**Location**: `lib/core/presentation/base/base_bloc.dart`

**Usage**:
```dart
// Basic BLoC
class CounterBloc extends BaseBloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState.initial());

  @override
  Stream<CounterState> mapEventToState(CounterEvent event) async* {
    if (event is Increment) {
      yield* _mapIncrementToState(event);
    }
  }

  Stream<CounterState> _mapIncrementToState(Increment event) async* {
    try {
      final newCount = state.count + 1;
      yield state.copyWith(count: newCount);
    } catch (e) {
      handleError(ServerFailure(message: e.toString()), emit);
    }
  }
}

// Complete BLoC with CompleteState
class UserBloc extends BaseCompleteBloc<UserEvent, User> {
  UserBloc() : super(CompleteState.initial());

  @override
  Stream<CompleteState<User>> mapEventToState(UserEvent event) async* {
    if (event is LoadUser) {
      yield* _mapLoadUserToState(event);
    }
  }

  Stream<CompleteState<User>> _mapLoadUserToState(LoadUser event) async* {
    // Use helper methods
    showLoading(emit, message: 'Loading user...');
    
    try {
      final user = await userRepository.getUser(event.id);
      handleSuccess(user, emit);
    } catch (e) {
      handleErrorState(e.toString(), emit);
    }
  }
}
```

**BaseCompleteBloc Helper Methods**:
- `updateState()` - Update state with copyWith
- `setLoading()` - Set loading state
- `setError()` - Set error state
- `setData()` - Set success data
- `showLoading()` - Show loading state
- `hideLoading()` - Hide loading state
- `clearError()` - Clear error
- `clearData()` - Clear data
- `reset()` - Reset to initial state
- `handleSuccess()` - Handle success
- `handleErrorState()` - Handle error
- `handleFailure()` - Handle failure

## Data Layer

### BaseDataSource

**Purpose**: Provides base functionality for API data sources with error handling and retry logic.

**Location**: `lib/core/data/base/base_data_source.dart`

**Usage**:
```dart
class UserDataSource extends BaseDataSource {
  UserDataSource(super.apiClient);

  Future<User> getUser(int id) async {
    return getData<User>(
      '/users/$id',
      fromJson: (json) => User.fromJson(json),
    );
  }

  Future<User> createUser(User user) async {
    return postData<User>(
      '/users',
      data: user.toJson(),
      fromJson: (json) => User.fromJson(json),
      maxRetries: 3,
    );
  }

  Future<User> updateUser(int id, User user) async {
    return putData<User>(
      '/users/$id',
      data: user.toJson(),
      fromJson: (json) => User.fromJson(json),
    );
  }

  Future<void> deleteUser(int id) async {
    await deleteData<void>('/users/$id');
  }
}
```

**Available Methods**:
- `getData<T>()` - GET request
- `postData<T>()` - POST request with retry logic
- `putData<T>()` - PUT request
- `deleteData<T>()` - DELETE request

### BaseLocalDataSource

**Purpose**: Provides base functionality for local data storage using Hive.

**Location**: `lib/core/data/base/base_local_data_source.dart`

**Usage**:
```dart
class UserLocalDataSource extends BaseLocalDataSource<User> {
  UserLocalDataSource(super.box);

  Future<User?> getUserById(int id) async {
    return getById(id);
  }

  Future<List<User>> getAllUsers() async {
    return getAll();
  }

  Future<void> saveUser(User user) async {
    await save(user);
  }

  Future<void> updateUser(int id, User user) async {
    await update(id, user);
  }

  Future<void> deleteUser(int id) async {
    await delete(id);
  }

  Future<void> clearAllUsers() async {
    await clear();
  }
}
```

**Available Methods**:
- `getAll()` - Get all items
- `getById(dynamic id)` - Get item by ID
- `save(T item)` - Save single item
- `saveAll(List<T> items)` - Save multiple items
- `update(dynamic key, T item)` - Update item
- `delete(dynamic id)` - Delete item
- `clear()` - Clear all items
- `isEmpty` - Check if empty
- `length` - Get count
- `keys` - Get all keys
- `containsKey(dynamic key)` - Check if key exists

### BaseRepository

**Purpose**: Provides base functionality for repositories with local and remote data sources.

**Location**: `lib/core/data/base/base_repository.dart`

**Usage**:
```dart
class UserRepositoryImpl extends BaseRepository implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, User>> getUser(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final user = await remoteDataSource.getUser(id);
        await localDataSource.saveUser(user);
        return Right(user);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      try {
        final user = await localDataSource.getUserById(id);
        if (user != null) {
          return Right(user);
        } else {
          return Left(CacheFailure(message: 'User not found in cache'));
        }
      } catch (e) {
        return Left(CacheFailure(message: e.toString()));
      }
    }
  }
}
```

## Domain Layer

### BaseUseCase

**Purpose**: Provides base functionality for use cases with error handling.

**Location**: `lib/core/usecase/base_usecase.dart`

**Usage**:
```dart
class GetUserUseCase extends BaseUseCase<User, GetUserParams> {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(GetUserParams params) async {
    return await safeCall(() => repository.getUser(params.id));
  }
}

class UpdateUserUseCase extends BaseUseCase<void, UpdateUserParams> {
  final UserRepository repository;

  UpdateUserUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateUserParams params) async {
    return await safeVoidCall(() => repository.updateUser(params.user));
  }
}
```

**Available Methods**:
- `safeCall<T>(Future<T> Function() operation)` - Safe call with error handling
- `safeVoidCall(Future<void> Function() operation)` - Safe void call with error handling

## Dependency Injection

### BaseInjection

**Purpose**: Provides a centralized dependency injection system with proper registration methods for different types of dependencies.

**Location**: `lib/core/di/base_injection.dart`

**Usage**:
```dart
// Register singletons (DataSources, Repositories, UseCases)
BaseInjection.registerSingleton<ChatRepository>(
  () => ChatRepositoryImpl(
    remoteDataSource: BaseInjection.get<ChatRemoteDataSource>(),
    localDataSource: BaseInjection.get<ChatLocalDataSource>(),
    networkInfo: BaseInjection.get<NetworkInfo>(),
  ),
);

// Register factories (Blocs, Widgets)
BaseInjection.registerFactory<ChatBloc>(
  () => ChatBloc(
    getTonesUseCase: BaseInjection.get<GetTonesUseCase>(),
    getPersonasUseCase: BaseInjection.get<GetPersonasUseCase>(),
    // ... other dependencies
  ),
);

// Retrieve dependencies
final chatBloc = BaseInjection.get<ChatBloc>();
final repository = BaseInjection.get<ChatRepository>();

// Register Hive boxes
await BaseInjection.registerHiveBoxWithDefaults<ToneModel>(
  boxName: Boxes.toneBox,
  defaultData: () => Mocks.tones,
);
```

**Available Methods**:
- `registerSingleton<T>(T Function() factory)` - Register singleton (DataSources, Repositories, UseCases)
- `registerFactory<T>(T Function() factory)` - Register factory (Blocs, Widgets)
- `get<T>()` - Retrieve any registered dependency
- `registerHiveBox<T>(String boxName)` - Register Hive box
- `registerHiveBoxWithDefaults<T>({required String boxName, required dynamic Function() defaultData})` - Register Hive box with default data

**Registration Guidelines**:
- **Use `registerSingleton` for**: DataSources, Repositories, UseCases, Services
- **Use `registerFactory` for**: Blocs, Widgets, Controllers, Stateful components
- **Why Blocs use Factory**: Blocs maintain state and should be fresh instances for each widget to avoid state pollution

**Example Injection Setup**:
```dart
Future<void> initChatInjection() async {
  await _registerHiveBoxes();
  _registerDataSources();
  _registerRepository();
  _registerUseCases();
  _registerBloc();
}

void _registerDataSources() {
  BaseInjection.registerSingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(
      apiClient: BaseInjection.get<BaseApiClient>(),
    ),
  );
}

void _registerRepository() {
  BaseInjection.registerSingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: BaseInjection.get<ChatRemoteDataSource>(),
      localDataSource: BaseInjection.get<ChatLocalDataSource>(),
      networkInfo: BaseInjection.get<NetworkInfo>(),
    ),
  );
}

void _registerUseCases() {
  BaseInjection.registerSingleton<GetTonesUseCase>(
    () => GetTonesUseCase(repository: BaseInjection.get<ChatRepository>()),
  );
}

void _registerBloc() {
  BaseInjection.registerFactory<ChatBloc>(
    () => ChatBloc(
      getTonesUseCase: BaseInjection.get<GetTonesUseCase>(),
      getPersonasUseCase: BaseInjection.get<GetPersonasUseCase>(),
      // ... other dependencies
    ),
  );
}
```

## Best Practices

1. **Always extend base classes** instead of implementing from scratch
2. **Use CompleteState** for complex state management
3. **Handle errors consistently** using the provided error handling methods
4. **Follow the naming conventions** established in the base classes
5. **Use the built-in helper methods** to reduce boilerplate code
6. **Test your implementations** using the base class testing utilities
7. **Document your custom implementations** when extending base classes
8. **Use proper dependency injection registration**:
   - Use `registerSingleton` for stateless services (DataSources, Repositories, UseCases)
   - Use `registerFactory` for stateful components (Blocs, Widgets, Controllers)
   - Never register Blocs as singletons to avoid state pollution
9. **Follow the dependency injection pattern** established in the base classes
10. **Use the centralized BaseInjection** for all dependency registration

## Example Project Structure

Based on the current chat feature implementation, here's how base classes are used:

```
lib/
├── core/
│   ├── presentation/base/
│   │   ├── base_widget.dart
│   │   ├── base_page.dart
│   │   ├── base_form.dart
│   │   ├── base_state.dart
│   │   └── base_bloc.dart
│   ├── data/base/
│   │   ├── base_data_source.dart
│   │   ├── base_local_data_source.dart
│   │   └── base_repository.dart
│   ├── di/
│   │   └── base_injection.dart
│   └── usecase/
│       └── base_usecase.dart
└── features/
    └── chat/
        ├── chat_injection.dart
        ├── presentation/
        │   ├── pages/
        │   │   └── chat_page.dart (extends BasePage)
        │   ├── bloc/
        │   │   ├── chat_bloc.dart (extends BaseBloc)
        │   │   ├── chat_event.dart
        │   │   └── chat_state.dart
        │   └── widgets/
        │       ├── chat_composer.dart
        │       ├── chat_widget.dart
        │       ├── tone_persona_widget.dart
        │       ├── action_tools_widget.dart
        │       ├── bottom_widget.dart
        │       ├── add_tone_textfield_widget.dart
        │       ├── copy_share_menu_widget.dart
        │       ├── delete_chip_widget.dart
        │       ├── icon_button_widget.dart
        │       ├── loading_dots.dart
        │       ├── menu_item.dart
        │       ├── microphone_widget.dart
        │       └── speech_bubble_painter.dart
        ├── data/
        │   ├── datasources/
        │   │   ├── chat_remote_data_source.dart (extends BaseDataSource)
        │   │   └── chat_local_data_source.dart (implements ChatLocalDataSource)
        │   ├── repositories/
        │   │   └── chat_repository_impl.dart (extends BaseRepository)
        │   └── models/
        │       ├── chat_message_model.dart
        │       ├── persona/
        │       │   └── persona_model.dart
        │       └── tone/
        │           └── tone_model.dart
        └── domain/
            ├── entities/
            │   ├── chat_message_entity.dart
            │   ├── persona_entity.dart
            │   └── tone_entity.dart
            ├── repositories/
            │   └── chat_repository.dart
            └── usecases/
                ├── get_messages_usecase.dart (extends BaseUseCase)
                ├── get_tones_usecase.dart (extends BaseUseCase)
                ├── get_personas_usecase.dart (extends BaseUseCase)
                ├── add_tone_usecase.dart (extends BaseUseCase)
                ├── add_persona_usecase.dart (extends BaseUseCase)
                ├── add_tones_usecase.dart (extends BaseUseCase)
                ├── add_personas_usecase.dart (extends BaseUseCase)
                ├── delete_tone_usecase.dart (extends BaseUseCase)
                ├── delete_persona_usecase.dart (extends BaseUseCase)
                ├── clear_messages_usecase.dart (extends BaseUseCase)
                ├── proofread_usecase.dart (extends BaseUseCase)
                └── tone_persona_usecase.dart (extends BaseUseCase)
```

### Key Base Class Usage in Chat Feature:

1. **ChatPage extends BasePage** - Provides navigation, dialogs, and loading overlays
2. **ChatBloc extends BaseBloc** - Provides error handling and state management
3. **ChatRemoteDataSource extends BaseDataSource** - Provides API calls with retry logic
4. **ChatRepositoryImpl extends BaseRepository** - Provides local/remote data coordination
5. **All UseCases extend BaseUseCase** - Provides consistent error handling
6. **BaseInjection** - Provides centralized dependency injection with proper registration methods

### Dependency Injection Pattern in Chat Feature:

- **Singletons**: DataSources, Repositories, UseCases (stateless services)
- **Factories**: Blocs (stateful components that need fresh instances)
- **Hive Boxes**: Local storage with default data initialization

This structure demonstrates how base classes create a consistent architecture across the entire chat feature while reducing boilerplate code and ensuring proper dependency management.
