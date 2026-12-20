import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:mars_launcher/theme/theme_constants.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:mars_launcher/services/service_locator.dart';

List<(String, List<(String, String)>)> _sections(AppLocalizations l10n) => [
      (l10n.cheatSectionCore, [
        (l10n.cheatTapApp, l10n.cheatOpen),
        (l10n.cheatHoldApp, l10n.cheatSetApp),
        (l10n.cheatHoldAnywhere, l10n.settingsTitle),
        (l10n.cheatDoubleTap, l10n.cheatToggleTheme),
      ]),
      (l10n.cheatSectionNavigation, [
        (l10n.cheatSwipeUp, l10n.cheatSearch),
        (l10n.cheatSwipeDown, l10n.settingsMarsApps),
        (l10n.settingsSwipeLeft, l10n.cheatQuickApp(1)),
        (l10n.settingsSwipeRight, l10n.cheatQuickApp(2)),
      ]),
      (l10n.cheatSectionWidgets, [
        (l10n.cheatTapWidget, l10n.cheatOpenLinkedApp),
        (l10n.cheatHoldClock, l10n.cheatAlarmMaker),
        (l10n.cheatHoldEvent, l10n.cheatTodoList),
        (l10n.cheatHoldTemp, l10n.cheatSunUv),
      ]),
    ];

class FlightManual extends StatelessWidget {
  final themeManager = getIt<ThemeManager>();

  FlightManual({super.key});

  /// The gesture column is as wide as its longest label (translations vary a
  /// lot), at least 130 and at most 45 % of the screen.
  double _actionWidth(BuildContext context, List<String> actions) {
    final scaler = MediaQuery.textScalerOf(context);
    var widest = 0.0;
    for (final action in actions) {
      final painter = TextPainter(
        text: TextSpan(text: action, style: TEXT_STYLE_SETTINGS_ITEM),
        textDirection: Directionality.of(context),
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      if (painter.width > widest) widest = painter.width;
    }
    final max = MediaQuery.sizeOf(context).width * 0.45;
    return (widest + 16).clamp(130.0, max < 130.0 ? 130.0 : max);
  }

  @override
  Widget build(BuildContext context) {
    final sections = _sections(context.l10n);
    final actionWidth = _actionWidth(
        context, [for (final s in sections) for (final e in s.$2) e.$1]);
    return GestureDetector(
      onDoubleTap: themeManager.toggleTheme,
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
            padding: const EdgeInsets.fromLTRB(40, 20, 30, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.cheatSheetTitle, style: TEXT_STYLE_SETTINGS_TITLE),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final section in sections) ...[
                          _SectionHeader(title: section.$1),
                          for (final entry in section.$2)
                            _CheatRow(
                                action: entry.$1,
                                result: entry.$2,
                                actionWidth: actionWidth),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 24, 0, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}

class _CheatRow extends StatelessWidget {
  final String action;
  final String result;
  final double actionWidth;
  const _CheatRow(
      {required this.action, required this.result, required this.actionWidth});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          SizedBox(
            width: actionWidth,
            child: Text(
              action,
              style: TEXT_STYLE_SETTINGS_ITEM.copyWith(
                color: primary.withValues(alpha: 0.6),
              ),
            ),
          ),
          Expanded(
            child: Text(result, style: TEXT_STYLE_SETTINGS_ITEM),
          ),
        ],
      ),
    );
  }
}
