abstract class AuthState {}

class InitialState extends AuthState {}

class LoadingState extends AuthState {}

class AuthSuccess extends AuthState {
  final String text;
  AuthSuccess({required this.text});
}

class AuthFailure extends AuthState {
  final String errText;
  final String errCode;
  AuthFailure({required this.errText, required this.errCode});
}
