import 'package:ecommerce_app/src/models/app_user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FakeAuthRepository {

  Stream<AppUser?> authStateChanges() => Stream.value(null);
  AppUser? get currentUser => null;

  Future<void> signInWithEmailAndPassword(String email, String password) async{

  }
  Future<void> createUserWithEmailAndPassword(String email, String password) async{
    
  }

  Future<void> signOut(String uid) async{

  }

  Future<void> _authenticate(String email, String password) async{

  }
}

final fakeAuthRepositoryProvider = Provider<FakeAuthRepository>((ref) {
  return FakeAuthRepository();
});

final authStateChangesProvider = StreamProvider.autoDispose<AppUser?>((ref) {
  final repo = ref.watch(fakeAuthRepositoryProvider);
  return repo.authStateChanges();
});