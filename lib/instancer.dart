/// A simple and flexible factory registry for Dart.
///
/// Instancer provides an easy way to register factory functions and create
/// instances of registered types. Perfect for dependency injection, prototyping,
/// configuration management, and testing.
///
/// ## Features
///
/// * **Simple API**: Just 5 intuitive methods to learn
/// * **Type-safe**: Full generic type support
/// * **Lightweight**: Zero dependencies
/// * **Flexible**: Register any factory function
/// * **Testable**: Easy to clear and reset for testing
///
/// ## Quick Start
///
/// ```dart
/// import 'package:instancer/instancer.dart';
///
/// // 1. Register a factory
/// Instancer.register<User>(() => User(name: 'Guest'));
///
/// // 2. Create instances
/// final user = Instancer.create<User>();
/// ```
///
/// ## Basic Usage
///
/// Register factory functions for your types:
///
/// ```dart
/// class AppConfig {
///   final String apiUrl;
///   final bool debugMode;
///
///   AppConfig({required this.apiUrl, required this.debugMode});
/// }
///
/// // Register the factory
/// Instancer.register<AppConfig>(
///   () => AppConfig(
///     apiUrl: 'https://api.example.com',
///     debugMode: false,
///   ),
/// );
///
/// // Create instances anywhere
/// final config = Instancer.create<AppConfig>();
/// print(config.apiUrl); // https://api.example.com
/// ```
///
/// ## Dependency Injection
///
/// Use Instancer for simple dependency injection:
///
/// ```dart
/// class Database {
///   void query(String sql) => print('Query: $sql');
/// }
///
/// class UserRepository {
///   final Database db;
///   UserRepository({required this.db});
/// }
///
/// // Register dependencies
/// Instancer.register<Database>(() => Database());
/// Instancer.register<UserRepository>(
///   () => UserRepository(db: Instancer.create<Database>()),
/// );
///
/// // Use them
/// final repo = Instancer.create<UserRepository>();
/// ```
///
/// ## Testing
///
/// Easily swap implementations for testing:
///
/// ```dart
/// void main() {
///   setUp(() {
///     // Register mock for tests
///     Instancer.register<ApiClient>(() => MockApiClient());
///   });
///
///   test('api call works', () {
///     final client = Instancer.create<ApiClient>();
///     // Test with mock...
///   });
///
///   tearDown(() {
///     Instancer.clear(); // Clean up
///   });
/// }
/// ```
///
/// ## API Overview
///
/// * [Instancer.register] - Register a factory function for a type
/// * [Instancer.create] - Create a new instance of a registered type
/// * [Instancer.isRegistered] - Check if a type is registered
/// * [Instancer.unregister] - Remove a registered factory
/// * [Instancer.clear] - Remove all registered factories
/// * [Instancer.count] - Get the number of registered factories
///
/// See the [Instancer] class for detailed API documentation.
library;

export 'src/instancer_base.dart';
