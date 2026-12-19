import 'package:test/test.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

void main() {
  // This is an example test that uses the `withServerpod` test helper.
  // `withServerpod` enables you to call your endpoints directly from the test like regular functions.
  // Note that after adding or modifying an endpoint, you will need to run
  // `serverpod generate` to update the test tools code.
  // Refer to the docs for more information on how to use the test helper.
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    const testUserId = '550e8400-e29b-41d4-a716-446655440000';

    group('when authenticated', () {
      final authenticatedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          testUserId,
          {},
        ),
      );

      test(
        'when calling `hello` with name then returned greeting includes name',
        () async {
          final greeting = await endpoints.greeting.hello(
            authenticatedSession,
            'Bob',
          );
          expect(greeting.message, 'Hello Bob');
        },
      );
    });

    group('when unauthenticated', () {
      final unauthenticatedSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.unauthenticated(),
      );

      test('when calling `hello` then throws unauthenticated', () async {
        await expectLater(
          endpoints.greeting.hello(unauthenticatedSession, 'Bob'),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      });
    });
  });
}
