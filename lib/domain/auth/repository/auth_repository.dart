import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/auth/entities/user.dart';
import 'package:shose_store/domain/failure/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, User>> register(
    String fullName,
    String email,
    String password,
  );
  Future<Either<Failure, bool>> logout();
}
