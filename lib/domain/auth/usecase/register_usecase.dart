import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/auth/entities/user.dart';
import 'package:shose_store/domain/auth/repository/auth_repository.dart';
import 'package:shose_store/domain/failure/failure.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<Either<Failure, User>> call(
    String fullName,
    String email,
    String password,
  ) async {
    return await repository.register(fullName, email, password);
  }
}
