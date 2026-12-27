import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mars_launcher/pages/double_tap.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:mars_launcher/data/app_info.dart';
import 'package:mars_launcher/logic/app_search_manager.dart';
import 'package:mars_launcher/logic/apps_manager.dart';
import 'package:mars_launcher/logic/settings_manager.dart';
import 'package:mars_launcher/logic/shortcut_manager.dart';
import 'package:mars_launcher/pages/settings/about.dart';
import 'package:mars_launcher/pages/dialogs/background_color_dialog.dart';
import 'package:mars_launcher/pages/dialogs/search_color_dialog.dart';

import 'package:mars_launcher/pages/settings/cheat_sheet.dart';
import 'package:mars_launcher/services/location_service.dart';
import 'package:mars_launcher/services/shared_prefs_manager.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:mars_launcher/logic/utils.dart';
import 'package:mars_launcher/pages/home/app_search_fragment.dart';
import 'package:mars_launcher/pages/settings/utils.dart';
import 'package:mars_launcher/theme/theme_constants.dart';
import 'package:mars_launcher/pages/settings/hidden_apps.dart';
import 'package:mars_launcher/pages/settings/mars_apps_settings.dart';
import 'package:mars_launcher/services/permission_service.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/strings.dart';

const ROW_PADDING_RIGHT = 50.0; // TODO look for overflow

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  final appShortcutsManager = getIt<AppShortcutsManager>();
  final themeManager = getIt<ThemeManager>();
  final permissionService = getIt<PermissionService>();
  final settingsManager = getIt<SettingsManager>();
  final sharedPrefsManager = getIt<SharedPrefsManager>();

  //bool isDarkMode = true; //isThemeDark(context);
  //final buttonStyle = getDialogButtonStyle(isDarkMode);

  void pushAppSearch(ValueNotifierWithKey<AppInfo> specialAppNotifier) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
          builder: (_) => Scaffold(
                appBar: defaultTargetPlatform == TargetPlatform.linux
                    ? AppBar(
                        backgroundColor: Colors.transparent,
                        elevation: 0,
                        leading: IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        iconTheme: IconThemeData(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      )
                    : null,
                body: SafeArea(
                    child: AppSearchFragment(
                  appSearchMode: AppSearchMode.chooseSpecialShortcut,
                  specialShortcutAppNotifier: specialAppNotifier,
                )))),
    );
  }

  void pushOtherPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DoubleTapThemeToggle(
      child: Scaffold(
        appBar: defaultTargetPlatform == TargetPlatform.linux
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                iconTheme: IconThemeData(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black,
                ),
              )
            : null,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(40, 20, ROW_PADDING_RIGHT, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: Text(context.l10n.settingsTitle, style: TEXT_STYLE_SETTINGS_TITLE),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0,18, 0, 40),
                    child: SingleChildScrollView(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// FLIGHT MANUAL
                            GenericSettingsButton(
                                onPressed: () {
                                  pushOtherPage(FlightManual());
                                },
                                name: context.l10n.settingsCheatSheet,
                                showChevron: true),

                            /// SET DEFAULT LAUNCHER
                            GenericSettingsButton(
                                onPressed: () {
                                  settingsManager.openDefaultLauncherSettings();
                                },
                                name: context.l10n.settingsSetDefaultLauncher),

                            /// ---- App Shortcuts ----
                            _sectionHeader(context, ' ${context.l10n.settingsSectionAppShortcuts}'),

                            buildAppsNumberRow(),

                            AppSettingsRow(
                                name: context.l10n.settingsSwipeLeft,
                                appNotifier:
                                    appShortcutsManager.swipeLeftAppNotifier,
                                onPressed: () {
                                  pushAppSearch(
                                      appShortcutsManager.swipeLeftAppNotifier);
                                }),

                            AppSettingsRow(
                                name: context.l10n.settingsSwipeRight,
                                appNotifier:
                                    appShortcutsManager.swipeRightAppNotifier,
                                onPressed: () {
                                  pushAppSearch(appShortcutsManager
                                      .swipeRightAppNotifier);
                                }),

                            buildTopRowAppRow(
                                specialShortcutAppNotifier:
                                    appShortcutsManager.clockAppNotifier,
                                widgetEnabledNotifier:
                                    settingsManager.clockWidgetEnabledNotifier,
                                name: context.l10n.settingsClock),

                            buildWeatherAppRow(context),

                            buildTopRowAppRow(
                                specialShortcutAppNotifier:
                                appShortcutsManager.batteryAppNotifier,
                                widgetEnabledNotifier: settingsManager
                                    .batteryWidgetEnabledNotifier,
                                name: context.l10n.settingsBattery),

                            buildTopRowAppRow(
                                specialShortcutAppNotifier:
                                    appShortcutsManager.calendarAppNotifier,
                                widgetEnabledNotifier: settingsManager
                                    .calendarWidgetEnabledNotifier,
                                name: context.l10n.settingsCalendar),



                            /// ---- Appearance ----
                            _sectionHeader(context, ' ${context.l10n.settingsSectionAppearance}'),

                            buildFontSizeRow(),

                            ValueListenableBuilder<ThemeMode>(
                                valueListenable: themeManager.themeModeNotifier,
                                builder: (context, themeMode, child) {
                                  return GenericSettingsButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return BackgroundColorDialog(isDark: themeManager.isDarkMode);
                                        },
                                      );
                                    },
                                    name: context.l10n.settingsBackgroundColor,
                                  );
                                }
                            ),

                            ValueListenableBuilder<ThemeMode>(
                                valueListenable: themeManager.themeModeNotifier,
                                builder: (context, themeMode, child) {
                                  return GenericSettingsButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return SearchColorDialog(isDark: themeManager.isDarkMode);
                                        },
                                      );
                                    },
                                    name: context.l10n.settingsSearchColor,
                                    style: TEXT_STYLE_SETTINGS_ITEM.copyWith(color: themeManager.searchTextColor),
                                  );
                                }
                            ),

                            // GenericSettingsButton(
                            //     onPressed: () {
                            //       pushOtherPage(SettingsColors());
                            //     },
                            //     name: Strings.settingsColors),
                            //

                            /// ---- Other ----
                            _sectionHeader(context, ' ${context.l10n.settingsSectionOther}'),

                            /// KEYBOARD AUTOFOCUS
                            buildKeyboardAutofocusRow(),

                            GenericSettingsButton(
                                onPressed: () {
                                  pushOtherPage(HiddenApps());
                                },
                                name: context.l10n.settingsHiddenApps,
                                showChevron: true),

                            GenericSettingsButton(
                                onPressed: () {
                                  pushOtherPage(MarsAppsSettings());
                                },
                                name: context.l10n.settingsMarsApps,
                                showChevron: true),

                            GenericSettingsButton(
                                onPressed: () {
                                  pushOtherPage(Credits());
                                },
                                name: context.l10n.settingsAbout,
                                showChevron: true),
                          ]),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 24, 0, 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
        ),
      ),
    );
  }

  Widget buildTopRowAppRow(
      {required ValueNotifierWithKey<AppInfo> specialShortcutAppNotifier,
      required ValueNotifierWithKey<bool> widgetEnabledNotifier,
      required String name}) {
    return AppSettingsRow(
      name: name,
      appNotifier: specialShortcutAppNotifier,
      enabledNotifier: widgetEnabledNotifier,
      onPressed: () {
        pushAppSearch(specialShortcutAppNotifier);
      },
      onToggle: () {
        settingsManager.setNotifierValueAndSave(widgetEnabledNotifier);
      },
    );
  }

  Widget buildWeatherAppRow(BuildContext context) {
    return AppSettingsRow(
        name: context.l10n.settingsWeather,
        appNotifier: appShortcutsManager.weatherAppNotifier,
        enabledNotifier: settingsManager.weatherWidgetEnabledNotifier,
        onPressed: () {
          pushAppSearch(appShortcutsManager.weatherAppNotifier);
        },
        onToggle: () async {
            // Check if this is the first time enabling weather
            if (sharedPrefsManager.readData(Keys.weatherActivatedAtLeastOnce) ==
                null) {
              final bool? accepted = await showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) {
                    final Color dialogTextColor = Theme.of(context)
                            .dialogTheme
                            .contentTextStyle
                            ?.color ??
                        Theme.of(context).colorScheme.onSurface;
                    final buttonStyle = getDialogButtonStyle(isThemeDark(context));
                    return AlertDialog(
                      actionsAlignment: MainAxisAlignment.spaceBetween,
                      title: Text(
                        context.l10n.weatherDialogTitle,
                        style: TEXT_STYLE_DIALOG_TITLE,
                      ),
                      content: Text(
                        context.l10n.weatherDialogBody,
                        style: TEXT_STYLE_DIALOG_BODY.copyWith(
                          color: dialogTextColor,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, false);
                          },
                          style: buttonStyle,
                          child: Text(context.l10n.cancel),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, true);
                          },
                          style: buttonStyle,
                          child: Text(context.l10n.weatherDialogEnable),
                        ),
                      ],
                    );
                  });

              if (accepted == true) {
                // Request location permission
                final locationService = LocationService();
                /// The system dialog pauses the launcher; keep this page open.
                final appsManager = getIt<AppsManager>()..suppressLifecycleReset = true;
                final bool permissionGranted;
                try {
                  permissionGranted = await locationService.checkPermission();
                } finally {
                  appsManager.suppressLifecycleReset = false;
                }

                if (permissionGranted) {
                  // Permission granted, enable weather widget
                  sharedPrefsManager.saveData(
                      Keys.weatherActivatedAtLeastOnce, true);
                  settingsManager.setNotifierValueAndSave(
                      settingsManager.weatherWidgetEnabledNotifier);
                } else {
                  // Permission denied, show info
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.weatherPermissionRequired),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                }
              }
            } else {
              // Toggle normal (on/off) - permission already handled
              settingsManager.setNotifierValueAndSave(
                  settingsManager.weatherWidgetEnabledNotifier);
            }
        });
  }


  Row buildAppsNumberRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: GenericSettingsButton(
              onPressed: () {
                settingsManager.setNotifierValueAndSave(
                    settingsManager.numberOfShortcutItemsNotifier);
              },
              name: context.l10n.settingsAppNumber),
        ),
        ValueListenableBuilder<int>(
            valueListenable: settingsManager.numberOfShortcutItemsNotifier,
            builder: (context, numOfShortcutItems, child) {
              return SizedBox(
                  width: 60,
                  child: TextButton(
                    onPressed: () {
                      settingsManager.setNotifierValueAndSave(
                          settingsManager.numberOfShortcutItemsNotifier);
                    },
                    child: Center(
                        child: Text(numOfShortcutItems.toString(),
                            style: TEXT_STYLE_SETTINGS_TRAILING)),
                  ));
            }),
      ],
    );
  }

  Row buildFontSizeRow() {
    void cycle() => settingsManager
        .setNotifierValueAndSave(settingsManager.fontScaleLevelNotifier);
    return Row(
      children: [
        Expanded(
            child: GenericSettingsButton(
                onPressed: cycle, name: context.l10n.settingsFontSize)),
        ValueListenableBuilder<int>(
            valueListenable: settingsManager.fontScaleLevelNotifier,
            builder: (context, level, child) {
              return SizedBox(
                  width: 60,
                  child: TextButton(
                    onPressed: cycle,
                    child: Center(
                        child: Text(_fontSizeLabel(context, level),
                            style: TEXT_STYLE_SETTINGS_TRAILING)),
                  ));
            }),
      ],
    );
  }

  String _fontSizeLabel(BuildContext context, int level) {
    final l10n = context.l10n;
    return [l10n.fontSizeSmall, l10n.fontSizeMedium, l10n.fontSizeLarge][level];
  }

  Row buildKeyboardAutofocusRow() {
    return Row(
      children: [
        Expanded(
          child: GenericSettingsButton(
              onPressed: () {
                settingsManager.setNotifierValueAndSave(
                    settingsManager.keyboardAutofocusEnabledNotifier);
              },
              name: context.l10n.settingsKeyboardOnSearch),
        ),
        ShowHideButton(
          notifier: settingsManager.keyboardAutofocusEnabledNotifier,
          onPressed: () {
            settingsManager.setNotifierValueAndSave(
                settingsManager.keyboardAutofocusEnabledNotifier);
          },
        ),
      ],
    );
  }
}
