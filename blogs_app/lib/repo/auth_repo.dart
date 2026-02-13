import 'package:blogs_app/model/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepo {
  Future<Either<Failure, String>> signupnameandemail({
    required String name,
    required String email,
    required String password,
  });

    Future<Either<Failure, String>> signinnameandemail({

    required String email,
    required String password,
  });


}
