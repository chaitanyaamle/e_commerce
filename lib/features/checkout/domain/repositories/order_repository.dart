import '../../../../core/utils/result.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../entities/customer_details.dart';
import '../entities/order.dart';

abstract interface class OrderRepository {
  Future<Result<Order>> placeOrder({
    required CustomerDetails customerDetails,
    required List<CartItem> items,
    required double totalAmount,
  });
}
