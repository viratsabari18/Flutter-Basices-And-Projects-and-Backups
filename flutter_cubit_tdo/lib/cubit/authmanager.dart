import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_tdo/cubit/authstate.dart';

class Authmanager extends Cubit<Authstate> {
  Authmanager() : super(IntialState());

  Future<void> login(String name, String password) async {
    emit(LoadingState()); 

    await Future.delayed(const Duration(seconds: 3));

    if (name == "sabari" && password == "sabari") {
      emit(AuthSuccess(text: "login successfully"));
    } else {
      emit(AuthFailure(errText: "error while login", errCode: "400"));
    }
  }

  Future<void> signup(String name, String password) async {
    emit(LoadingState());

    await Future.delayed(const Duration(seconds: 3));

    if (name.isNotEmpty && password.isNotEmpty) {
      emit(AuthSuccess(text: "signup successfully"));
    } else {
      emit(AuthFailure(errText: "error while signup", errCode: "400"));
    }
  }
}
