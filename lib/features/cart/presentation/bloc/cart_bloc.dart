import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartProductAdded>(_onProductAdded);
    on<CartProductRemoved>(_onProductRemoved);
    on<CartItemQuantityIncreased>(_onQuantityIncreased);
    on<CartItemQuantityDecreased>(_onQuantityDecreased);
    on<CartCleared>(_onCartCleared);
  }

  void _onProductAdded(CartProductAdded event, Emitter<CartState> emit) {
    final items = List<CartItem>.from(state.items);
    final index = items.indexWhere(
      (item) => item.product.id == event.product.id,
    );

    if (index >= 0) {
      final existing = items[index];
      items[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      items.add(CartItem(product: event.product, quantity: 1));
    }

    emit(CartState(items: List<CartItem>.unmodifiable(items)));
  }

  void _onProductRemoved(CartProductRemoved event, Emitter<CartState> emit) {
    final items = state.items
        .where((item) => item.product.id != event.productId)
        .toList(growable: false);
    emit(CartState(items: items));
  }

  void _onQuantityIncreased(
    CartItemQuantityIncreased event,
    Emitter<CartState> emit,
  ) {
    final items = state.items
        .map((item) {
          if (item.product.id == event.productId) {
            return item.copyWith(quantity: item.quantity + 1);
          }
          return item;
        })
        .toList(growable: false);

    emit(CartState(items: items));
  }

  void _onQuantityDecreased(
    CartItemQuantityDecreased event,
    Emitter<CartState> emit,
  ) {
    final items = <CartItem>[];
    for (final item in state.items) {
      if (item.product.id == event.productId) {
        if (item.quantity > 1) {
          items.add(item.copyWith(quantity: item.quantity - 1));
        }
      } else {
        items.add(item);
      }
    }

    emit(CartState(items: List<CartItem>.unmodifiable(items)));
  }

  void _onCartCleared(CartCleared event, Emitter<CartState> emit) {
    emit(const CartState());
  }
}
