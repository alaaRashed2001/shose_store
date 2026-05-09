import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/auth/repository/auth_repository.dart';
import 'package:shose_store/domain/failure/failure.dart';

class LogoutUseCase {
  final AuthRepository repository;
  LogoutUseCase(this.repository);
  Future<Either<Failure, bool>> call() async {
    return await repository.logout();
  }
}
