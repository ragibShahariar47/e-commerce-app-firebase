import 'package:ecommerce_app/src/features/account/data/fake_auth_repo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class AccountScreenController extends StateNotifier<AsyncValue<void>> {
  AccountScreenController({required this.authRepository})
      : super(const AsyncValue.data(null));

  final FakeAuthRepository authRepository;

  Future<void> signOut() async {
    state = AsyncLoading();
    state = await AsyncValue.guard(() => authRepository.signOut());
  }
}

final accountScreenControllerProvider = StateNotifierProvider.autoDispose<
    AccountScreenController, AsyncValue<void>>((ref) {
      final repo = ref.watch(authRepositoryProvider);
      return AccountScreenController(authRepository: repo);
    });
