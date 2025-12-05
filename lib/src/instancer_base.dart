/// A simple and flexible factory registry for creating instances of registered types.
///
/// Use [Instancer] to register factory functions that can create instances of your classes.
/// This is useful for dependency injection, prototyping, or any scenario where you need
/// to create instances dynamically.
class Instancer {
  /// Internal registry storing factory functions for each type
  static final Map<Type, Function> _factories = {};

  /// Registers a factory function for type [T].
  ///
  /// The [factory] function will be called each time [create] is invoked for type [T].
  ///
  /// Example:
  /// ```dart
  /// Instancer.register<User>(() => User(name: 'Guest'));
  /// ```
  static void register<T>(T Function() factory) {
    _factories[T] = factory;
  }

  /// Registers multiple factory functions at once.
  ///
  /// The [factories] map should have types as keys and factory functions as values.
  /// Example:
  /// ```dart
  /// Instancer.registerAll({
  ///   User: () => User(name: 'Guest'),
  ///   Product: () => Product(title: 'Sample'),
  /// });
  /// ```
  static void registerAll(Map<Type, Function> factories) {
    _factories.addAll(factories);
  }

  /// Creates a new instance of type [T] using the registered factory.
  ///
  /// Throws [StateError] if no factory is registered for type [T].
  ///
  /// Example:
  /// ```dart
  /// final user = Instancer.create<User>();
  /// ```
  static T create<T>() {
    final factory = _factories[T];

    if (factory == null) {
      throw StateError(
        'No factory registered for type $T. '
        'Call Instancer.register<$T>() first.',
      );
    }

    return factory() as T;
  }

  /// Checks if a factory is registered for type [T].
  ///
  /// Returns `true` if the type is registered, `false` otherwise.
  static bool isRegistered<T>() {
    return _factories.containsKey(T);
  }

  /// Unregisters the factory for type [T].
  ///
  /// Returns `true` if a factory was removed, `false` if none existed.
  static bool unregister<T>() {
    return _factories.remove(T) != null;
  }

  /// Clears all registered factories.
  ///
  /// Useful for testing or resetting the registry state.
  static void clear() {
    _factories.clear();
  }

  /// Returns the number of registered factories.
  static int get count => _factories.length;
}

// ============================================================================
// Example Usage
// ============================================================================

class Book {
  final String title;
  final String author;

  Book({required this.title, this.author = 'Unknown'});

  @override
  String toString() => 'Book: $title by $author';
}

class User {
  final String name;
  final int age;

  User({required this.name, this.age = 0});

  @override
  String toString() => 'User: $name, age $age';
}
