import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/user_model.dart';

class AuthRepository {
  UserModel? _currentUser;

  bool get isLoggedIn => _currentUser != null;

  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    _currentUser = UserModel(
      id: 'usr_123',
      name: 'John Doe',
      email: email,
      bloodGroup: 'O+',
      age: 30,
      emergencyContact: '+1234567890',
    );
    return _currentUser;
  }

  Future<UserModel?> signUp(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    _currentUser = UserModel(
      id: 'usr_124',
      name: name,
      email: email,
    );
    return _currentUser;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repository.login(email, password);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> signUp(String name, String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await _repository.signUp(name, email, password);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    try {
      await _repository.logout();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final authStateProvider = StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});
