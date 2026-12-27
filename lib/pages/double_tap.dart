import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/theme/theme_manager.dart';

/// Recognises a double tap from plain taps.
///
/// Never use `GestureDetector.onDoubleTap` around tappable content: it holds
/// the gesture arena open for 300 ms after every tap, so each button below it
/// fires that much later. A plain tap handler loses to the button at once and
/// only sees taps on empty space.
class DoubleTapTracker {
  DateTime? _lastTime;
  Offset? _lastPosition;

  /// Feed every tap; true when it completes a double tap.
  bool isDoubleTap(TapUpDetails details) {
    final now = DateTime.now();
    final time = _lastTime;
    final position = _lastPosition;
    if (time != null &&
        position != null &&
        now.difference(time) < kDoubleTapTimeout &&
        (details.globalPosition - position).distance < kDoubleTapSlop) {
      _lastTime = _lastPosition = null;
      return true;
    }
    _lastTime = now;
    _lastPosition = details.globalPosition;
    return false;
  }
}

/// Double tap on empty space toggles the theme; buttons inside [child] react
/// without delay. [onTap] sees every tap on empty space.
class DoubleTapThemeToggle extends StatefulWidget {
  final VoidCallback? onTap;
  final Widget child;

  const DoubleTapThemeToggle({super.key, this.onTap, required this.child});

  @override
  State<DoubleTapThemeToggle> createState() => _DoubleTapThemeToggleState();
}

class _DoubleTapThemeToggleState extends State<DoubleTapThemeToggle> {
  final _doubleTap = DoubleTapTracker();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) {
        widget.onTap?.call();
        if (_doubleTap.isDoubleTap(details)) getIt<ThemeManager>().toggleTheme();
      },
      child: widget.child,
    );
  }
}
