// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthDataSource {
  Future<String> Signup({
    required String name,
    required String email,
    required String password,
  });

  Future<String> Signin({required String name, required String password});
}

class AuthDataSourceImpl implements AuthDataSource {
  final SupabaseClient supabaseClient;
  const AuthDataSourceImpl({required this.supabaseClient});
  @override
  Future<String> Signin({required String name, required String password}) {
    throw Exception();
  }

  @override
  Future<String> Signup({
    required String name,
    required String email,
    required String password,
  }) async {
    Map<String, dynamic> username = {"user_name": name};
    try {
      final result = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: username,
      );
      if (result != null) {
        return result.user!.id;
      } else {
        throw Exception("result is coming in empty $result");
      }
    } catch (e) {
      throw Exception("can't store data $e");
    }
  }
}
