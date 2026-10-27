// Play Store screenshots as goldens — the real home screen with the showcase
// settings (showcase_settings.json) and a fixed app list, rendered offline:
//
//   flutter test --update-goldens store_screenshots/
//
// Writes 1080×2340 PNGs straight into graphix/apps/launcher/screenshots/,
// where graphix/tools/make_slides_v2.py picks them up. The names keep their
// old .jpg ending (the slide decks reference them); the renderer reads the
// PNG data regardless. Outside test/ on purpose: these are not regression
// tests.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mars_launcher/constants/method_channels.dart';
import 'package:mars_launcher/logic/app_search_manager.dart';
import 'package:mars_launcher/logic/apps_manager.dart';
import 'package:mars_launcher/logic/battery_manager.dart';
import 'package:mars_launcher/logic/settings_manager.dart';
import 'package:mars_launcher/logic/shortcut_manager.dart';
import 'package:mars_launcher/logic/temperature_manager.dart';
import 'package:mars_launcher/logic/todo_manager.dart';
import 'package:mars_launcher/main.dart';
import 'package:mars_launcher/pages/home/top_row/clock.dart';
import 'package:mars_launcher/pages/home/top_row/event.dart';
import 'package:mars_launcher/services/permission_service.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/services/shared_prefs_manager.dart';
import 'package:mars_launcher/strings.dart';
import 'package:mars_launcher/theme/theme_constants.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../graphix/tools/store_phone.dart';

const _out = '../../graphix/apps/launcher/screenshots';

/// Puts the top row where it was on the hand-made screenshots.
const _topInset = 103.0;

/// What "installed" means in the screenshots — no real apps.
const _installedApps = [
  'WhatsApp', 'Spotify', 'Maps', 'Chrome', 'Gmail', 'Calculator', 'Clock', 'Camera', 'Calendar', //
  'Contacts', 'Phone', 'Photos', 'YouTube', 'Notes', 'Play Store', 'Netflix', 'Docs', 'Meet',
];
const _todos = ['Team meeting prep', 'Call mom', 'Book flight'];
const _clock = '10:10';
const _event = 'Meeting';
final _eventStart = DateTime.utc(2026, 1, 1, 11, 30);

/// Names for the background presets, in their order in theme_constants.
const _lightNames = ['sand', 'sage', 'powder', 'blush', 'lavender'];
const _darkNames = ['navy', 'plum', 'teal', 'burgundy', 'rust'];

/// Picked with the free colour picker instead of a preset.
const _customLight = {'lemon': Color(0xFFF3EDB8)};
const _customDark = {'forest': Color(0xFF23361F)};

void main() {
  late ThemeManager theme;

  setUpAll(() async {
    await loadAppFonts();
    _mockPlatform();
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({
      ...(jsonDecode(File('showcase_settings.json').readAsStringSync()) as Map).cast<String, Object>(),
      Keys.onboardingCompleted: true,
      Keys.todoList: _todos,
      Keys.temperatureCelsius: 21,
      Keys.temperatureUpdatedAt: DateTime.now().millisecondsSinceEpoch,
    });

    // As setupGetIt, with a temperature that never fetches.
    getIt
      ..registerSingleton<SharedPrefsManager>(await SharedPrefsManager.getInstance())
      ..registerSingleton<SettingsManager>(SettingsManager())
      ..registerSingleton<PermissionService>(PermissionService())
      ..registerSingleton<AppsManager>(AppsManager())
      ..registerSingleton<ThemeManager>(ThemeManager())
      ..registerSingleton<AppShortcutsManager>(AppShortcutsManager())
      ..registerSingleton<AppSearchManager>(AppSearchManager())
      ..registerSingleton<TemperatureManager>(_StoredTemperature())
      ..registerSingleton<BatteryManager>(BatteryManager())
      ..registerSingleton<TodoManager>(TodoManager());
    theme = getIt<ThemeManager>();
  });

  setUp(_mockPlatform);

  /// The launcher, dark or light on [background], with the demo clock and a
  /// three-button navigation bar drawn over the bottom inset.
  Future<void> launch(WidgetTester tester, {required bool dark, Color? background}) async {
    usePhone(tester, top: _topInset);
    if (background != null) theme.setColor(dark ? ColorType.darkBackground : ColorType.lightBackground, background);
    theme.themeModeNotifier.value = dark ? ThemeMode.dark : ThemeMode.light;

    await tester.pumpWidget(withNavBar(MarsLauncher(), dark: dark));
    await tester.pumpAndSettle();

    // The clock follows the real time; the calendar event comes from the
    // mocked device calendar.
    final clock = tester.widget<ValueListenableBuilder<String>>(
        find.descendant(of: find.byType(Clock), matching: find.byType(ValueListenableBuilder<String>)));
    (clock.valueListenable as ValueNotifier<String>).value = _clock;
    await tester.pumpAndSettle();
  }

  Future<void> shoot(String name) => shootPhone('$_out/$name.jpg');

  testWidgets('Home', (tester) async {
    await launch(tester, dark: true, background: Colors.black);
    await shoot('Home');
  });

  testWidgets('Search', (tester) async {
    await launch(tester, dark: true, background: Colors.black);
    await tester.drag(find.text('Maps'), const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ca');
    await tester.pumpAndSettle();
    await shoot('Search');
  });

  testWidgets('Todo', (tester) async {
    await launch(tester, dark: true, background: Colors.black);
    await tester.longPress(find.byType(EventView));
    await tester.pumpAndSettle();
    await shoot('Todo');
  });

  final light = {
    for (final (i, name) in _lightNames.indexed) name: LIGHT_BACKGROUND_PRESETS[i],
    'white': Colors.white,
    ..._customLight,
  };
  for (final MapEntry(key: name, value: color) in light.entries) {
    testWidgets('fan_$name', (tester) async {
      await launch(tester, dark: false, background: color);
      await shoot('fan_$name');
    });
  }

  final dark = {for (final (i, name) in _darkNames.indexed) name: DARK_BACKGROUND_PRESETS[i], ..._customDark};
  for (final MapEntry(key: name, value: color) in dark.entries) {
    testWidgets('dark_fan_$name', (tester) async {
      await launch(tester, dark: true, background: color);
      await shoot('dark_fan_$name');
    });
  }
}

/// Answers the platform channels the home screen talks to: the installed
/// apps, calendar permission and one event today.
void _mockPlatform() {
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  void mock(String channel, Object? Function(MethodCall call) answer) =>
      messenger.setMockMethodCallHandler(MethodChannel(channel), (call) async => answer(call));

  mock(MethodChannels.installedApps, (call) => [
        for (final name in _installedApps)
          {'packageName': 'demo.${name.toLowerCase().replaceAll(' ', '')}', 'appName': name, 'isSystemApp': 'false'},
      ]);
  mock(MethodChannels.statusBar, (_) => null);
  mock(MethodChannels.launchApp, (_) => false);
  mock('flutter.baseflow.com/permissions/methods', (call) => switch (call.method) {
        'checkPermissionStatus' => 1, // granted
        'requestPermissions' => {for (final p in call.arguments as List) p: 1},
        _ => null,
      });
  mock('plugins.builttoroam.com/device_calendar', (call) => switch (call.method) {
        'hasPermissions' || 'requestPermissions' => true,
        'retrieveCalendars' => jsonEncode([
            {'id': '1', 'name': 'Personal', 'isReadOnly': false, 'isDefault': true, 'color': 0},
          ]),
        'retrieveEvents' => jsonEncode([
            {
              'eventId': '1',
              'calendarId': '1',
              'eventTitle': _event,
              'eventStartDate': _eventStart.millisecondsSinceEpoch,
              'eventStartTimeZone': 'UTC',
              'eventEndDate': _eventStart.add(const Duration(hours: 1)).millisecondsSinceEpoch,
              'eventEndTimeZone': 'UTC',
              'eventAllDay': false,
            },
          ]),
        _ => null,
      });
}

/// The stored 21 °C, never refreshed — no location, no network, and no
/// expiry timer left pending after a test.
class _StoredTemperature extends TemperatureManager {
  @override
  void maybeUpdateTemperature() {}
}
