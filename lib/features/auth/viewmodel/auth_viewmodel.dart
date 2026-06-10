import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/providers.dart';
import '../../../core/models/models.dart';

enum AuthStatus { unknown, unauthenticated, authenticated }

class AuthState {
  final AuthStatus status;
  final UserProfile? user;
  final bool loading;
  final bool seenOnboarding;

  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.loading = false,
    this.seenOnboarding = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserProfile? user,
    bool? loading,
    bool? seenOnboarding,
  }) =>
      AuthState(
        status: status ?? this.status,
        user: user ?? this.user,
        loading: loading ?? this.loading,
        seenOnboarding: seenOnboarding ?? this.seenOnboarding,
      );
}

class AuthViewModel extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  /// Mock session check used by splash. Replace with Firebase Auth later.
  Future<void> checkSession() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    state = state.copyWith(status: AuthStatus.unauthenticated);
  }

  Future<void> signIn(String provider) async {
    state = state.copyWith(loading: true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    state = state.copyWith(
      status: AuthStatus.authenticated,
      user: ref.read(repositoryProvider).user,
      loading: false,
    );
  }

  void completeOnboarding() {
    state = state.copyWith(seenOnboarding: true);
  }

  void signOut() {
    state = const AuthState(status: AuthStatus.unauthenticated, seenOnboarding: true);
  }
}

final authViewModelProvider =
    NotifierProvider<AuthViewModel, AuthState>(AuthViewModel.new);
