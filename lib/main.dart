import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:mars_launcher/pages/font_scale.dart';
import 'package:mars_launcher/pages/home/home.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:sizer/sizer.dart';
import 'package:mars_launcher/constants/method_channels.dart';
import 'package:mars_launcher/constants/global.dart';
import 'package:mars_launcher/services/shared_prefs_manager.dart';


void main() async {
  print("# ---- STARTING APP MARS LAUNCHER ---- #");
  WidgetsFlutterBinding.ensureInitialized();
  await setupGetIt();

  assert(() {
    if (CLEAR_SHARED_PREFS_ON_DEBUG_START) {
      SharedPrefsManager.getInstance().then((manager) {
        manager.clearAll();
      });
    }
    return true;
  }());

  runApp(MarsLauncher());
  registerAppChangeReceiver();
}

void registerAppChangeReceiver() {
  const platform = MethodChannel(MethodChannels.notifyAppChanges);
  try {
    platform.invokeMethod('registerAppChangeReceiver');
  } catch (e) {
    print("Error registering app change receiver: $e");
  }
}

class MarsLauncher extends StatelessWidget {
  final themeManager = getIt<ThemeManager>();

  @override
  Widget build(BuildContext context) {
    print("[$runtimeType] INITIALISING");
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeManager.themeModeNotifier,
      builder: (context, themeMode, homeScreen) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: themeManager.systemUiOverlayStyle,
          child: Sizer(builder: (context, orientation, deviceType) {
            return MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: themeManager.lightTheme,
                darkTheme: themeManager.darkTheme,
                themeMode: themeMode,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
                localeResolutionCallback: resolveLocale,
                builder: (context, child) {
                  /// DateFormat (clock, sunrise) and context-free toasts
                  /// follow the language the app resolved to.
                  Intl.defaultLocale = Localizations.localeOf(context).toLanguageTag();
                  currentL10n = AppLocalizations.of(context);
                  return AppFontScale(child: child!);
                },
                home: homeScreen!);
          })),
      child: const Home(),
    );
  }
}

/// Picks the app language for the device locale. Traditional Chinese is
/// matched by script or by region (Taiwan, Hong Kong, Macao), since some
/// devices report only "zh_TW"; everything else falls back to English.
Locale resolveLocale(Locale? device, Iterable<Locale> supported) {
  if (device == null) return const Locale('en');
  if (device.languageCode == 'zh') {
    final traditional = device.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(device.countryCode);
    final wanted = traditional
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : const Locale('zh');
    if (supported.contains(wanted)) return wanted;
  }
  for (final locale in supported) {
    if (locale.languageCode == device.languageCode && locale.scriptCode == null) {
      return locale;
    }
  }
  return const Locale('en');
}
