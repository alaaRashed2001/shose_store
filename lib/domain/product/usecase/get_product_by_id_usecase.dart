import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/failure/failure.dart';
import 'package:shose_store/domain/product/entities/product.dart';
import 'package:shose_store/domain/product/repository/product_repository.dart';

class GetProductByIdUseCase {
  final ProductRepository repository;
  GetProductByIdUseCase(this.repository);
  Future<Either<Failure, Product>> call(int id) async {
    return await repository.getProductById(id);
  }
}
