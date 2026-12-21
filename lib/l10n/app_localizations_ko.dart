// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsCheatSheet => '제스처 안내';

  @override
  String get settingsSetDefaultLauncher => '기본 런처로 설정';

  @override
  String get settingsSectionAppShortcuts => '앱 바로가기';

  @override
  String get settingsAppNumber => '앱 바로가기 수';

  @override
  String get settingsSwipeLeft => '왼쪽으로 스와이프하기';

  @override
  String get settingsSwipeRight => '오른쪽으로 스와이프하기';

  @override
  String get settingsClock => '시계';

  @override
  String get settingsWeather => '날씨';

  @override
  String get settingsBattery => '배터리';

  @override
  String get settingsCalendar => '캘린더';

  @override
  String get settingsSectionAppearance => '화면 모양';

  @override
  String get settingsFontSize => '글꼴 크기';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => '배경색';

  @override
  String get settingsSearchColor => '검색 글자색';

  @override
  String get settingsSectionOther => '기타';

  @override
  String get settingsKeyboardOnSearch => '검색 시 키보드 표시';

  @override
  String get settingsHiddenApps => '숨긴 앱';

  @override
  String get settingsMarsApps => 'Mars 앱';

  @override
  String get settingsAbout => '정보';

  @override
  String get notSet => '미설정';

  @override
  String get cancel => '취소';

  @override
  String get done => '완료';

  @override
  String get reset => '초기화';

  @override
  String get weatherDialogTitle => '날씨를 켤까요?';

  @override
  String get weatherDialogBody =>
      '현재 기온을 표시하기 위해 위치 정보가 Open-Meteo에 익명으로 전송돼요.\n\n이 정보는 날씨 업데이트에만 사용하며, 위치를 추적하거나 정보를 판매하지 않아요.';

  @override
  String get weatherDialogEnable => '켜기';

  @override
  String get weatherPermissionRequired => '날씨를 업데이트하려면 위치 권한이 필요해요';

  @override
  String get weatherPermissionOpenSettings => '위치 권한이 필요해 앱 설정을 열어요';

  @override
  String get cheatSheetTitle => '제스처 안내';

  @override
  String get cheatSectionCore => '기본';

  @override
  String get cheatSectionNavigation => '이동';

  @override
  String get cheatSectionWidgets => '위젯';

  @override
  String get cheatTapApp => '앱 탭하기';

  @override
  String get cheatOpen => '열기';

  @override
  String get cheatHoldApp => '앱 길게 누르기';

  @override
  String get cheatSetApp => '앱 지정';

  @override
  String get cheatHoldAnywhere => '빈 공간 길게 누르기';

  @override
  String get cheatDoubleTap => '두 번 탭하기';

  @override
  String get cheatToggleTheme => '테마 전환';

  @override
  String get cheatSwipeUp => '위로 스와이프하기';

  @override
  String get cheatSearch => '검색';

  @override
  String get cheatSwipeDown => '아래로 스와이프하기';

  @override
  String cheatQuickApp(int number) {
    return '빠른 실행 앱 $number';
  }

  @override
  String get cheatTapWidget => '위젯 탭하기';

  @override
  String get cheatOpenLinkedApp => '연결된 앱 열기';

  @override
  String get cheatHoldClock => '시계 길게 누르기';

  @override
  String get cheatAlarmMaker => '알람 설정';

  @override
  String get cheatHoldEvent => '일정 길게 누르기';

  @override
  String get cheatTodoList => '할 일 목록';

  @override
  String get cheatHoldTemp => '기온 길게 누르기';

  @override
  String get cheatSunUv => '일출·일몰, UV';

  @override
  String get onboardingWelcomeTitle => 'Mars에 오신 걸 환영해요';

  @override
  String get onboardingWelcomeBody => '별로 없어요. 일부러 비워 뒀어요.';

  @override
  String get onboardingShortcutsTitle => '앱 바로가기';

  @override
  String get onboardingShortcutsBody => '[칸을 길게 누르면] 앱을 지정할 수 있어요. 탭하면 앱이 열려요.';

  @override
  String get onboardingSearchBody => '[위로 스와이프하면] 다른 앱을 찾을 수 있어요.';

  @override
  String get onboardingSettingsBody => '[빈 곳을 길게 누르면] Mars를 원하는 대로 설정할 수 있어요.';

  @override
  String get onboardingRestTitle => '나머지는 직접 살펴보세요';

  @override
  String get onboardingRestBody =>
      '위젯, 테마, 제스처를 하나씩 살펴보세요. 설정의 [제스처 안내]도 확인할 수 있어요.';

  @override
  String get onboardingSkip => '건너뛰기';

  @override
  String get onboardingBack => '이전';

  @override
  String get onboardingNext => '다음';

  @override
  String get appMenuRename => '이름 변경';

  @override
  String get appMenuHide => '숨기기';

  @override
  String get appMenuInfo => '앱 정보';

  @override
  String get appMenuUninstall => '제거';

  @override
  String toastRenamed(String oldName, String newName) {
    return '이름을 변경했어요: ‘$oldName’ → ‘$newName’';
  }

  @override
  String toastNameReset(String name) {
    return '원래 이름으로 되돌렸어요: ‘$name’';
  }

  @override
  String toastAppHidden(String appName) {
    return '‘$appName’ 앱을 숨겼어요.';
  }

  @override
  String renameDialogTitle(String appName) {
    return '‘$appName’ 이름 변경';
  }

  @override
  String get renameHint => '새 이름 입력';

  @override
  String get renameErrorEmpty => '이름을 입력해 주세요.';

  @override
  String get renameChange => '변경';

  @override
  String get todoTitle => '할 일';

  @override
  String get todoClearAll => '모두 지우기';

  @override
  String get todoHint => '할 일 입력';

  @override
  String get calendarNoEvents => '일정 없음';

  @override
  String get alarmDialogTitle => '새 알람 설정';

  @override
  String get marsAppsAdd => '+ 앱 추가';

  @override
  String get marsAppsAddTitle => '패키지 이름으로 추가';

  @override
  String marsAppsRemoveTitle(String name) {
    return '목록에서 ‘$name’ 앱을 제거할까요?';
  }

  @override
  String get remove => '제거';

  @override
  String get add => '추가';

  @override
  String get marsAppsInvalidPackage => '올바른 패키지 이름이 아니에요.';

  @override
  String get marsAppsAlreadyListed => '이미 목록에 있어요.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      '몇 년 전 칼 뉴포트의 ‘디지털 미니멀리즘’을 읽고, 스마트폰을 더 차분하고 목적에 맞게 쓸 방법을 생각하기 시작했어요. 앱 없는 단순한 휴대폰으로 바꿀 수는 없었지만, 제 폰도 그런 느낌이면 좋겠다고 생각했어요. 그래서 제게 필요했던 런처를 직접 만들었어요.';

  @override
  String get aboutStory2 =>
      '그때부터 매일 쓰면서 제 일상에 맞게 조금씩 다듬었어요. 시간이 지나면서 빠르고 집중하기 좋은 홈 화면이 됐어요. 세심하게 만든 작은 도구들과 제스처는 필요할 때만 조용히 제 역할을 해요. 더 많은 기능을 넣기보다는, 폰을 더 단순하게 쓰도록 만드는 게 목표였어요.';

  @override
  String get aboutStory3 =>
      '처음에는 혼자 쓰려고 만들었지만, 이제는 다른 사람들과도 나누고 싶어졌어요. 여러분도 폰을 조금 더 차분하게, 목적에 맞게 쓰는 데 도움이 되면 좋겠어요. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return '날씨 데이터 제공: $source ($license).';
  }

  @override
  String get aboutLicense => '라이선스';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. 한 가지 원칙을 바탕으로 조금씩 늘어가는 작고 차분한 도구들이에요. 하나의 문제를 제대로 해결하고, 사용자의 주의를 빼앗지 않는 거예요. 광고도, 추적도, 계속 붙잡아 두려는 장치도 없어요. 사용자를 조종하는 도구가 아니라 사용자를 돕는 도구를 만들겠다는 믿음으로 혼자 만들고 있어요.';

  @override
  String get aboutMoreApps => '다른 Mars 앱';

  @override
  String get aboutGetInTouch => '문의하기';

  @override
  String get aboutRate => 'Mars Launcher 평가하기';
}
