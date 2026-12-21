import 'package:flutter/material.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mars_launcher/data/app_info.dart';
import 'package:mars_launcher/logic/apps_manager.dart';
import 'package:mars_launcher/pages/dialogs/dialog_rename_app.dart';
import 'package:mars_launcher/services/service_locator.dart';
import 'package:mars_launcher/theme/theme_constants.dart';

class AppInfoDialog extends StatelessWidget {
  AppInfoDialog({
    Key? key,
    required this.appInfo,
  }) : super(key: key);

  final AppInfo appInfo;
  final appsManager = getIt<AppsManager>();

  @override
  Widget build(BuildContext context) {
    final dialogTextColor = Theme.of(context).dialogTheme.contentTextStyle?.color
        ?? Theme.of(context).primaryColor;

    return AlertDialog(
      title: Text(appInfo.appName, style: TEXT_STYLE_DIALOG_TITLE),
      titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 4),
      contentPadding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ActionRow(
            label: context.l10n.appMenuRename,
            color: dialogTextColor,
            onTap: () async {
              final result = await showDialog(
                context: context,
                builder: (_) => RenameAppDialog(appInfo: appInfo),
              );
              if (result != null) {
                appsManager.addOrUpdateRenamedApp(appInfo, result);
                var message = context.l10n.toastRenamed(appInfo.appName, result);
                if (appInfo.appName == result) {
                  message = context.l10n.toastNameReset(appInfo.appName);
                }
                Fluttertoast.showToast(
                    msg: message,
                    backgroundColor: Theme.of(context).primaryColor,
                    textColor: Theme.of(context).scaffoldBackgroundColor);
              }
            },
          ),
          _ActionRow(
            label: context.l10n.appMenuHide,
            color: dialogTextColor,
            onTap: () {
              appsManager.updateHiddenApps(appInfo.packageName, true);
              Fluttertoast.showToast(
                  msg: context.l10n.toastAppHidden(appInfo.appName),
                  backgroundColor: Theme.of(context).primaryColor,
                  textColor: Theme.of(context).scaffoldBackgroundColor);
              Navigator.pop(context, null);
            },
          ),
          _ActionRow(
            label: context.l10n.appMenuInfo,
            color: dialogTextColor,
            onTap: () {
              appInfo.openSettings();
              Navigator.pop(context, null);
            },
          ),
          if (!appInfo.systemApp)
            _ActionRow(
              label: context.l10n.appMenuUninstall,
              color: COLOR_ACCENT,
              onTap: () {
                appInfo.uninstall();
                Navigator.pop(context, null);
              },
            ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionRow({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      overlayColor: WidgetStateProperty.all(
        isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Text(label, style: TEXT_STYLE_DIALOG_BODY.copyWith(color: color)),
      ),
    );
  }
}
