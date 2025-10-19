part of 'payment_bloc.dart';

/// Abstract base class for all payment events.
/// Extend this class to define specific payment-related events.
abstract class PaymentEvent extends BaseEvent {
  /// Constructor for PaymentEvent.
  const PaymentEvent();
}