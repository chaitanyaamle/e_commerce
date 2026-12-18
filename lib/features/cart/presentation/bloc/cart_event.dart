import 'package:equatable/equatable.dart';

import '../../../products/domain/entities/product.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

final class CartProductAdded extends CartEvent {
  const CartProductAdded(this.product);

  final Product product;

  @override
  List<Object?> get props => [product];
}

final class CartProductRemoved extends CartEvent {
  const CartProductRemoved(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartItemQuantityIncreased extends CartEvent {
  const CartItemQuantityIncreased(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartItemQuantityDecreased extends CartEvent {
  const CartItemQuantityDecreased(this.productId);

  final int productId;

  @override
  List<Object?> get props => [productId];
}

final class CartCleared extends CartEvent {
  const CartCleared();
}
