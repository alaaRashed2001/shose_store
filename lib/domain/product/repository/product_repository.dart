import 'package:dartz/dartz.dart';
import 'package:shose_store/domain/failure/failure.dart';
import 'package:shose_store/domain/product/entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getAllProducts();
  Future<Either<Failure, Product>> getProductById(int id);
}
