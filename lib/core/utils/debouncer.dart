import 'dart:async';
import 'dart:ui';

/// A utility class that prevents a function from being called too frequently.
/// 
/// The function will only execute after the specified [milliseconds] 
/// have passed since the last call to [run].  
/// 
/// Example:
/// ```dart
/// final debouncer = Debouncer(milliseconds: 500);
/// 
/// // Will only execute once, 500ms after the last call.
/// debouncer.run(() {
///   print("Action executed!");
/// });
/// ```
class Debouncer {
  /// Creates a [Debouncer] with a delay in [milliseconds].
  Debouncer({this.milliseconds = 500});

  /// Delay duration before executing the action.
  final int milliseconds;

  /// Internal timer used to track the delay.
  Timer? _timer;

  /// Runs the [action] after [milliseconds] delay.  
  /// 
  /// If [run] is called again before the delay finishes, the previous timer
  /// is canceled and restarted. This ensures only the latest action executes.
  void run(VoidCallback action) {
    cancel();
    _timer = Timer(
      Duration(milliseconds: milliseconds),
      action,
    );
  }

  /// Cancels the current debounce timer, if active.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }
}
