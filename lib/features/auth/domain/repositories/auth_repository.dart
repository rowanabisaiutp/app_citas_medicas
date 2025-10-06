import 'package:app_citas/features/auth/data/models/login_response_model.dart';
import '../../../../core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginResponseModel>> login(
    String emain,
    String password,
  );

  Future<Either<Failure, Map<String, dynamic>>> register(
    Map<String, dynamic> registerData,
  );

  Future<Either<Failure, void>> logout();
}