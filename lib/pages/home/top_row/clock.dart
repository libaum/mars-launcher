import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mars_launcher/theme/theme_constants.dart';



class Clock extends StatefulWidget {
  final bool is24HourFormat;

  const Clock({Key? key, required this.is24HourFormat}) : super(key: key);

  @override
  _ClockState createState() => _ClockState();
}

class _ClockState extends State<Clock> {
  late final ClockLogic clockLogic;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    clockLogic = ClockLogic(widget.is24HourFormat);

    /// Timers stand still while the phone sleeps, so after waking the pending
    /// tick can be up to a minute late. Set the time on every return instead.
    _lifecycle = AppLifecycleListener(
      onResume: clockLogic.start,
      onPause: clockLogic.stopTimer,
    );
  }

  @override
  void didUpdateWidget(Clock oldWidget) {
    super.didUpdateWidget(oldWidget);
    clockLogic.setFormat(widget.is24HourFormat);
  }

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder<String>(
        valueListenable: clockLogic.timeNotifier,
        builder: (context, currentTime, child) {
          return Text(currentTime, style: TEXT_STYLE_TOP_ROW);
        });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    clockLogic.stopTimer();
    super.dispose();
  }
}

class ClockLogic {
  final timeNotifier = ValueNotifier("");
  Timer? _timer;
  bool _is24HourFormat;

  ClockLogic(this._is24HourFormat) {
    start();
  }

  /// Show the current time and tick on every full minute from here on.
  void start() {
    _timer?.cancel();
    _updateClock();
    final now = DateTime.now();
    final msUntilNextMinute = (60 - now.second) * 1000 - now.millisecond;
    _timer = Timer(Duration(milliseconds: msUntilNextMinute), start);
  }

  /// Called while building, so the text itself changes after the frame.
  void setFormat(bool is24HourFormat) {
    if (is24HourFormat == _is24HourFormat) return;
    _is24HourFormat = is24HourFormat;
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateClock());
  }

  void _updateClock() {
    timeNotifier.value = DateFormat(_is24HourFormat ? 'Hm' : 'jm').format(DateTime.now());
  }

  void stopTimer() {
    _timer?.cancel();
  }
}
