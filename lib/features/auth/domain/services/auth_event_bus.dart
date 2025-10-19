import 'dart:async';

import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';

/// A simple Event Bus for propagating [AuthEvent]s across the app.
/// 
/// - It uses a [StreamController] with `broadcast` so that multiple listeners 
///   can subscribe to the stream at the same time.
/// - This allows different parts of the app to react to authentication events 
///   (e.g., login, logout, token refresh) without requiring direct coupling.
class AuthEventBus {
  // A broadcast StreamController so multiple listeners can subscribe.
  final _controller = StreamController<AuthEvent>.broadcast();

  /// Exposes the stream of auth events so widgets/blocs can listen.
  Stream<AuthEvent> get stream => _controller.stream;

  /// Adds a new [AuthEvent] to the stream.
  void add(AuthEvent event) => _controller.add(event);
}
