import '../../../../core/utils/result.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../entities/customer_details.dart';
import '../entities/order.dart';
import '../repositories/order_repository.dart';

class PlaceOrder {
  const PlaceOrder(this._repository);

  final OrderRepository _repository;

  Future<Result<Order>> call({
    required CustomerDetails customerDetails,
    required List<CartItem> items,
    required double totalAmount,
  }) {
    return _repository.placeOrder(
      customerDetails: customerDetails,
      items: items,
      totalAmount: totalAmount,
    );
  }
}
