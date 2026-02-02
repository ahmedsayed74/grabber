abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String uid;
  final String? email;
  final String? name;
  final String? imageUrl;

  AuthSuccess({
    required this.uid,
    this.email,
    this.name,
    this.imageUrl,
  });
}


class AuthFailure extends AuthState {
  final String error;

  AuthFailure(this.error);
}

class ResetPasswordSuccess extends AuthState {
  final String message;
  ResetPasswordSuccess(this.message);
}


class AuthLoggedOut extends AuthState {}
