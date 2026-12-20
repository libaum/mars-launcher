// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsCheatSheet => '手势速查';

  @override
  String get settingsSetDefaultLauncher => '设为默认主屏幕应用';

  @override
  String get settingsSectionAppShortcuts => '应用快捷方式';

  @override
  String get settingsAppNumber => '快捷方式数量';

  @override
  String get settingsSwipeLeft => '左滑';

  @override
  String get settingsSwipeRight => '右滑';

  @override
  String get settingsClock => '时钟';

  @override
  String get settingsWeather => '天气';

  @override
  String get settingsBattery => '电量';

  @override
  String get settingsCalendar => '日历';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsFontSize => '字体大小';

  @override
  String get fontSizeSmall => '小';

  @override
  String get fontSizeMedium => '中';

  @override
  String get fontSizeLarge => '大';

  @override
  String get settingsBackgroundColor => '背景颜色';

  @override
  String get settingsSearchColor => '搜索文字颜色';

  @override
  String get settingsSectionOther => '其他';

  @override
  String get settingsKeyboardOnSearch => '搜索时自动弹出键盘';

  @override
  String get settingsHiddenApps => '已隐藏的应用';

  @override
  String get settingsMarsApps => 'Mars 应用';

  @override
  String get settingsAbout => '关于';

  @override
  String get notSet => '未设置';

  @override
  String get cancel => '取消';

  @override
  String get done => '完成';

  @override
  String get reset => '重置';

  @override
  String get weatherDialogTitle => '启用天气？';

  @override
  String get weatherDialogBody =>
      '为了显示当前气温，你的位置信息会以匿名方式发送给 Open-Meteo。\n\n这些数据仅用于更新天气，不会被用于追踪，也不会被出售。';

  @override
  String get weatherDialogEnable => '启用';

  @override
  String get weatherPermissionRequired => '天气更新需要位置信息权限';

  @override
  String get weatherPermissionOpenSettings => '需要位置信息权限，正在打开应用设置';

  @override
  String get cheatSheetTitle => '手势速查';

  @override
  String get cheatSectionCore => '基本操作';

  @override
  String get cheatSectionNavigation => '滑动操作';

  @override
  String get cheatSectionWidgets => '小部件';

  @override
  String get cheatTapApp => '点按应用';

  @override
  String get cheatOpen => '打开';

  @override
  String get cheatHoldApp => '长按应用';

  @override
  String get cheatSetApp => '选择应用';

  @override
  String get cheatHoldAnywhere => '长按空白处';

  @override
  String get cheatDoubleTap => '双击';

  @override
  String get cheatToggleTheme => '切换主题';

  @override
  String get cheatSwipeUp => '上滑';

  @override
  String get cheatSearch => '搜索';

  @override
  String get cheatSwipeDown => '下滑';

  @override
  String cheatQuickApp(int number) {
    return '快捷应用 $number';
  }

  @override
  String get cheatTapWidget => '点按小部件';

  @override
  String get cheatOpenLinkedApp => '打开关联应用';

  @override
  String get cheatHoldClock => '长按时钟';

  @override
  String get cheatAlarmMaker => '新建闹钟';

  @override
  String get cheatHoldEvent => '长按日程';

  @override
  String get cheatTodoList => '待办事项';

  @override
  String get cheatHoldTemp => '长按气温';

  @override
  String get cheatSunUv => '日出日落、UV 指数';

  @override
  String get onboardingWelcomeTitle => '欢迎使用 Mars';

  @override
  String get onboardingWelcomeBody => '这里没什么东西。这正是本意。';

  @override
  String get onboardingShortcutsTitle => '应用快捷方式';

  @override
  String get onboardingShortcutsBody => '[长按一个位置]即可设置应用，点按即可打开。';

  @override
  String get onboardingSearchBody => '[上滑]查找其他应用。';

  @override
  String get onboardingSettingsBody => '[长按空白处]，按自己的喜好设置 Mars。';

  @override
  String get onboardingRestTitle => '其余的，慢慢发现';

  @override
  String get onboardingRestBody => '小部件、主题、手势。可以边用边探索，也可以先看看设置中的[手势速查]。';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingBack => '上一步';

  @override
  String get onboardingNext => '下一步';

  @override
  String get appMenuRename => '重命名';

  @override
  String get appMenuHide => '隐藏';

  @override
  String get appMenuInfo => '应用信息';

  @override
  String get appMenuUninstall => '卸载';

  @override
  String toastRenamed(String oldName, String newName) {
    return '已将“$oldName”重命名为“$newName”。';
  }

  @override
  String toastNameReset(String name) {
    return '名称已恢复为“$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '已隐藏“$appName”';
  }

  @override
  String renameDialogTitle(String appName) {
    return '重命名“$appName”';
  }

  @override
  String get renameHint => '输入新名称';

  @override
  String get renameErrorEmpty => '名称不能为空。';

  @override
  String get renameChange => '修改';

  @override
  String get todoTitle => '待办事项';

  @override
  String get todoClearAll => '清空';

  @override
  String get todoHint => '输入待办事项';

  @override
  String get calendarNoEvents => '无日程';

  @override
  String get alarmDialogTitle => '新建闹钟';

  @override
  String get marsAppsAdd => '+ 添加应用';

  @override
  String get marsAppsAddTitle => '通过包名添加';

  @override
  String marsAppsRemoveTitle(String name) {
    return '移除“$name”？';
  }

  @override
  String get remove => '移除';

  @override
  String get add => '添加';

  @override
  String get marsAppsInvalidPackage => '包名无效。';

  @override
  String get marsAppsAlreadyListed => '已在列表中。';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      '几年前，我读了 Cal Newport 的《数字极简主义》，开始思考怎样才能让智能手机用起来更平静、更有节制。我没法改用功能机，但希望自己的手机也能如此，于是做了这款我一直想要的主屏幕应用。';

  @override
  String get aboutStory2 =>
      '从那以后，我每天都在用它，也逐渐根据自己的生活需要调整它。慢慢地，它成了一个快速、专注的主屏幕，配有贴心的小工具和不碍事的手势操作。我的目标从来不是增加更多功能，而是让手机用起来更简单。';

  @override
  String get aboutStory3 =>
      '它最初只是一个自用工具，后来成了我想分享给别人的手机使用方式。也许它也能让你用手机时更平静、更从容。:)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return '天气数据来自 $source（$license）。';
  }

  @override
  String get aboutLicense => '许可证';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple。Mars 是一组简单、安静的小工具，还在慢慢增加。它们都围绕一个想法：做好一件事，不争抢你的注意力。没有广告，不追踪，也不设计让人停不下来的功能。由一个人独立制作，只因相信工具应该为你所用，而不是左右你。';

  @override
  String get aboutMoreApps => '更多 Mars 应用';

  @override
  String get aboutGetInTouch => '联系开发者';

  @override
  String get aboutRate => '为 Mars Launcher 评分';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsCheatSheet => '手勢一覽';

  @override
  String get settingsSetDefaultLauncher => '設為預設主畫面應用程式';

  @override
  String get settingsSectionAppShortcuts => '應用程式捷徑';

  @override
  String get settingsAppNumber => '捷徑數量';

  @override
  String get settingsSwipeLeft => '向左滑動';

  @override
  String get settingsSwipeRight => '向右滑動';

  @override
  String get settingsClock => '時鐘';

  @override
  String get settingsWeather => '天氣';

  @override
  String get settingsBattery => '電池';

  @override
  String get settingsCalendar => '日曆';

  @override
  String get settingsSectionAppearance => '外觀';

  @override
  String get settingsFontSize => '字體大小';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => '背景顏色';

  @override
  String get settingsSearchColor => '搜尋文字顏色';

  @override
  String get settingsSectionOther => '其他';

  @override
  String get settingsKeyboardOnSearch => '搜尋時顯示鍵盤';

  @override
  String get settingsHiddenApps => '隱藏的應用程式';

  @override
  String get settingsMarsApps => 'Mars 應用程式';

  @override
  String get settingsAbout => '關於';

  @override
  String get notSet => '未設定';

  @override
  String get cancel => '取消';

  @override
  String get done => '完成';

  @override
  String get reset => '重設';

  @override
  String get weatherDialogTitle => '要啟用天氣嗎？';

  @override
  String get weatherDialogBody =>
      '顯示目前氣溫時，會以匿名方式將位置資訊傳送至 Open-Meteo。\n\n這些資料只用於更新天氣，不會用來追蹤，也不會出售。';

  @override
  String get weatherDialogEnable => '啟用';

  @override
  String get weatherPermissionRequired => '需要位置資訊權限才能更新天氣';

  @override
  String get weatherPermissionOpenSettings => '需要位置資訊權限，正在開啟應用程式設定';

  @override
  String get cheatSheetTitle => '手勢一覽';

  @override
  String get cheatSectionCore => '基本操作';

  @override
  String get cheatSectionNavigation => '導覽';

  @override
  String get cheatSectionWidgets => '小工具';

  @override
  String get cheatTapApp => '輕觸應用程式';

  @override
  String get cheatOpen => '開啟';

  @override
  String get cheatHoldApp => '長按應用程式';

  @override
  String get cheatSetApp => '選擇應用程式';

  @override
  String get cheatHoldAnywhere => '長按空白處';

  @override
  String get cheatDoubleTap => '輕觸兩下';

  @override
  String get cheatToggleTheme => '切換主題';

  @override
  String get cheatSwipeUp => '向上滑動';

  @override
  String get cheatSearch => '搜尋';

  @override
  String get cheatSwipeDown => '向下滑動';

  @override
  String cheatQuickApp(int number) {
    return '快速啟動應用程式 $number';
  }

  @override
  String get cheatTapWidget => '輕觸小工具';

  @override
  String get cheatOpenLinkedApp => '開啟連結的應用程式';

  @override
  String get cheatHoldClock => '長按時鐘';

  @override
  String get cheatAlarmMaker => '設定鬧鐘';

  @override
  String get cheatHoldEvent => '長按行程';

  @override
  String get cheatTodoList => '待辦事項';

  @override
  String get cheatHoldTemp => '長按氣溫';

  @override
  String get cheatSunUv => '日出／日落、UV';

  @override
  String get onboardingWelcomeTitle => '歡迎使用 Mars';

  @override
  String get onboardingWelcomeBody => '這裡沒有太多東西。這正是用意。';

  @override
  String get onboardingShortcutsTitle => '應用程式捷徑';

  @override
  String get onboardingShortcutsBody => '[長按位置]選擇應用程式。輕觸即可開啟。';

  @override
  String get onboardingSearchBody => '[向上滑動]尋找其他應用程式。';

  @override
  String get onboardingSettingsBody => '[長按空白處]自訂 Mars。';

  @override
  String get onboardingRestTitle => '接下來就慢慢探索';

  @override
  String get onboardingRestBody => '小工具、主題、手勢。慢慢探索，也可以到設定查看[手勢一覽]。';

  @override
  String get onboardingSkip => '略過';

  @override
  String get onboardingBack => '上一步';

  @override
  String get onboardingNext => '下一步';

  @override
  String get appMenuRename => '重新命名';

  @override
  String get appMenuHide => '隱藏';

  @override
  String get appMenuInfo => '應用程式資訊';

  @override
  String get appMenuUninstall => '解除安裝';

  @override
  String toastRenamed(String oldName, String newName) {
    return '已將「$oldName」重新命名為「$newName」。';
  }

  @override
  String toastNameReset(String name) {
    return '名稱已重設為「$name」';
  }

  @override
  String toastAppHidden(String appName) {
    return '「$appName」已隱藏';
  }

  @override
  String renameDialogTitle(String appName) {
    return '重新命名「$appName」';
  }

  @override
  String get renameHint => '輸入新名稱';

  @override
  String get renameErrorEmpty => '名稱不可為空白。';

  @override
  String get renameChange => '變更';

  @override
  String get todoTitle => '待辦事項';

  @override
  String get todoClearAll => '全部清除';

  @override
  String get todoHint => '輸入待辦事項';

  @override
  String get calendarNoEvents => '沒有行程';

  @override
  String get alarmDialogTitle => '建立新鬧鐘';

  @override
  String get marsAppsAdd => '+ 新增應用程式';

  @override
  String get marsAppsAddTitle => '依套件名稱新增';

  @override
  String marsAppsRemoveTitle(String name) {
    return '要移除「$name」嗎？';
  }

  @override
  String get remove => '移除';

  @override
  String get add => '新增';

  @override
  String get marsAppsInvalidPackage => '套件名稱無效。';

  @override
  String get marsAppsAlreadyListed => '已在清單中。';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      '幾年前，我讀了 Cal Newport 的《Digital Minimalism》，開始思考如何讓智慧型手機用起來更平靜、更有自覺。我沒辦法改用功能型手機，但希望自己的手機也能有那樣的感覺，於是做了自己一直想用的啟動器。';

  @override
  String get aboutStory2 =>
      '從那時起，我每天都在使用它，慢慢調整到符合自己的日常生活。隨著時間過去，它成了快速、專注的主畫面，配上簡單貼心的小工具和不礙事的手勢操作。我從沒想過要加入更多功能，只希望手機用起來更簡單。';

  @override
  String get aboutStory3 =>
      '原本只是自用的工具，後來成了我想與大家分享的手機使用方式。或許它也能讓你用手機時更平靜、更能照自己的想法使用。:)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return '天氣資料由 $source 提供（$license）。';
  }

  @override
  String get aboutLicense => '授權條款';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. 一系列不斷擴展的簡單、安靜小工具，圍繞著一個想法打造：把一件事做好，不和使用者搶注意力。不放廣告、不追蹤，也沒有任何讓人沉迷的設計。由一個人出於信念製作——為使用者服務，而不是操縱使用者。';

  @override
  String get aboutMoreApps => '更多 Mars 應用程式';

  @override
  String get aboutGetInTouch => '聯絡開發者';

  @override
  String get aboutRate => '為 Mars Launcher 評分';
}
