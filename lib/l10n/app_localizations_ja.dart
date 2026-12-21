// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsCheatSheet => 'ジェスチャー一覧';

  @override
  String get settingsSetDefaultLauncher => 'ホームアプリ設定';

  @override
  String get settingsSectionAppShortcuts => 'アプリのショートカット';

  @override
  String get settingsAppNumber => 'ショートカットの数';

  @override
  String get settingsSwipeLeft => '左にスワイプ';

  @override
  String get settingsSwipeRight => '右にスワイプ';

  @override
  String get settingsClock => '時計';

  @override
  String get settingsWeather => '天気';

  @override
  String get settingsBattery => 'バッテリー';

  @override
  String get settingsCalendar => 'カレンダー';

  @override
  String get settingsSectionAppearance => '外観';

  @override
  String get settingsFontSize => 'フォントサイズ';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => '背景色';

  @override
  String get settingsSearchColor => '検索時の文字色';

  @override
  String get settingsSectionOther => 'その他';

  @override
  String get settingsKeyboardOnSearch => '検索時にキーボードを表示';

  @override
  String get settingsHiddenApps => '非表示のアプリ';

  @override
  String get settingsMarsApps => 'Marsのアプリ';

  @override
  String get settingsAbout => 'アプリについて';

  @override
  String get notSet => '未設定';

  @override
  String get cancel => 'キャンセル';

  @override
  String get done => '完了';

  @override
  String get reset => 'リセット';

  @override
  String get weatherDialogTitle => '天気を有効にしますか？';

  @override
  String get weatherDialogBody =>
      '現在の気温を表示するため、位置情報を匿名でOpen-Meteoに送信します。\n\nこのデータは天気の更新にのみ使用され、追跡や販売には使われません。';

  @override
  String get weatherDialogEnable => '有効にする';

  @override
  String get weatherPermissionRequired => '天気の更新には位置情報へのアクセス許可が必要です';

  @override
  String get weatherPermissionOpenSettings => '位置情報へのアクセス許可が必要です。アプリの設定を開きます';

  @override
  String get cheatSheetTitle => 'ジェスチャー一覧';

  @override
  String get cheatSectionCore => '基本操作';

  @override
  String get cheatSectionNavigation => 'スワイプ操作';

  @override
  String get cheatSectionWidgets => 'ウィジェット';

  @override
  String get cheatTapApp => 'アプリをタップ';

  @override
  String get cheatOpen => '開く';

  @override
  String get cheatHoldApp => 'アプリを長押し';

  @override
  String get cheatSetApp => 'アプリを設定';

  @override
  String get cheatHoldAnywhere => 'ホーム画面の空白を長押し';

  @override
  String get cheatDoubleTap => 'ダブルタップ';

  @override
  String get cheatToggleTheme => 'テーマを切り替え';

  @override
  String get cheatSwipeUp => '上にスワイプ';

  @override
  String get cheatSearch => '検索';

  @override
  String get cheatSwipeDown => '下にスワイプ';

  @override
  String cheatQuickApp(int number) {
    return 'クイックアプリ$number';
  }

  @override
  String get cheatTapWidget => 'ウィジェットをタップ';

  @override
  String get cheatOpenLinkedApp => '設定したアプリを開く';

  @override
  String get cheatHoldClock => '時計を長押し';

  @override
  String get cheatAlarmMaker => 'アラームを設定';

  @override
  String get cheatHoldEvent => '予定を長押し';

  @override
  String get cheatTodoList => 'タスク一覧';

  @override
  String get cheatHoldTemp => '気温を長押し';

  @override
  String get cheatSunUv => '日の出・日の入り、UV';

  @override
  String get onboardingWelcomeTitle => 'Marsへようこそ';

  @override
  String get onboardingWelcomeBody => 'ここにはほとんど何もありません。それが狙いです。';

  @override
  String get onboardingShortcutsTitle => 'ショートカット';

  @override
  String get onboardingShortcutsBody => '[枠を長押し]してアプリを設定。タップすると開きます。';

  @override
  String get onboardingSearchBody => '[上にスワイプ]すると、ほかのアプリを検索できます。';

  @override
  String get onboardingSettingsBody => '[何もない場所を長押し]すると、Marsを自分好みに設定できます。';

  @override
  String get onboardingRestTitle => 'あとは自由に';

  @override
  String get onboardingRestBody =>
      'ウィジェット、テーマ、ジェスチャー。使いながら少しずつ試してみてください。設定の[ジェスチャー一覧]でも確認できます。';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingBack => '戻る';

  @override
  String get onboardingNext => '次へ';

  @override
  String get appMenuRename => '名前を変更';

  @override
  String get appMenuHide => '非表示';

  @override
  String get appMenuInfo => 'アプリ情報';

  @override
  String get appMenuUninstall => 'アンインストール';

  @override
  String toastRenamed(String oldName, String newName) {
    return '「$oldName」を「$newName」に変更しました。';
  }

  @override
  String toastNameReset(String name) {
    return '名前を「$name」に戻しました';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appNameを非表示にしました';
  }

  @override
  String renameDialogTitle(String appName) {
    return '「$appName」の名前を変更';
  }

  @override
  String get renameHint => '新しい名前を入力';

  @override
  String get renameErrorEmpty => '名前を入力してください。';

  @override
  String get renameChange => '変更';

  @override
  String get todoTitle => 'タスク';

  @override
  String get todoClearAll => 'すべて削除';

  @override
  String get todoHint => 'タスクを入力';

  @override
  String get calendarNoEvents => '予定なし';

  @override
  String get alarmDialogTitle => '新しいアラームを設定';

  @override
  String get marsAppsAdd => '+ アプリを追加';

  @override
  String get marsAppsAddTitle => 'パッケージ名で追加';

  @override
  String marsAppsRemoveTitle(String name) {
    return '「$name」をリストから削除しますか？';
  }

  @override
  String get remove => '削除';

  @override
  String get add => '追加';

  @override
  String get marsAppsInvalidPackage => 'パッケージ名が正しくありません。';

  @override
  String get marsAppsAlreadyListed => 'すでにリストにあります。';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      '数年前、カル・ニューポートの『デジタル・ミニマリスト』を読み、もっと落ち着いて、目的を持って使えるスマートフォンについて考え始めました。機能の少ない携帯電話に替えることはできませんでしたが、使い心地はそれに近づけたい。そこで、自分が欲しかったランチャーを作りました。';

  @override
  String get aboutStory2 =>
      'それ以来、毎日使いながら、自分の暮らしに合うよう少しずつ手を加えてきました。やがて、余計なものが目に入らない、すばやく使えるホーム画面になりました。小さく気の利いた機能と、邪魔にならないジェスチャーも加えています。機能を増やすことではなく、スマートフォンをもっとシンプルに使えるようにすることが目標でした。';

  @override
  String get aboutStory3 =>
      '自分のために作ったものが、誰かにも使ってほしいと思えるスマートフォンの使い方になりました。あなたのスマートフォンも、少し落ち着いて、意識的に使えるようになるかもしれません。 :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return '天気データ提供：$source（$license）。';
  }

  @override
  String get aboutLicense => 'ライセンス';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. 一つの課題をきちんと解決し、使う人の注意を奪い合わない。その考えをもとに、小さく静かなツールを少しずつ増やしています。広告も追跡も、夢中にさせて使い続けさせる仕組みもありません。使う人を操るのではなく、その人の役に立つ道具を。その信念をもとに、一人で作っています。';

  @override
  String get aboutMoreApps => 'Marsのほかのアプリ';

  @override
  String get aboutGetInTouch => 'お問い合わせ';

  @override
  String get aboutRate => 'Mars Launcherを評価';
}
