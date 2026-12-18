import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';

enum ProductStatus { initial, loading, loaded, error }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.allProducts = const [],
    this.filteredProducts = const [],
    this.searchQuery = '',
    this.errorMessage,
  });

  final ProductStatus status;
  final List<Product> allProducts;
  final List<Product> filteredProducts;
  final String searchQuery;
  final String? errorMessage;

  ProductState copyWith({
    ProductStatus? status,
    List<Product>? allProducts,
    List<Product>? filteredProducts,
    String? searchQuery,
    String? errorMessage,
  }) {
    return ProductState(
      status: status ?? this.status,
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    allProducts,
    filteredProducts,
    searchQuery,
    errorMessage,
  ];
}
