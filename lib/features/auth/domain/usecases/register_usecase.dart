// features/auth/domain/usecases/register_usecase.dart
import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';
import '../../../../core/error/failures.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase({required this.repository});

  Future<Either<Failure, Map<String, dynamic>>> call(
    Map<String, dynamic> registerData,
  ) async {
    return await repository.register(registerData);
  }
}
