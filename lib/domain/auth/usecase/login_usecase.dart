import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/auth/entities/user.dart';
import 'package:shose_store/domain/auth/repository/auth_repository.dart';
import 'package:shose_store/domain/failure/failure.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<Either<Failure, User>> call(String email, String password) async {
    return await repository.login(email, password);
  }
}
