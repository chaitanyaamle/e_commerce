import 'package:equatable/equatable.dart';

import '../../domain/entities/order.dart';

enum CheckoutStatus { initial, submitting, success, failure }

class CheckoutState extends Equatable {
  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.order,
    this.errorMessage,
  });

  final CheckoutStatus status;
  final Order? order;
  final String? errorMessage;

  CheckoutState copyWith({
    CheckoutStatus? status,
    Order? order,
    String? errorMessage,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      order: order ?? this.order,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, order, errorMessage];
}
