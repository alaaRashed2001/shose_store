import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/failure/failure.dart';
import 'package:shose_store/domain/product/entities/product.dart';
import 'package:shose_store/domain/product/repository/product_repository.dart';

class GetAllProductsUseCase {
  final ProductRepository repository;
  GetAllProductsUseCase(this.repository);
  Future<Either<Failure, List<Product>>> call() async {
    return await repository.getAllProducts();
  }
}
