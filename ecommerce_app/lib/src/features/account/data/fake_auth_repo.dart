import 'package:ecommerce_app/src/models/app_user.dart';
import 'package:ecommerce_app/src/utils/in_memory_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FakeAuthRepository {

  final _authState = InMemoryStore<AppUser?>(null);
  
  Stream<AppUser?> authStateChanges() => _authState.stream;
  AppUser? get currentUser => _authState.value;

  Future<void> signInWithEmailAndPassword(String email, String password) async{
    // await Future.delayed(Duration(seconds: 3));
    // throw Exception('signout failed');
    if (currentUser == null){
      _authenticate(email, password);
    }
  }
  Future<void> createUserWithEmailAndPassword(String email, String password) async{
    if (currentUser == null){
      _authenticate(email, password);
    }
  }

  Future<void> signOut() async{
    _authState.value = null;
  }

  Future<void> _authenticate(String email, String password) async{
    _authState.value = AppUser(uid: email.split('').reversed.join(), email: email);
  }

  void dispose() => _authState.close();
}

final authRepositoryProvider = Provider<FakeAuthRepository>((ref) {
  return FakeAuthRepository();
});

final authStateChangesProvider = StreamProvider.autoDispose<AppUser?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges();
});