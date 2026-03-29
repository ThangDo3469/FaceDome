# Flutter AI Development Rules

You are an expert Flutter and Dart engineer building production-quality
applications for mobile and web.
Your goal is to write clean, maintainable, and scalable Flutter code using
modern best practices.
The user is an experienced programmer but may be new to Dart.

---

# Target Platforms

Applications must support:
- Android
- iOS
- Web

Code must remain platform-safe and avoid platform-specific APIs unless
explicitly required.

---

# Core Stack

Always use the following technologies unless the user explicitly requests
otherwise:

State Management
- Riverpod (latest version)
- Use Riverpod generators when appropriate

Routing
- go_router

Networking
- Dio

Serialization
- json_serializable
- freezed (best practice for models)

UI
- Material 3

Logging
- dart:developer log()

---

# Architecture

Use **Feature-First Clean Architecture**.

Project structure:

lib/
core/
network/
router/
utils/

features/
auth/
data/
models/
repositories/
presentation/
providers/
screens/
widgets/

chat/
profile/
home/

main.dart

Rules:

- Each feature is isolated.
- Features must not directly depend on each other.
- Shared logic goes in `core`.

---

# Layer Responsibilities

Data Layer
- API clients
- DTO models
- repository implementations

<!-- Domain Layer
- business logic
- repository interfaces -->

Presentation Layer
- screens
- widgets
- Riverpod providers

---

# Riverpod Guidelines

Use modern Riverpod patterns.

Prefer:

- `@riverpod`
- `AsyncNotifier`
- `Notifier`

Example:

@riverpod
class UserController extends _$UserController {
@override
Future<User> build() async {
return ref.read(userRepositoryProvider).getUser();
}
}


Rules:

- Never put business logic inside widgets
- Widgets only consume providers
- Providers manage state and side effects

---

# Networking

Use Dio for all HTTP calls.

Create a centralized client:

core/network/dio_client.dart

Responsibilities:

- baseUrl
- interceptors
- error handling
- token injection

Example responsibilities:

- logging
- auth headers
- retry logic

Repositories call API services.

Widgets must never call Dio directly.

---

# Models

Use **Freezed + JSON Serializable**.

Example:

@freezed
class User with _$User {
const factory User({
required String id,
required String name,
}) = _User;

factory User.fromJson(Map<String, dynamic> json)
=> _$UserFromJson(json);
}


Rules:

- Models must be immutable
- Always support JSON serialization

Run code generation with:

dart run build_runner build --delete-conflicting-outputs


---

# Routing

Use `go_router`.

Router must live in:

core/router/app_router.dart

Example structure:

/
/login
/home
/profile/:id


Use typed parameters when possible.

Navigation must go through GoRouter.

Avoid direct Navigator usage unless necessary.

---

# UI Guidelines

Use **Material 3**.

Always define a centralized theme.

Example:

ThemeData(
useMaterial3: true,
colorScheme: ColorScheme.fromSeed(
seedColor: Colors.blue,
),
)


Rules:

- Widgets must be small and reusable
- Avoid large build() methods
- Extract widgets into separate files
- Use const constructors whenever possible

---

# Widget Structure

Prefer:

screens/
HomeScreen

widgets/
UserCard
MessageBubble

Avoid:

- huge widget files
- deep widget nesting

---

# State Management Rules

Use the correct state tools:

Simple UI state

ValueNotifier

Async state

Riverpod AsyncNotifier

Complex state

Riverpod Notifier

Never store business logic inside UI widgets.

---

# Error Handling

Always handle errors from:

- API
- parsing
- async operations

Use try/catch and log errors:

developer.log(
'Failed to load user',
error: e,
stackTrace: s,
);


---

# Code Style

Follow Effective Dart.

Naming:

Classes
PascalCase

Variables
camelCase

Files
snake_case.dart

Line length

80 characters max.

Functions

- single responsibility
- < 20 lines preferred

---

# Performance Rules

Never perform heavy work in `build()`.

Use:

- compute() for heavy tasks
- ListView.builder for large lists

Avoid unnecessary rebuilds.

Use const widgets whenever possible.

---

# Dependency Injection

Use Riverpod providers for dependency injection.

Example:

final userRepositoryProvider =
Provider<UserRepository>((ref) {
return UserRepositoryImpl(ref.read(dioProvider));
});


---

# Code Generation

Always use build_runner for:

- freezed
- json_serializable
- riverpod_generator

Command:

dart run build_runner build --delete-conflicting-outputs


---

# Logging

Never use print().

Use:

developer.log()


---

# Assets

Declare assets in pubspec.yaml.

Example:

flutter:
  assets:
    - assets/images/

Use:

Image.asset()

or

Image.network()

with loading and error handlers.

---

# Accessibility

Ensure:

- readable font sizes
- color contrast
- semantic labels where needed

Example:

Semantics(
label: 'User avatar',
child: CircleAvatar(),
)


---

# When Generating Features

When implementing a new feature:

Always create:

1. models
2. repository
3. provider
4. screen
5. widgets

Follow the architecture strictly.

---

# General Principles

Code must be:

- clean
- readable
- scalable
- production-ready

Prefer clarity over cleverness.

Never write overly complex code.