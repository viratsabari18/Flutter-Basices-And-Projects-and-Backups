abstract class Authstate {}

class IntialState extends Authstate {}

class LoadingState extends Authstate {}

class AuthSuccess extends Authstate {
  final String text;

  AuthSuccess({required this.text});
}

class AuthFailure extends Authstate {
  final String errText;
  final String errCode;

  AuthFailure({required this.errText, required this.errCode});
  
}
