// features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/login_response_model.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<Either<Failure, LoginResponseModel>> call(
    String email,
    String password,
  ) async {
    return await repository.login(email, password);
  }
}