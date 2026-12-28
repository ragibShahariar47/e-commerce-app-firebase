// ignore: library_annotations
@Timeout(Duration(milliseconds: 500))

import 'package:ecommerce_app/src/features/sign_in/email_password_sign_in_state.dart';
import 'package:ecommerce_app/src/features/sign_in/email_password_sing_in_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks.dart';

void main() {
  final testEmail = "test@test.com";
  final testPassword = "1234";

  group('submit', () {
    test('''
        given form type signIn
        when signInWithEmailAndPassword success
        then return true
        and state is AsyncData
        ''', () async {
      //setup
      final authRepository = MockAuthRepository();
      when(() => authRepository.signInWithEmailAndPassword(
          testEmail, testPassword)).thenAnswer(Future.value);
      final controller = EmailPasswordSingInController(
          formType: EmailPasswordSignInFormType.signIn,
          authRepository: authRepository);
      //expect later
      expectLater(
          controller.stream,
          emitsInOrder([
            EmailPasswordSignInState(
                formType: EmailPasswordSignInFormType.signIn,
                value: const AsyncLoading<void>()),
            predicate<EmailPasswordSignInState>((state) {
              emits(EmailPasswordSignInState(
                  formType: EmailPasswordSignInFormType.signIn,
                  value: AsyncData<void>(null)));
              return true;
            })
          ]));
      //run
      final result = await controller.submit(testEmail, testPassword);
      expect(result, true);
    });

    test('''
        given form type signIn
        when submit throws error
        then return false
        And state is AsyncError
        ''', () async {
      //setup
      final authRepository = MockAuthRepository();
      final exception = Exception('Connection Error');
      when(() => authRepository.signInWithEmailAndPassword(
          testEmail, testPassword)).thenThrow(exception);
      final controller = EmailPasswordSingInController(
          formType: EmailPasswordSignInFormType.signIn,
          authRepository: authRepository);
      //except later
      expectLater(
          controller.stream,
          emitsInOrder([
            EmailPasswordSignInState(
                formType: EmailPasswordSignInFormType.signIn,
                value: const AsyncLoading<void>()),
            predicate<EmailPasswordSignInState>((state) {
              emits(state.value.hasError);
              return true;
            })
          ]));

      // run
      final result = await controller.submit(testEmail, testPassword);
      expect(result, false);
    });
    //
    // registration
    //
    test('''
        given form type register
        when signInWithEmailAndPassword success
        then return true
        and state is AsyncData
        ''', () async {
      //setup
      final authRepository = MockAuthRepository();
      when(() => authRepository.createUserWithEmailAndPassword(
          testEmail, testPassword)).thenAnswer(Future.value);
      final controller = EmailPasswordSingInController(
          formType: EmailPasswordSignInFormType.register,
          authRepository: authRepository);
      //expect later
      expectLater(
          controller.stream,
          emitsInOrder([
            EmailPasswordSignInState(
                formType: EmailPasswordSignInFormType.register,
                value: const AsyncLoading<void>()),
            predicate<EmailPasswordSignInState>((state) {
              emits(EmailPasswordSignInState(
                  formType: EmailPasswordSignInFormType.register,
                  value: AsyncData<void>(null)));
              return true;
            })
          ]));
      //run
      final result = await controller.submit(testEmail, testPassword);
      expect(result, true);
    });

    test('''
        given form type register
        when submit throws error
        then return false
        And state is AsyncError
        ''', () async {
      //setup
      final authRepository = MockAuthRepository();
      final exception = Exception('Connection Error');
      when(() => authRepository.createUserWithEmailAndPassword(
          testEmail, testPassword)).thenThrow(exception);
      final controller = EmailPasswordSingInController(
          formType: EmailPasswordSignInFormType.register,
          authRepository: authRepository);
      //except later
      expectLater(
          controller.stream,
          emitsInOrder([
            EmailPasswordSignInState(
                formType: EmailPasswordSignInFormType.register,
                value: const AsyncLoading<void>()),
            predicate<EmailPasswordSignInState>((state) {
              emits(state.value.hasError);
              return true;
            })
          ]));

      // run
      final result = await controller.submit(testEmail, testPassword);
      expect(result, false);
    });
  });

  group('update formType', () {
    test('''
            given form Type register
            when formType signIn
            then state formType register
            ''', () {
      //setup
      final authRepository = MockAuthRepository();
      final controller = EmailPasswordSingInController(
          formType: EmailPasswordSignInFormType.signIn,
          authRepository: authRepository);
      //run
      controller.updateFormType(EmailPasswordSignInFormType.register);
      expect(
          controller.state,
          EmailPasswordSignInState(
              formType: EmailPasswordSignInFormType.register,
              value: AsyncData<void>(null)));
    });
  });
}
