import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:mars_launcher/theme/theme_constants.dart';
import 'package:mars_launcher/theme/theme_manager.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:url_launcher/url_launcher.dart';

class Credits extends StatefulWidget {
  const Credits({Key? key}) : super(key: key);

  @override
  State<Credits> createState() => _CreditsState();
}

class _CreditsState extends State<Credits> with WidgetsBindingObserver {
  final themeManager = getIt<ThemeManager>();

  static const String supportEmail = 'contact@catchingcomets.dev';
  static const String storeUrl =
      'https://play.google.com/store/apps/details?id=com.cloudcatcher.mars_launcher';
  static const String marsDevPage =
      'https://play.google.com/store/apps/dev?id=7784376568737667246';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  /// "Weather data by {source} ({license})." with both placeholders as links;
  /// the sentence around them comes from the translation, so the links can
  /// sit wherever the language puts them.
  Widget _weatherAttribution(BuildContext context, Color primary, Color secondary) {
    const sourceMark = '\u0001';
    const licenseMark = '\u0002';
    final linkStyle = TextStyle(color: primary, decoration: TextDecoration.underline);
    final links = <String, TextSpan>{
      sourceMark: TextSpan(
        text: 'open-meteo',
        style: linkStyle,
        recognizer: TapGestureRecognizer()..onTap = () => _open('https://open-meteo.com/'),
      ),
      licenseMark: TextSpan(
        text: context.l10n.aboutLicense,
        style: linkStyle,
        recognizer: TapGestureRecognizer()
          ..onTap = () => _open('https://github.com/open-meteo/open-meteo/blob/main/LICENSE'),
      ),
    };
    final sentence = context.l10n.aboutWeatherAttribution(sourceMark, licenseMark);
    final children = <InlineSpan>[];
    var rest = sentence;
    while (rest.isNotEmpty) {
      final next = RegExp('[$sourceMark$licenseMark]').firstMatch(rest);
      if (next == null) {
        children.add(TextSpan(text: rest));
        break;
      }
      if (next.start > 0) children.add(TextSpan(text: rest.substring(0, next.start)));
      children.add(links[next.group(0)]!);
      rest = rest.substring(next.end);
    }
    return Text.rich(TextSpan(
      style: TEXT_STYLE_ABOUT_BODY.copyWith(fontSize: 13, height: 1.5, color: secondary),
      children: children,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    final secondary = primary.withValues(alpha: 0.5);
    final bodyPrimary = TEXT_STYLE_ABOUT_BODY.copyWith(height: 1.5, color: primary);
    final bodySecondary = TEXT_STYLE_ABOUT_BODY.copyWith(height: 1.5, color: secondary);

    return GestureDetector(
      onDoubleTap: () => themeManager.toggleTheme(),
      child: Scaffold(
        appBar: defaultTargetPlatform == TargetPlatform.linux
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                iconTheme: IconThemeData(color: primary),
              )
            : null,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mars Launcher', style: TEXT_STYLE_SETTINGS_TITLE),
                  const SizedBox(height: 20),
                  // This app — personal "why", in primary (white).
                  Text(context.l10n.aboutStory1, style: bodyPrimary),
                  const SizedBox(height: 12),
                  Text(context.l10n.aboutStory2, style: bodyPrimary),
                  const SizedBox(height: 12),
                  Text(context.l10n.aboutStory3, style: bodyPrimary),
                  const SizedBox(height: 12),

                  // API attribution — belongs to this app's weather feature.
                  _weatherAttribution(context, primary, secondary),




                  const SizedBox(height: 16),
                  Text('—', style: TextStyle(fontSize: 15, color: secondary)),
                  const SizedBox(height: 16),


                  // About Mars — shared philosophy, grayed, identical across all apps.
                  Text(context.l10n.aboutMars, style: bodySecondary),
                  const SizedBox(height: 30),


                  _LinkRow(label: context.l10n.aboutMoreApps, onTap: () => _open(marsDevPage)),
                  _LinkRow(label: context.l10n.aboutGetInTouch, onTap: () => _open('mailto:$supportEmail?subject=Mars%20Launcher%20feedback')),
                  _LinkRow(label: context.l10n.aboutRate, onTap: () => _open(storeUrl)),
                  const SizedBox(height: 20),




                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LinkRow({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: primary)),
            ),
            Icon(Icons.north_east, size: 18, color: primary.withValues(alpha: 0.3)),
          ],
        ),
      ),
    );
  }
}
