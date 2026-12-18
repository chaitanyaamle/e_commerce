import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({required GetProducts getProducts})
    : _getProducts = getProducts,
      super(const ProductState()) {
    on<LoadProductsRequested>(_onLoadProductsRequested);
    on<SearchProductsChanged>(_onSearchProductsChanged);
  }

  final GetProducts _getProducts;

  Future<void> _onLoadProductsRequested(
    LoadProductsRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, errorMessage: null));

    final result = await _getProducts();
    switch (result) {
      case Success<List<Product>>(:final data):
        emit(
          state.copyWith(
            status: ProductStatus.loaded,
            allProducts: data,
            filteredProducts: _filterProducts(data, state.searchQuery),
            errorMessage: null,
          ),
        );
      case FailureResult<List<Product>>(:final failure):
        emit(
          state.copyWith(
            status: ProductStatus.error,
            errorMessage: failure.message,
          ),
        );
    }
  }

  void _onSearchProductsChanged(
    SearchProductsChanged event,
    Emitter<ProductState> emit,
  ) {
    final query = event.query;
    emit(
      state.copyWith(
        searchQuery: query,
        filteredProducts: _filterProducts(state.allProducts, query),
      ),
    );
  }

  List<Product> _filterProducts(List<Product> products, String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return products;
    return products
        .where(
          (product) =>
              product.title.toLowerCase().contains(normalized) ||
              product.category.toLowerCase().contains(normalized),
        )
        .toList();
  }
}
