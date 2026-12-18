import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../../domain/entities/customer_details.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl();

  @override
  Future<Result<Order>> placeOrder({
    required CustomerDetails customerDetails,
    required List<CartItem> items,
    required double totalAmount,
  }) async {
    if (items.isEmpty) {
      return const FailureResult(
        UnexpectedFailure('Cannot place an order with an empty cart.'),
      );
    }

    await Future<void>.delayed(const Duration(milliseconds: 500));

    final now = DateTime.now();
    final orderId =
        'ORD-${(now.millisecondsSinceEpoch % 1000000).toString().padLeft(6, '0')}';

    return Success(
      Order(
        orderId: orderId,
        customerDetails: customerDetails,
        items: List<CartItem>.unmodifiable(items),
        totalAmount: totalAmount,
        createdAt: now,
      ),
    );
  }
}
