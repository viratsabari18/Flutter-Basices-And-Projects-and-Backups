import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_tdo/bloc/authevent.dart';
import 'package:flutter_cubit_tdo/bloc/authstate.dart';

class AuthManager extends Bloc<Authevent, AuthState> {
  AuthManager() : super(InitialState()) {
    on<AuthLogin>(_onLogin);
  }

  Future<void> _onLogin(
    AuthLogin event,
    Emitter<AuthState> emit,
  ) async {
    emit(LoadingState());

    await Future.delayed(const Duration(seconds: 3));

    if (event.username == "sabari" &&
        event.password == "sabari") {
      emit(AuthSuccess(text: "Login successful"));
    } else {
      emit(AuthFailure(
        errText: "Invalid credentials",
        errCode: "400",
      ));
    }
  }
}
