import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  const AuthState({
    required this.isAuthenticated,
    this.displayName,
    this.email,
  });

  const AuthState.signedOut() : this(isAuthenticated: false);

  const AuthState.signedIn({required String displayName, required String email})
    : this(isAuthenticated: true, displayName: displayName, email: email);

  final bool isAuthenticated;
  final String? displayName;
  final String? email;
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState.signedOut();
  }

  void signIn() {
    state = const AuthState.signedIn(
      displayName: 'Flymind User',
      email: 'user@flymind.app',
    );
  }

  void signOut() {
    state = const AuthState.signedOut();
  }
}
