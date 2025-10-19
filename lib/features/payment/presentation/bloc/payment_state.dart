part of 'payment_bloc.dart';

/// Abstract base class for all payment states.
/// Extend this class to define specific payment-related states.
abstract class PaymentState extends BaseState {
  /// Constructor for PaymentState.
  const PaymentState();  
}

/// Initial state for the payment bloc.
/// Represents the default state before any payment actions.
class PaymentInitial extends PaymentState {}