import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mars_launcher/pages/double_tap.dart';
import 'package:mars_launcher/pages/font_scale.dart';
import 'package:mars_launcher/logic/app_search_manager.dart';
import 'package:mars_launcher/logic/apps_manager.dart';
import 'package:mars_launcher/logic/settings_manager.dart';
import 'package:mars_launcher/logic/shortcut_manager.dart';
import 'package:mars_launcher/logic/temperature_manager.dart';
import 'package:mars_launcher/pages/home/app_shortcuts_fragment.dart';
import 'package:mars_launcher/pages/home/app_search_fragment.dart';
import 'package:mars_launcher/pages/home/mars_apps_fragment.dart';
import 'package:mars_launcher/pages/home/top_row/top_row.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:mars_launcher/pages/settings/settings.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/services/shared_prefs_manager.dart';
import 'package:mars_launcher/strings.dart';
import 'package:mars_launcher/pages/home/onboarding_overlay.dart';

const double HEIGHT_SIZED_BOX = 50;
const double BOTTOM_GESTURE_DEAD_ZONE = 16;

/// The three vertically-stacked home views. Swipe up reveals search, swipe
/// down reveals the Mars app family — shortcuts sit in between.
enum HomeView { marsApps, shortcuts, search }

class Home extends StatefulWidget {
  final Widget? topRowOverride;
  final Widget Function()? appShortcutsBuilder;
  final Widget Function()? appSearchBuilder;
  final Widget Function()? marsAppsBuilder;

  @override
  _HomeState createState() => _HomeState();

  const Home({
    super.key,
    this.topRowOverride,
    this.appShortcutsBuilder,
    this.appSearchBuilder,
    this.marsAppsBuilder,
  });
}

class _HomeState extends State<Home> with WidgetsBindingObserver {
  final themeManager = getIt<ThemeManager>();
  final settingsManager = getIt<SettingsManager>();
  final appShortcutsManager = getIt<AppShortcutsManager>();
  final temperatureManager = getIt<TemperatureManager>();
  final appsManager = getIt<AppsManager>();
  final sharedPrefsManager = getIt<SharedPrefsManager>();

  /// How far a finger travels before a drag counts as a swipe. A distance, not
  /// a per-event delta: those halve on a 120 Hz screen, which made the same
  /// swipe twice as hard to trigger there.
  static const double _swipeDistance = 40;
  final _doubleTap = DoubleTapTracker();

  final ValueNotifier<HomeView> homeViewNotifier = ValueNotifier(HomeView.shortcuts);
  final GlobalKey _shortcutsKey = GlobalKey();
  bool _allowVerticalDrag = true;
  double _dragDistance = 0;
  bool _dragConsumed = false;
  bool _showOnboarding = false;
  Timer? _suppressResetTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      appsManager.loadAndSyncApps();
    });
    /// The flag is only written once the overlay is actually finished or
    /// skipped, so a first start that gets killed shows it again.
    _showOnboarding =
        !(sharedPrefsManager.readData(Keys.onboardingCompleted) ?? false);
  }

  void _finishOnboarding() {
    sharedPrefsManager.saveData(Keys.onboardingCompleted, true);
    if (mounted) setState(() => _showOnboarding = false);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      /// Android's uninstall runs through two system activities (confirm
      /// dialog, then the "Uninstalling…" progress) and briefly resumes the
      /// launcher in between. Release the suppression with a delay so that
      /// bounce doesn't reset the home view.
      _suppressResetTimer?.cancel();
      _suppressResetTimer = Timer(const Duration(seconds: 2), () {
        appsManager.suppressLifecycleReset = false;
      });
      temperatureManager.maybeUpdateTemperature();
    }
    if ((state == AppLifecycleState.inactive || state == AppLifecycleState.paused) && mounted) {
      if (appsManager.suppressLifecycleReset) return;
      homeViewNotifier.value = HomeView.shortcuts;
      Navigator.popUntil(context, (route) => route.isFirst);
    }
  }

  @override
  void dispose() {
    _suppressResetTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("BUILDING HOME SCREEN");
    return PopScope( /// Detect back button to close app search
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {_onWillPop(didPop);},
      child: GestureDetector(
        /// SWIPE DETECTION
        onHorizontalDragStart: (_) => _startDrag(),
        onHorizontalDragUpdate: _horizontalDragHandler,
        onVerticalDragStart: (details) => _verticalDragStartHandler(context, details),
        onVerticalDragUpdate: _verticalDragHandler,
        onVerticalDragEnd: (_) => _resetVerticalDragGate(),
        onVerticalDragCancel: _resetVerticalDragGate,
        onLongPress: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Settings()),
          );
        },
        onTapUp: (details) {
          if (_doubleTap.isDoubleTap(details)) themeManager.toggleTheme();
        },
        onPanDown: (details) {
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus &&
              currentFocus.focusedChild != null) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
        },

        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Stack(
            children: [
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    UnscaledFont(child: widget.topRowOverride ?? TopRow()),
                    SizedBox(
                      height: HEIGHT_SIZED_BOX,
                      child: ValueListenableBuilder<String>(
                        valueListenable: temperatureManager.sunriseSunsetNotifier,
                        builder: (context, sunriseSunset, child) {
                          return Center(child: UnscaledFont(child: Text(sunriseSunset)));
                    })),
                    Expanded(
                      child: ValueListenableBuilder<HomeView>(
                          valueListenable: homeViewNotifier,
                          builder: (context, view, child) {
                          switch (view) {
                            case HomeView.search:
                              return widget.appSearchBuilder?.call() ??
                                  AppSearchFragment(appSearchMode: AppSearchMode.openApp);
                            case HomeView.marsApps:
                              return widget.marsAppsBuilder?.call() ??
                                  Align(
                                      alignment: Alignment.centerLeft, // Center only vertically
                                      child: MarsAppsFragment());
                            case HomeView.shortcuts:
                              return widget.appShortcutsBuilder?.call() ??
                                  Align(
                                      alignment: Alignment.centerLeft, // Center only vertically
                                      child: AppShortcutsFragment(
                                          slotsKey: _shortcutsKey));
                          }
                        },
                      ),
                    )
                  ],
                ),
              ),
              if (_showOnboarding)
                Positioned.fill(
                  child: OnboardingOverlay(
                    shortcutsKey: _shortcutsKey,
                    onFinished: _finishOnboarding,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  _onWillPop(didPop) async {
    homeViewNotifier.value = HomeView.shortcuts;
    return;
  }

  /// One action per drag gesture, vertical or horizontal.
  void _startDrag() {
    _dragDistance = 0;
    _dragConsumed = false;
  }

  _horizontalDragHandler(DragUpdateDetails details) {
    /// Horizontal shortcuts only react on the shortcuts view.
    if (_dragConsumed || homeViewNotifier.value != HomeView.shortcuts) {
      return;
    }

    _dragDistance += details.delta.dx;
    if (_dragDistance > _swipeDistance) {
      /// Right Swipe
      _dragConsumed = true;
      appShortcutsManager.swipeRightAppNotifier.value.open();
    } else if (_dragDistance < -_swipeDistance) {
      /// Left Swipe
      _dragConsumed = true;
      appShortcutsManager.swipeLeftAppNotifier.value.open();
    }
  }

  _verticalDragHandler(DragUpdateDetails details) {
    if (!_allowVerticalDrag || _dragConsumed) {
      return;
    }

    _dragDistance += details.delta.dy;
    if (_dragDistance > _swipeDistance) { /// Down Swipe: search -> shortcuts -> marsApps
      if (homeViewNotifier.value == HomeView.search) {
        homeViewNotifier.value = HomeView.shortcuts;
      } else if (homeViewNotifier.value == HomeView.shortcuts) {
        homeViewNotifier.value = HomeView.marsApps;
      }
      _dragConsumed = true;
    } else if (_dragDistance < -_swipeDistance) { /// Up Swipe: marsApps -> shortcuts -> search
      if (homeViewNotifier.value == HomeView.marsApps) {
        homeViewNotifier.value = HomeView.shortcuts;
      } else if (homeViewNotifier.value == HomeView.shortcuts) {
        homeViewNotifier.value = HomeView.search;
      }
      _dragConsumed = true;
    }
  }

  void _verticalDragStartHandler(BuildContext context, DragStartDetails details) {
    _startDrag();
    _allowVerticalDrag = _isDragStartAboveSystemGestureArea(context, details.globalPosition.dy) &&
        _isDragStartBelowStatusBar(context, details.globalPosition.dy);
  }

  void _resetVerticalDragGate() {
    _allowVerticalDrag = true;
  }

  bool _isDragStartAboveSystemGestureArea(BuildContext context, double globalDy) {
    final mediaQuery = MediaQuery.of(context);
    final bottomInset = mediaQuery.viewPadding.bottom;
    final screenHeight = mediaQuery.size.height;
    final bottomEdgeLimit = screenHeight - (bottomInset + BOTTOM_GESTURE_DEAD_ZONE);
    return globalDy < bottomEdgeLimit;
  }

  /// While the status bar is fully hidden natively, the top edge is the
  /// system's own reveal-gesture area — leave it to the OS instead of also
  /// reacting to it here, or a swipe that narrowly misses the status bar
  /// would trigger the Mars apps view too. A generous top-eighth dead zone
  /// (rather than just the status bar's own height) makes this reliable.
  bool _isDragStartBelowStatusBar(BuildContext context, double globalDy) {
    if (!settingsManager.statusBarFullyHiddenNotifier.value) {
      return true;
    }
    final topEdgeLimit = MediaQuery.of(context).size.height / 8;
    return globalDy > topEdgeLimit;
  }
}
