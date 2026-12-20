// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsCheatSheet => 'Hướng dẫn thao tác';

  @override
  String get settingsSetDefaultLauncher => 'Đặt màn hình chính mặc định';

  @override
  String get settingsSectionAppShortcuts => 'Lối tắt ứng dụng';

  @override
  String get settingsAppNumber => 'Số lối tắt ứng dụng';

  @override
  String get settingsSwipeLeft => 'Vuốt sang trái';

  @override
  String get settingsSwipeRight => 'Vuốt sang phải';

  @override
  String get settingsClock => 'Đồng hồ';

  @override
  String get settingsWeather => 'Thời tiết';

  @override
  String get settingsBattery => 'Pin';

  @override
  String get settingsCalendar => 'Lịch';

  @override
  String get settingsSectionAppearance => 'Giao diện';

  @override
  String get settingsFontSize => 'Cỡ chữ';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Màu nền';

  @override
  String get settingsSearchColor => 'Màu chữ tìm kiếm';

  @override
  String get settingsSectionOther => 'Khác';

  @override
  String get settingsKeyboardOnSearch => 'Mở bàn phím khi tìm kiếm';

  @override
  String get settingsHiddenApps => 'Ứng dụng ẩn';

  @override
  String get settingsMarsApps => 'Ứng dụng Mars';

  @override
  String get settingsAbout => 'Giới thiệu';

  @override
  String get notSet => 'Chưa chọn';

  @override
  String get cancel => 'Hủy';

  @override
  String get done => 'Xong';

  @override
  String get reset => 'Đặt lại';

  @override
  String get weatherDialogTitle => 'Bật thời tiết?';

  @override
  String get weatherDialogBody =>
      'Để hiển thị nhiệt độ hiện tại, thông tin vị trí sẽ được gửi ẩn danh đến Open-Meteo.\n\nDữ liệu này chỉ dùng để cập nhật thời tiết, không dùng để theo dõi và không bao giờ được bán.';

  @override
  String get weatherDialogEnable => 'Bật';

  @override
  String get weatherPermissionRequired =>
      'Cần quyền truy cập vị trí để cập nhật thời tiết';

  @override
  String get weatherPermissionOpenSettings =>
      'Cần quyền truy cập vị trí — đang mở cài đặt ứng dụng';

  @override
  String get cheatSheetTitle => 'Hướng dẫn thao tác';

  @override
  String get cheatSectionCore => 'Cơ bản';

  @override
  String get cheatSectionNavigation => 'Điều hướng';

  @override
  String get cheatSectionWidgets => 'Tiện ích';

  @override
  String get cheatTapApp => 'Nhấn ứng dụng';

  @override
  String get cheatOpen => 'Mở';

  @override
  String get cheatHoldApp => 'Nhấn giữ ứng dụng';

  @override
  String get cheatSetApp => 'Chọn ứng dụng';

  @override
  String get cheatHoldAnywhere => 'Nhấn giữ chỗ trống';

  @override
  String get cheatDoubleTap => 'Nhấn đúp';

  @override
  String get cheatToggleTheme => 'Đổi chủ đề';

  @override
  String get cheatSwipeUp => 'Vuốt lên';

  @override
  String get cheatSearch => 'Tìm kiếm';

  @override
  String get cheatSwipeDown => 'Vuốt xuống';

  @override
  String cheatQuickApp(int number) {
    return 'Ứng dụng mở nhanh $number';
  }

  @override
  String get cheatTapWidget => 'Nhấn tiện ích';

  @override
  String get cheatOpenLinkedApp => 'Mở ứng dụng đã liên kết';

  @override
  String get cheatHoldClock => 'Nhấn giữ đồng hồ';

  @override
  String get cheatAlarmMaker => 'Tạo báo thức';

  @override
  String get cheatHoldEvent => 'Nhấn giữ sự kiện';

  @override
  String get cheatTodoList => 'Danh sách việc cần làm';

  @override
  String get cheatHoldTemp => 'Nhấn giữ nhiệt độ';

  @override
  String get cheatSunUv => 'Bình minh/hoàng hôn, UV';

  @override
  String get onboardingWelcomeTitle => 'Chào mừng đến với Mars';

  @override
  String get onboardingWelcomeBody => 'Ở đây không có nhiều thứ. Đó là chủ ý.';

  @override
  String get onboardingShortcutsTitle => 'Lối tắt ứng dụng';

  @override
  String get onboardingShortcutsBody =>
      '[Nhấn giữ một vị trí] để chọn ứng dụng. Nhấn để mở.';

  @override
  String get onboardingSearchBody => '[Vuốt lên] để tìm ứng dụng khác.';

  @override
  String get onboardingSettingsBody =>
      '[Nhấn giữ chỗ trống bất kỳ] để tùy chỉnh Mars.';

  @override
  String get onboardingRestTitle => 'Khám phá phần còn lại';

  @override
  String get onboardingRestBody =>
      'Tiện ích, chủ đề, thao tác. Tự khám phá dần hoặc xem [hướng dẫn thao tác] trong Cài đặt.';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingBack => 'Quay lại';

  @override
  String get onboardingNext => 'Tiếp';

  @override
  String get appMenuRename => 'Đổi tên';

  @override
  String get appMenuHide => 'Ẩn';

  @override
  String get appMenuInfo => 'Thông tin ứng dụng';

  @override
  String get appMenuUninstall => 'Gỡ cài đặt';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Đã đổi tên “$oldName” thành “$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Đã đặt lại tên thành “$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Đã ẩn $appName';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Đổi tên “$appName”';
  }

  @override
  String get renameHint => 'Nhập tên mới';

  @override
  String get renameErrorEmpty => 'Tên không được để trống.';

  @override
  String get renameChange => 'Đổi tên';

  @override
  String get todoTitle => 'Việc cần làm';

  @override
  String get todoClearAll => 'xóa tất cả';

  @override
  String get todoHint => 'Nhập việc cần làm';

  @override
  String get calendarNoEvents => 'không có lịch';

  @override
  String get alarmDialogTitle => 'Tạo báo thức mới';

  @override
  String get marsAppsAdd => '+ thêm ứng dụng';

  @override
  String get marsAppsAddTitle => 'Thêm bằng tên gói';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Xóa “$name”?';
  }

  @override
  String get remove => 'Xóa';

  @override
  String get add => 'Thêm';

  @override
  String get marsAppsInvalidPackage => 'Tên gói không hợp lệ.';

  @override
  String get marsAppsAlreadyListed => 'Đã có trong danh sách.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Vài năm trước, tôi đọc Digital Minimalism của Cal Newport và bắt đầu nghĩ xem làm thế nào để việc dùng điện thoại thông minh trở nên nhẹ nhàng và có chủ đích hơn. Tôi không thể chuyển sang dùng điện thoại phổ thông, nhưng muốn chiếc điện thoại của mình cũng mang lại cảm giác như vậy, nên tôi đã tự làm một trình khởi chạy như mình mong muốn.';

  @override
  String get aboutStory2 =>
      'Từ đó đến nay, ngày nào tôi cũng dùng ứng dụng này và dần điều chỉnh để phù hợp với cuộc sống thực tế. Theo thời gian, ứng dụng trở thành một màn hình chính nhanh gọn, giúp bớt xao nhãng, với những công cụ nhỏ được chăm chút và cách điều khiển bằng cử chỉ không gây phiền. Mục tiêu chưa bao giờ là thêm nhiều tính năng hơn, mà là giúp việc dùng điện thoại trở nên đơn giản hơn.';

  @override
  String get aboutStory3 =>
      'Ban đầu chỉ là công cụ cho riêng mình, giờ đây nó đã trở thành trải nghiệm dùng điện thoại mà tôi muốn chia sẻ với mọi người. Có lẽ ứng dụng cũng sẽ giúp việc dùng điện thoại trở nên nhẹ nhàng và có chủ đích hơn một chút. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Dữ liệu thời tiết từ $source ($license).';
  }

  @override
  String get aboutLicense => 'giấy phép';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Một bộ ứng dụng nhỏ, nhẹ nhàng, ngày càng có thêm thành viên, cùng hướng đến một ý tưởng: giải quyết tốt một vấn đề và không tranh giành sự chú ý. Không quảng cáo, không theo dõi, không có gì được thiết kế để gây nghiện. Tất cả do một người tạo ra, với niềm tin rằng công cụ phải phục vụ người dùng, chứ không thao túng họ.';

  @override
  String get aboutMoreApps => 'Các ứng dụng Mars khác';

  @override
  String get aboutGetInTouch => 'Liên hệ';

  @override
  String get aboutRate => 'Đánh giá Mars Launcher';
}
