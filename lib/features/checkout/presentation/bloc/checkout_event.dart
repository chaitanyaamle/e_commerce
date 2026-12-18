import 'package:equatable/equatable.dart';

import '../../../cart/domain/entities/cart_item.dart';
import '../../domain/entities/customer_details.dart';

sealed class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object?> get props => [];
}

final class CheckoutSubmitted extends CheckoutEvent {
  const CheckoutSubmitted({
    required this.customerDetails,
    required this.items,
    required this.totalAmount,
  });

  final CustomerDetails customerDetails;
  final List<CartItem> items;
  final double totalAmount;

  @override
  List<Object?> get props => [customerDetails, items, totalAmount];
}

final class CheckoutReset extends CheckoutEvent {
  const CheckoutReset();
}
