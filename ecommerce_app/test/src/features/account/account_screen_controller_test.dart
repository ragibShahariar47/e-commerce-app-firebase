@Timeout(Duration(milliseconds: 500))
library;


import 'package:ecommerce_app/src/features/account/account_screen_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks.dart';


void main() {
  late MockAuthRepository authRepository;
  late AccountScreenController controller;
  setUp(() {
    authRepository = MockAuthRepository();
    controller = AccountScreenController(authRepository: authRepository);
  });
  test('initial state async data', () {
    verifyNever(() => authRepository.signOut());
    expect(controller.state, AsyncData<void>(null));
  });

  test('sign out success', () async {
    // setup
    when(authRepository.signOut).thenAnswer((_) => Future.value());
    // expect later
    expectLater(controller.stream,
        emitsInOrder(const [AsyncLoading<void>(), AsyncData<void>(null)]));

    // run
    await controller.signOut();
    // verify
    verify(authRepository.signOut).called(1);
    expect(controller.state, AsyncData<void>(null));
  }, );

  test('signout failure', () async {
    //setup
    final exception = Exception('Connection failed');
    when(authRepository.signOut).thenThrow(exception);
    // expacet later
    expectLater(
        controller.stream,
        emitsInOrder([
          const AsyncLoading<void>(),
          predicate<AsyncValue<void>>((value) {
            expect(value.hasError, true);
            return true;
          })
        ]));
    //run
    await controller.signOut();
    verify(authRepository.signOut).called(1);
  }, );
}
