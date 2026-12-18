import 'package:equatable/equatable.dart';

import '../../../cart/domain/entities/cart_item.dart';
import 'customer_details.dart';

class Order extends Equatable {
  const Order({
    required this.orderId,
    required this.customerDetails,
    required this.items,
    required this.totalAmount,
    required this.createdAt,
  });

  final String orderId;
  final CustomerDetails customerDetails;
  final List<CartItem> items;
  final double totalAmount;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
    orderId,
    customerDetails,
    items,
    totalAmount,
    createdAt,
  ];
}
