---
name: Bug Report
about: Report a bug in Instancer
title: '[BUG] '
labels: bug
assignees: ''

---

## Bug Description
A clear description of what the bug is.

## To Reproduce
```dart
// Your code that reproduces the issue
Instancer.register<MyClass>(() => MyClass());
final instance = Instancer.create<MyClass>();
```

## Expected Behavior
What you expected to happen.

## Actual Behavior
What actually happened.

## Environment
- Instancer version: [e.g. 1.0.0]
- Dart SDK version: [e.g. 3.2.0]
- Platform: [e.g. Flutter, Dart CLI, Web]
- OS: [e.g. macOS, Windows, Linux]

## Additional Context
Any other relevant information.
