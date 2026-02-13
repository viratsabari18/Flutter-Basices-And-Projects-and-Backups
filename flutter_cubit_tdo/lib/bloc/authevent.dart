abstract class Authevent {}

class AuthLogin extends Authevent {
  final String username;
  final String password;

  AuthLogin({required this.username, required this.password});
  
}

class AuthSignup extends Authevent {
  final String username;
  final String password;

  AuthSignup({required this.username, required this.password});
  
}
