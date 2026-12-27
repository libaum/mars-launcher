import 'dart:convert';

import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mars_launcher/constants/method_channels.dart';
import 'package:mars_launcher/logic/app_search_manager.dart';
import 'package:mars_launcher/logic/apps_manager.dart';
import 'package:mars_launcher/logic/battery_manager.dart';
import 'package:mars_launcher/logic/calendar_manager.dart';
import 'package:mars_launcher/logic/settings_manager.dart';
import 'package:mars_launcher/logic/shortcut_manager.dart';
import 'package:mars_launcher/logic/temperature_manager.dart';
import 'package:mars_launcher/logic/todo_manager.dart';
import 'package:mars_launcher/main.dart';
import 'package:mars_launcher/pages/home/top_row/battery.dart';
import 'package:mars_launcher/pages/home/top_row/clock.dart';
import 'package:mars_launcher/services/permission_service.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/services/shared_prefs_manager.dart';
import 'package:mars_launcher/strings.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The real app on mocked platform channels. Clock, weather, battery and
/// calendar are off unless a test turns them on.
class _NoWeather extends TemperatureManager {
  @override
  void maybeUpdateTemperature() {}
}

final _launched = <String>[];

String _stored(String name) => jsonEncode({
      JsonKeys.packageName: 'demo.${name.toLowerCase()}',
      JsonKeys.appName: name,
      JsonKeys.systemApp: false,
      JsonKeys.appIsHidden: false,
      JsonKeys.displayName: null,
    });

Future<void> _setUpApp(List<String> installed, {Map<String, Object> prefs = const {}}) async {
  await getIt.reset();
  _launched.clear();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  void mock(String channel, Object? Function(MethodCall) answer) =>
      messenger.setMockMethodCallHandler(MethodChannel(channel), (call) async => answer(call));
  mock(MethodChannels.installedApps, (_) => [
        for (final name in installed)
          {'packageName': 'demo.${name.toLowerCase()}', 'appName': name, 'isSystemApp': 'false'},
      ]);
  mock(MethodChannels.launchApp, (call) {
    _launched.add((call.arguments as Map)['packageName'] as String);
    return true;
  });
  mock(MethodChannels.statusBar, (_) => null);

  // ignore: invalid_use_of_visible_for_testing_member
  SharedPreferences.setMockInitialValues({
    Keys.onboardingCompleted: true,
    Keys.clockEnabled: false,
    Keys.calendarEnabled: false,
    Keys.appsAreSaved: true,
    Keys.numOfShortcutItems: 3,
    for (var i = 0; i < 7; i++) 'shortcut$i': _stored(['Maps', 'Music', 'Maps', 'A', 'B', 'C', 'D'][i]),
    Keys.typeAppSwipeLeft: _stored('Camera'),
    Keys.typeAppSwipeRight: _stored('Phone'),
    ...prefs,
  });
  getIt
    ..registerSingleton<SharedPrefsManager>(await SharedPrefsManager.getInstance())
    ..registerSingleton<SettingsManager>(SettingsManager())
    ..registerSingleton<PermissionService>(PermissionService())
    ..registerSingleton<AppsManager>(AppsManager())
    ..registerSingleton<ThemeManager>(ThemeManager())
    ..registerSingleton<AppShortcutsManager>(AppShortcutsManager())
    ..registerSingleton<AppSearchManager>(AppSearchManager())
    ..registerSingleton<TemperatureManager>(_NoWeather())
    ..registerSingleton<BatteryManager>(BatteryManager())
    ..registerSingleton<TodoManager>(TodoManager());
}

void main() {
  testWidgets('tapping an app opens it at once, without the double-tap wait', (tester) async {
    await _setUpApp(['Maps', 'Music']);
    await tester.pumpWidget(MarsLauncher());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Music'));
    await tester.pump(); // no time passes
    expect(_launched, ['demo.music']);
  });

  testWidgets('double tap on empty space still toggles the theme', (tester) async {
    await _setUpApp(['Maps']);
    await tester.pumpWidget(MarsLauncher());
    await tester.pumpAndSettle();
    final theme = getIt<ThemeManager>();
    expect(theme.isDarkMode, isTrue);

    await tester.tapAt(const Offset(700, 500));
    await tester.pump(const Duration(milliseconds: 100));
    expect(theme.isDarkMode, isTrue);
    await tester.tapAt(const Offset(700, 500));
    await tester.pumpAndSettle();
    expect(theme.isDarkMode, isFalse);
  });

  testWidgets('one horizontal swipe opens the app once', (tester) async {
    await _setUpApp(['Maps']);
    await tester.pumpWidget(MarsLauncher());
    await tester.pumpAndSettle();

    await tester.timedDragFrom(
        const Offset(600, 500), const Offset(-300, 0), const Duration(milliseconds: 150));
    await tester.pumpAndSettle();
    expect(_launched, ['demo.camera']);
  });

  testWidgets('a swipe works at 120 Hz event rates too', (tester) async {
    await _setUpApp(['Maps']);
    await tester.pumpWidget(MarsLauncher());
    await tester.pumpAndSettle();

    // 200 px in 250 ms: 800 px/s, but under 7 px per event.
    await tester.timedDragFrom(
        const Offset(300, 500), const Offset(200, 0), const Duration(milliseconds: 250),
        frequency: 120);
    await tester.pumpAndSettle();
    expect(_launched, ['demo.phone']);
  });

  testWidgets('holding the second slot of a duplicated app replaces that slot', (tester) async {
    await _setUpApp(['Maps', 'Music', 'Notes']);
    await tester.pumpWidget(MarsLauncher());
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Maps').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Notes'));
    await tester.pumpAndSettle();

    final slots = getIt<AppShortcutsManager>().shortcutAppsNotifier.value;
    expect(slots.take(3).map((a) => a.appName), ['Maps', 'Music', 'Notes']);
  });

  testWidgets('a trailing space from the keyboard suggestion does not hide the match', (tester) async {
    await _setUpApp(['Maps', 'Music', 'Mastodon']);
    final search = getIt<AppSearchManager>();
    await getIt<AppsManager>().loadAndSyncApps();
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) {
      search.updateFilteredApps(context, 'ma ');
      return const SizedBox();
    })));
    expect(search.filteredAppsNotifier.value.map((a) => a.appName), ['Maps', 'Mastodon']);
  });

  test('the app list is there right after a cold start, before the sync', () async {
    await _setUpApp(['Maps', 'Music']);
    await getIt<AppsManager>().loadAndSyncApps();
    await Future<void>.delayed(Duration.zero);

    // Next process: same prefs, new managers, no sync yet.
    await getIt.unregister<AppsManager>();
    getIt.registerSingleton<AppsManager>(AppsManager());
    expect(getIt<AppsManager>().appsNotifier.value.map((a) => a.appName), ['Maps', 'Music']);
  });

  test('uninstalling a renamed app forgets the name for good', () async {
    await _setUpApp(['Maps'], prefs: {Keys.renamedApps: jsonEncode({'demo.maps': 'Atlas'})});
    await getIt<AppsManager>().loadAndSyncApps();
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.handlePlatformMessage(
        MethodChannels.notifyAppChanges,
        const StandardMethodCodec().encodeMethodCall(const MethodCall('onAppRemoved', 'demo.maps')),
        (_) {});
    expect(jsonDecode(getIt<SharedPrefsManager>().readData(Keys.renamedApps)), isEmpty);
  });

  test('the battery icon repaints when level or colour changes', () {
    final full = BatteryPainter(batteryLevel: 100, paintColor: Colors.white);
    expect(BatteryPainter(batteryLevel: 50, paintColor: Colors.white).shouldRepaint(full), isTrue);
    expect(BatteryPainter(batteryLevel: 100, paintColor: Colors.black).shouldRepaint(full), isTrue);
    expect(BatteryPainter(batteryLevel: 100, paintColor: Colors.white).shouldRepaint(full), isFalse);
  });

  testWidgets('the clock follows a changed 24-hour setting', (tester) async {
    Widget clock(bool h24) => MaterialApp(home: Clock(is24HourFormat: h24));
    await tester.pumpWidget(clock(true));
    expect(find.textContaining('M'), findsNothing);
    await tester.pumpWidget(clock(false));
    await tester.pump();
    expect(find.textContaining('M'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  group('calendar', () {
    Event event(String title, DateTime start, {String zone = 'UTC', bool allDay = false, int days = 1}) =>
        Event.fromJson({
          'eventId': title,
          'calendarId': '1',
          'eventTitle': title,
          'eventStartDate': start.millisecondsSinceEpoch,
          'eventStartTimeZone': zone,
          'eventEndDate': start.add(Duration(days: allDay ? days : 0, hours: allDay ? 0 : 1)).millisecondsSinceEpoch,
          'eventEndTimeZone': zone,
          'eventAllDay': allDay,
        });
    setUpAll(DeviceCalendarPlugin.new); // loads the time zones

    test('shows an event from another time zone in local time', () {
      final events = [
        event('Call', DateTime(2026, 6, 1, 15, 5), zone: 'America/New_York'),
        event('Call', DateTime(2026, 6, 1, 15, 5), zone: 'Asia/Tokyo'),
      ];
      for (final e in events) {
        expect(describeNextEvent([e], DateTime(2026, 6, 1, 9)), 'Call (15:05)');
      }
    });

    test('prefers a timed event over an all-day one', () {
      final events = [
        event('Holiday', DateTime.utc(2026, 6, 1), allDay: true),
        event('Call', DateTime(2026, 6, 1, 15)),
      ];
      expect(describeNextEvent(events, DateTime(2026, 6, 1, 9)), 'Call (15:00)');
    });

    test("leaves out a neighbouring day's all-day event", () {
      final events = [event('Birthday', DateTime.utc(2026, 6, 2), allDay: true)];
      expect(describeNextEvent(events, DateTime(2026, 6, 1, 18)), Strings.textCalendarEmpty);
      expect(describeNextEvent(events, DateTime(2026, 6, 2, 9)), 'Birthday');
    });

    test('nothing today', () {
      expect(describeNextEvent([], DateTime(2026, 6, 1, 9)), Strings.textCalendarEmpty);
    });
  });

  testWidgets('starts when a stored home slot is missing', (tester) async {
    // Prefs of an older version or a cut-off write: slot 6 was never saved.
    await _setUpApp(['Maps']);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('shortcut6');
    final shortcuts = AppShortcutsManager();
    expect(shortcuts.shortcutAppsNotifier.value.length, 7);
    expect(shortcuts.shortcutAppsNotifier.value[0].appName, 'Maps');
    expect(shortcuts.shortcutAppsNotifier.value[6].appName, Strings.appNameUninitialized);
  });
}
