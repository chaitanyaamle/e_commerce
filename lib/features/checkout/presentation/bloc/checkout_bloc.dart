import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/entities/order.dart';
import '../../domain/usecases/place_order.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc({required PlaceOrder placeOrder})
    : _placeOrder = placeOrder,
      super(const CheckoutState()) {
    on<CheckoutSubmitted>(_onCheckoutSubmitted);
    on<CheckoutReset>(_onCheckoutReset);
  }

  final PlaceOrder _placeOrder;

  Future<void> _onCheckoutSubmitted(
    CheckoutSubmitted event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutStatus.submitting, errorMessage: null));

    final result = await _placeOrder(
      customerDetails: event.customerDetails,
      items: event.items,
      totalAmount: event.totalAmount,
    );

    switch (result) {
      case Success<Order>(:final data):
        emit(
          state.copyWith(
            status: CheckoutStatus.success,
            order: data,
            errorMessage: null,
          ),
        );
      case FailureResult<Order>(:final failure):
        emit(
          state.copyWith(
            status: CheckoutStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }

  void _onCheckoutReset(CheckoutReset event, Emitter<CheckoutState> emit) {
    emit(const CheckoutState());
  }
}
