import 'dart:async';

import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mars_launcher/services/permission_service.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/strings.dart';
import 'package:permission_handler/permission_handler.dart';

/// The next event worth showing today, as "title (HH:mm)" or just the title
/// for an all-day event; [Strings.textCalendarEmpty] if there is none.
String describeNextEvent(List<Event> events, DateTime now) {
  final today = events.where((e) => e.start != null && (e.allDay != true || _coversDay(e, now))).toList()
    ..sort((a, b) => a.start!.compareTo(b.start!));
  if (today.isEmpty) return Strings.textCalendarEmpty;

  /// An all-day event only shows while no timed one is left.
  final next = today.firstWhere((e) => e.allDay != true, orElse: () => today.first);
  final title = next.title ?? "";
  if (next.allDay == true) return title;

  /// The plugin hands out times in the zone the event was created in; a call
  /// planned in New York has to read in the time of this phone.
  final start = DateTime.fromMillisecondsSinceEpoch(next.start!.millisecondsSinceEpoch);
  final time = "${start.hour.toString().padLeft(2, '0')}:${start.minute.toString().padLeft(2, '0')}";
  return "$title ($time)";
}

/// All-day events run from midnight to midnight UTC, so the query for the rest
/// of the local day also returns a neighbouring day's: tomorrow's in the
/// Americas, yesterday's just after midnight in Europe. Compare plain dates.
bool _coversDay(Event event, DateTime day) {
  DateTime date(DateTime d) => DateTime.utc(d.year, d.month, d.day);
  final start = date(event.start!);
  final end = event.end == null ? start : date(event.end!);
  final wanted = date(day);
  return !start.isAfter(wanted) && !(end.isBefore(start) ? start : end).isBefore(wanted);
}

class CalenderManager {
  final eventNotifier = ValueNotifier(Strings.textCalendarEmpty);
  final _deviceCalendarPlugin = DeviceCalendarPlugin();
  final permissionService = getIt<PermissionService>();
  var _calendars = <Calendar>[];
  var _lastUpdatedCalendars = DateTime.now();
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;

  CalenderManager() {
    _start();

    /// Only query while the launcher is visible, and right away on return:
    /// a query per calendar every minute behind other apps is wasted battery.
    _lifecycle = AppLifecycleListener(onResume: _start, onPause: _stop);

    /// Fast-path refresh when permission flips to granted (initial install or
    /// re-grant after revoke). Without this the user would wait up to 1min for
    /// the next timer tick.
    permissionService.permissionCalendarGranted.addListener(_onPermissionChanged);
  }

  void _start() {
    _timer?.cancel();
    updateEvents();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => updateEvents());
  }

  void _stop() => _timer?.cancel();

  void _onPermissionChanged() {
    if (permissionService.permissionCalendarGranted.value) {
      updateEvents();
    }
  }

  Future updateEvents() async {
    /// Re-check OS-level permission state on every tick so revocation in
    /// system settings is reflected without app restart.
    if (!await Permission.calendarFullAccess.isGranted) {
      eventNotifier.value = Strings.textCalendarEmpty;
      return;
    }

    DateTime now = DateTime.now();
    if (now.compareTo(_lastUpdatedCalendars) >= 0) {
      await _retrieveCalendars();

      /// Nothing found may just be a failed read: ask again next time.
      if (_calendars.isNotEmpty) _lastUpdatedCalendars = now.add(const Duration(days: 7));
    }

    eventNotifier.value = await _retrieveCalendarEvents();
  }

  Future _retrieveCalendars() async {
    try {
      var permissionsGranted = await _deviceCalendarPlugin.hasPermissions();
      if (permissionsGranted.isSuccess &&
          (permissionsGranted.data == null ||
              permissionsGranted.data == false)) {
        permissionsGranted = await _deviceCalendarPlugin.requestPermissions();
        if (!permissionsGranted.isSuccess ||
            permissionsGranted.data == null ||
            permissionsGranted.data == false) {
          return;
        }
      }

      final calendarsResult = await _deviceCalendarPlugin.retrieveCalendars();
      _calendars = calendarsResult.data?.toList() ?? <Calendar>[];
    } on PlatformException catch (e) {
      print("[$runtimeType] $e");
    }
  }

  /// Reads calendar events
  /// returns next occuring event
  Future<String> _retrieveCalendarEvents() async {
    var now = DateTime.now();
    var midnight = DateTime(now.year, now.month, now.day + 1);

    final results = await Future.wait(
      _calendars.map((calendar) => _deviceCalendarPlugin.retrieveEvents(
          calendar.id, RetrieveEventsParams(startDate: now, endDate: midnight))),
    );
    final List<Event> events = results.expand((r) => r.data ?? <Event>[]).toList();
    return describeNextEvent(events, now);
  }

  void dispose() {
    _stop();
    _lifecycle.dispose();
    permissionService.permissionCalendarGranted.removeListener(_onPermissionChanged);
  }
}
