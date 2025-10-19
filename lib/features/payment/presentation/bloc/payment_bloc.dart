import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';

part 'payment_event.dart';
part 'payment_state.dart';

/// Bloc for handling payment-related events and state.
/// Extend this class to implement payment logic and event handling.
class PaymentBloc extends BaseBloc<PaymentEvent, PaymentState> {
  /// Initializes the PaymentBloc with the initial state.
  PaymentBloc() : super(PaymentInitial()) {
    // Registers a handler for all PaymentEvent types.
    on<PaymentEvent>((event, emit) {
      // TODO: Implement event handler
    });
  }
}