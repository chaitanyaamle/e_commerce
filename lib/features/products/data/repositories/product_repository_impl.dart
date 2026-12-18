import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl({required this._remoteDataSource});

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<Product>>> getProducts() async {
    try {
      final products = await _remoteDataSource.fetchProducts();
      return Success(products);
    } on ServerException catch (error) {
      return FailureResult(ServerFailure(error.message));
    } catch (error) {
      return FailureResult(UnexpectedFailure(error.toString()));
    }
  }
}
