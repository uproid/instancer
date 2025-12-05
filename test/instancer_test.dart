import 'package:instancer/instancer.dart';
import 'package:test/test.dart';

// Test classes
class TestUser {
  final String name;
  final int age;

  TestUser({required this.name, required this.age});
}

class TestProduct {
  final String title;

  TestProduct({required this.title});
}

void main() {
  group('Instancer', () {
    setUp(() {
      // Clean up before each test
      Instancer.clear();
    });

    group('register and create', () {
      test('should register and create instances', () {
        Instancer.register<TestUser>(() => TestUser(name: 'John', age: 25));

        final user = Instancer.create<TestUser>();

        expect(user.name, equals('John'));
        expect(user.age, equals(25));
      });

      test('should create new instances on each call', () {
        Instancer.register<TestUser>(() => TestUser(name: 'Jane', age: 30));

        final user1 = Instancer.create<TestUser>();
        final user2 = Instancer.create<TestUser>();

        expect(identical(user1, user2), isFalse);
        expect(user1.name, equals(user2.name));
      });

      test('should throw StateError when type not registered', () {
        expect(() => Instancer.create<TestUser>(), throwsA(isA<StateError>()));
      });

      test('should allow re-registration with different factory', () {
        Instancer.register<TestUser>(() => TestUser(name: 'First', age: 10));

        var user = Instancer.create<TestUser>();
        expect(user.name, equals('First'));

        // Re-register with different factory
        Instancer.register<TestUser>(() => TestUser(name: 'Second', age: 20));

        user = Instancer.create<TestUser>();
        expect(user.name, equals('Second'));
        expect(user.age, equals(20));
      });
    });

    group('isRegistered', () {
      test('should return true for registered types', () {
        Instancer.register<TestUser>(() => TestUser(name: 'Test', age: 0));

        expect(Instancer.isRegistered<TestUser>(), isTrue);
      });

      test('should return false for unregistered types', () {
        expect(Instancer.isRegistered<TestProduct>(), isFalse);
      });
    });

    group('unregister', () {
      test('should remove registered factory', () {
        Instancer.register<TestUser>(() => TestUser(name: 'Test', age: 0));

        expect(Instancer.isRegistered<TestUser>(), isTrue);

        final removed = Instancer.unregister<TestUser>();

        expect(removed, isTrue);
        expect(Instancer.isRegistered<TestUser>(), isFalse);
      });

      test('should return false when unregistering non-existent type', () {
        final removed = Instancer.unregister<TestUser>();

        expect(removed, isFalse);
      });
    });

    group('clear', () {
      test('should remove all registered factories', () {
        Instancer.register<TestUser>(() => TestUser(name: 'User', age: 0));
        Instancer.register<TestProduct>(() => TestProduct(title: 'Product'));

        expect(Instancer.count, equals(2));

        Instancer.clear();

        expect(Instancer.count, equals(0));
        expect(Instancer.isRegistered<TestUser>(), isFalse);
        expect(Instancer.isRegistered<TestProduct>(), isFalse);
      });
    });

    group('count', () {
      test('should return correct number of registered factories', () {
        expect(Instancer.count, equals(0));

        Instancer.register<TestUser>(() => TestUser(name: 'User', age: 0));
        expect(Instancer.count, equals(1));

        Instancer.register<TestProduct>(() => TestProduct(title: 'Product'));
        expect(Instancer.count, equals(2));

        Instancer.unregister<TestUser>();
        expect(Instancer.count, equals(1));
      });
    });

    group('complex scenarios', () {
      test('should handle factories with state', () {
        var counter = 0;
        Instancer.register<int>(() => counter++);

        expect(Instancer.create<int>(), equals(0));
        expect(Instancer.create<int>(), equals(1));
        expect(Instancer.create<int>(), equals(2));
      });

      test('should handle factories with dependencies', () {
        Instancer.register<TestProduct>(() => TestProduct(title: 'Book'));

        Instancer.register<TestUser>(() {
          // This factory depends on another registered type
          final product = Instancer.create<TestProduct>();
          return TestUser(name: 'User with ${product.title}', age: 25);
        });

        final user = Instancer.create<TestUser>();
        expect(user.name, equals('User with Book'));
      });
    });
  });
}
