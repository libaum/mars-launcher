// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsCheatSheet => 'ท่าทางทั้งหมด';

  @override
  String get settingsSetDefaultLauncher => 'ตั้งเป็นแอปหน้าจอหลักเริ่มต้น';

  @override
  String get settingsSectionAppShortcuts => 'ทางลัดแอป';

  @override
  String get settingsAppNumber => 'จำนวนทางลัดแอป';

  @override
  String get settingsSwipeLeft => 'ปัดซ้าย';

  @override
  String get settingsSwipeRight => 'ปัดขวา';

  @override
  String get settingsClock => 'นาฬิกา';

  @override
  String get settingsWeather => 'สภาพอากาศ';

  @override
  String get settingsBattery => 'แบตเตอรี่';

  @override
  String get settingsCalendar => 'ปฏิทิน';

  @override
  String get settingsSectionAppearance => 'รูปลักษณ์';

  @override
  String get settingsFontSize => 'ขนาดแบบอักษร';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'สีพื้นหลัง';

  @override
  String get settingsSearchColor => 'สีข้อความค้นหา';

  @override
  String get settingsSectionOther => 'อื่นๆ';

  @override
  String get settingsKeyboardOnSearch => 'แสดงแป้นพิมพ์เมื่อค้นหา';

  @override
  String get settingsHiddenApps => 'แอปที่ซ่อน';

  @override
  String get settingsMarsApps => 'แอป Mars';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get notSet => 'ยังไม่ได้ตั้งค่า';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get done => 'เสร็จสิ้น';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get weatherDialogTitle => 'เปิดใช้สภาพอากาศไหม';

  @override
  String get weatherDialogBody =>
      'ตำแหน่งของคุณจะถูกส่งไปยัง Open-Meteo โดยไม่ระบุตัวตน เพื่อแสดงอุณหภูมิปัจจุบัน\n\nข้อมูลนี้ใช้เพื่ออัปเดตสภาพอากาศเท่านั้น ไม่มีการติดตามหรือนำไปขาย';

  @override
  String get weatherDialogEnable => 'เปิดใช้';

  @override
  String get weatherPermissionRequired =>
      'ต้องอนุญาตให้เข้าถึงตำแหน่งเพื่ออัปเดตสภาพอากาศ';

  @override
  String get weatherPermissionOpenSettings =>
      'ต้องอนุญาตให้เข้าถึงตำแหน่ง — กำลังเปิดการตั้งค่าแอป';

  @override
  String get cheatSheetTitle => 'ท่าทางทั้งหมด';

  @override
  String get cheatSectionCore => 'พื้นฐาน';

  @override
  String get cheatSectionNavigation => 'การนำทาง';

  @override
  String get cheatSectionWidgets => 'วิดเจ็ต';

  @override
  String get cheatTapApp => 'แตะที่แอป';

  @override
  String get cheatOpen => 'เปิด';

  @override
  String get cheatHoldApp => 'กดค้างที่แอป';

  @override
  String get cheatSetApp => 'เลือกแอป';

  @override
  String get cheatHoldAnywhere => 'กดค้างที่พื้นที่ว่าง';

  @override
  String get cheatDoubleTap => 'แตะสองครั้ง';

  @override
  String get cheatToggleTheme => 'สลับธีม';

  @override
  String get cheatSwipeUp => 'ปัดขึ้น';

  @override
  String get cheatSearch => 'ค้นหา';

  @override
  String get cheatSwipeDown => 'ปัดลง';

  @override
  String cheatQuickApp(int number) {
    return 'แอปด่วน $number';
  }

  @override
  String get cheatTapWidget => 'แตะที่วิดเจ็ต';

  @override
  String get cheatOpenLinkedApp => 'เปิดแอปที่ตั้งไว้';

  @override
  String get cheatHoldClock => 'กดค้างที่นาฬิกา';

  @override
  String get cheatAlarmMaker => 'ตั้งนาฬิกาปลุก';

  @override
  String get cheatHoldEvent => 'กดค้างที่กิจกรรม';

  @override
  String get cheatTodoList => 'รายการสิ่งที่ต้องทำ';

  @override
  String get cheatHoldTemp => 'กดค้างที่อุณหภูมิ';

  @override
  String get cheatSunUv => 'อาทิตย์ขึ้น/ตก, UV';

  @override
  String get onboardingWelcomeTitle => 'ยินดีต้อนรับสู่ Mars';

  @override
  String get onboardingWelcomeBody =>
      'หน้าจอนี้มีอะไรไม่มาก นั่นแหละคือความตั้งใจ';

  @override
  String get onboardingShortcutsTitle => 'ทางลัดแอปของคุณ';

  @override
  String get onboardingShortcutsBody =>
      '[กดค้างที่ช่อง] เพื่อเลือกแอป แตะเพื่อเปิด';

  @override
  String get onboardingSearchBody => '[ปัดขึ้น] เพื่อค้นหาแอปอื่นๆ';

  @override
  String get onboardingSettingsBody =>
      '[กดค้างบนพื้นที่ว่าง] เพื่อปรับ Mars ให้เป็นแบบที่ต้องการ';

  @override
  String get onboardingRestTitle => 'ที่เหลือให้คุณค้นพบ';

  @override
  String get onboardingRestBody =>
      'วิดเจ็ต ธีม ท่าทาง ลองสำรวจไปทีละอย่าง หรือดู [ท่าทางทั้งหมด] ในการตั้งค่า';

  @override
  String get onboardingSkip => 'ข้าม';

  @override
  String get onboardingBack => 'กลับ';

  @override
  String get onboardingNext => 'ถัดไป';

  @override
  String get appMenuRename => 'เปลี่ยนชื่อ';

  @override
  String get appMenuHide => 'ซ่อน';

  @override
  String get appMenuInfo => 'ข้อมูลแอป';

  @override
  String get appMenuUninstall => 'ถอนการติดตั้ง';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'เปลี่ยนชื่อจาก “$oldName” เป็น “$newName” แล้ว';
  }

  @override
  String toastNameReset(String name) {
    return 'คืนชื่อเป็น “$name” แล้ว';
  }

  @override
  String toastAppHidden(String appName) {
    return 'ซ่อน $appName แล้ว';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'เปลี่ยนชื่อ “$appName”';
  }

  @override
  String get renameHint => 'ป้อนชื่อใหม่';

  @override
  String get renameErrorEmpty => 'ชื่อต้องไม่ว่าง';

  @override
  String get renameChange => 'เปลี่ยน';

  @override
  String get todoTitle => 'สิ่งที่ต้องทำ';

  @override
  String get todoClearAll => 'ล้างทั้งหมด';

  @override
  String get todoHint => 'เพิ่มสิ่งที่ต้องทำ';

  @override
  String get calendarNoEvents => 'ไม่มีกิจกรรม';

  @override
  String get alarmDialogTitle => 'ตั้งนาฬิกาปลุกใหม่';

  @override
  String get marsAppsAdd => '+ เพิ่มแอป';

  @override
  String get marsAppsAddTitle => 'เพิ่มด้วยชื่อแพ็กเกจ';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'นำ “$name” ออกจากรายการไหม';
  }

  @override
  String get remove => 'นำออก';

  @override
  String get add => 'เพิ่ม';

  @override
  String get marsAppsInvalidPackage => 'ชื่อแพ็กเกจไม่ถูกต้อง';

  @override
  String get marsAppsAlreadyListed => 'มีในรายการแล้ว';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'เมื่อไม่กี่ปีก่อน ฉันอ่านหนังสือ Digital Minimalism ของ Cal Newport แล้วเริ่มคิดว่า สมาร์ตโฟนจะทำให้รู้สึกสงบและใช้อย่างตั้งใจมากขึ้นได้ไหม ฉันเปลี่ยนไปใช้โทรศัพท์ธรรมดาไม่ได้ แต่อยากให้มือถือของตัวเองเป็นแบบนั้น จึงทำแอปหน้าจอหลักที่หาไม่เจอขึ้นมา';

  @override
  String get aboutStory2 =>
      'ตั้งแต่นั้นมาก็ใช้ทุกวัน และค่อยๆ ปรับให้เข้ากับชีวิตจริงของตัวเอง จนกลายเป็นหน้าจอหลักที่ใช้งานได้รวดเร็วและไม่วอกแวก มีเครื่องมือเล็กๆ ที่ใส่ใจในรายละเอียดและใช้ผ่านท่าทาง โดยไม่คอยรบกวน เป้าหมายไม่ใช่การเพิ่มอะไรให้มากขึ้น แต่อยากให้การใช้มือถือเรียบง่ายขึ้น';

  @override
  String get aboutStory3 =>
      'จากเครื่องมือที่ทำไว้ใช้เอง ก็กลายเป็นรูปแบบการใช้โทรศัพท์ที่ฉันอยากแบ่งปันกับคนอื่น บางทีมันอาจช่วยให้คุณใช้โทรศัพท์ได้อย่างสงบและตั้งใจขึ้นอีกนิดเช่นกัน :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'ข้อมูลสภาพอากาศจาก $source ($license)';
  }

  @override
  String get aboutLicense => 'ใบอนุญาต';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. กลุ่มแอปเล็กๆ ที่เรียบสงบและมีเพิ่มขึ้นเรื่อยๆ สร้างจากแนวคิดเดียวกัน: แก้ปัญหาหนึ่งอย่างให้ดี และไม่แย่งความสนใจของคุณ ไม่มีโฆษณา ไม่มีการติดตาม ไม่มีอะไรที่ออกแบบมาให้คุณติดการใช้งาน ทำโดยคนคนเดียว เพราะเชื่อในแนวคิดนี้ — เครื่องมือที่ช่วยคุณ ไม่ใช่ควบคุมคุณ';

  @override
  String get aboutMoreApps => 'แอป Mars เพิ่มเติม';

  @override
  String get aboutGetInTouch => 'ติดต่อ';

  @override
  String get aboutRate => 'ให้คะแนน Mars Launcher';
}
