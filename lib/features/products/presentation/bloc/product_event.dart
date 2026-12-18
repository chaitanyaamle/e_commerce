import 'package:equatable/equatable.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

final class LoadProductsRequested extends ProductEvent {
  const LoadProductsRequested();
}

final class SearchProductsChanged extends ProductEvent {
  const SearchProductsChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}
