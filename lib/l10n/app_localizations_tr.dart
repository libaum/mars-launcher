// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsCheatSheet => 'Hareket listesi';

  @override
  String get settingsSetDefaultLauncher => 'Varsayılan ana ekran';

  @override
  String get settingsSectionAppShortcuts => 'Uygulama kısayolları';

  @override
  String get settingsAppNumber => 'Uygulama sayısı';

  @override
  String get settingsSwipeLeft => 'Sola kaydırın';

  @override
  String get settingsSwipeRight => 'Sağa kaydırın';

  @override
  String get settingsClock => 'Saat';

  @override
  String get settingsWeather => 'Hava durumu';

  @override
  String get settingsBattery => 'Pil';

  @override
  String get settingsCalendar => 'Takvim';

  @override
  String get settingsSectionAppearance => 'Görünüm';

  @override
  String get settingsFontSize => 'Yazı boyutu';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Arka plan rengi';

  @override
  String get settingsSearchColor => 'Arama metni rengi';

  @override
  String get settingsSectionOther => 'Diğer';

  @override
  String get settingsKeyboardOnSearch => 'Aramada klavye açılsın';

  @override
  String get settingsHiddenApps => 'Gizli uygulamalar';

  @override
  String get settingsMarsApps => 'Mars uygulamaları';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get notSet => 'Seçilmedi';

  @override
  String get cancel => 'İptal';

  @override
  String get done => 'Tamam';

  @override
  String get reset => 'Sıfırla';

  @override
  String get weatherDialogTitle => 'Hava durumu açılsın mı?';

  @override
  String get weatherDialogBody =>
      'Güncel sıcaklığı göstermek için konumun Open-Meteo ile anonim olarak paylaşılır.\n\nBu veri yalnızca hava durumu güncellemeleri için kullanılır; izlenmez veya satılmaz.';

  @override
  String get weatherDialogEnable => 'Etkinleştir';

  @override
  String get weatherPermissionRequired =>
      'Hava durumu güncellemeleri için konum izni gerekli';

  @override
  String get weatherPermissionOpenSettings =>
      'Konum izni gerekli — uygulama ayarları açılıyor';

  @override
  String get cheatSheetTitle => 'Hareket listesi';

  @override
  String get cheatSectionCore => 'Temel';

  @override
  String get cheatSectionNavigation => 'Gezinme';

  @override
  String get cheatSectionWidgets => 'Widget\'lar';

  @override
  String get cheatTapApp => 'Uygulamaya dokunun';

  @override
  String get cheatOpen => 'Açılır';

  @override
  String get cheatHoldApp => 'Uygulamayı basılı tutun';

  @override
  String get cheatSetApp => 'Uygulamayı seç';

  @override
  String get cheatHoldAnywhere => 'Boş alanı basılı tutun';

  @override
  String get cheatDoubleTap => 'İki kez dokunun';

  @override
  String get cheatToggleTheme => 'Temayı değiştirin';

  @override
  String get cheatSwipeUp => 'Yukarı kaydırın';

  @override
  String get cheatSearch => 'Arama';

  @override
  String get cheatSwipeDown => 'Aşağı kaydırın';

  @override
  String cheatQuickApp(int number) {
    return 'Hızlı uygulama $number';
  }

  @override
  String get cheatTapWidget => 'Widget\'a dokunun';

  @override
  String get cheatOpenLinkedApp => 'Bağlı uygulama açılır';

  @override
  String get cheatHoldClock => 'Saati basılı tutun';

  @override
  String get cheatAlarmMaker => 'Alarm kur';

  @override
  String get cheatHoldEvent => 'Etkinliği basılı tutun';

  @override
  String get cheatTodoList => 'Yapılacaklar listesi';

  @override
  String get cheatHoldTemp => 'Sıcaklığı basılı tutun';

  @override
  String get cheatSunUv => 'Gün doğumu/batımı, UV';

  @override
  String get onboardingWelcomeTitle => 'Mars\'a hoş geldin';

  @override
  String get onboardingWelcomeBody => 'Burada pek bir şey yok. Amaç da bu.';

  @override
  String get onboardingShortcutsTitle => 'Kısayolların';

  @override
  String get onboardingShortcutsBody =>
      'Uygulama seçmek için [bir alanı basılı tut]. Açmak için dokun.';

  @override
  String get onboardingSearchBody =>
      'Başka uygulamaları bulmak için [yukarı kaydır].';

  @override
  String get onboardingSettingsBody =>
      'Mars\'ı kendine göre ayarlamak için [boş alana basılı tut].';

  @override
  String get onboardingRestTitle => 'Gerisi sana kalmış';

  @override
  String get onboardingRestBody =>
      'Widget\'lar, temalar, hareketler. İlerledikçe keşfet veya Ayarlar\'daki [hareket listesine] göz at.';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingBack => 'Geri';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get appMenuRename => 'Yeniden adlandır';

  @override
  String get appMenuHide => 'Gizle';

  @override
  String get appMenuInfo => 'Uygulama bilgileri';

  @override
  String get appMenuUninstall => 'Kaldır';

  @override
  String toastRenamed(String oldName, String newName) {
    return '“$oldName” adı “$newName” olarak değiştirildi.';
  }

  @override
  String toastNameReset(String name) {
    return 'Ad “$name” olarak geri yüklendi';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName artık gizli';
  }

  @override
  String renameDialogTitle(String appName) {
    return '“$appName” adını değiştir';
  }

  @override
  String get renameHint => 'Yeni adı girin';

  @override
  String get renameErrorEmpty => 'Ad boş bırakılamaz.';

  @override
  String get renameChange => 'Değiştir';

  @override
  String get todoTitle => 'Yapılacaklar';

  @override
  String get todoClearAll => 'tümünü sil';

  @override
  String get todoHint => 'Yapılacak ekle';

  @override
  String get calendarNoEvents => 'etkinlik yok';

  @override
  String get alarmDialogTitle => 'Yeni alarm kur';

  @override
  String get marsAppsAdd => '+ uygulama ekle';

  @override
  String get marsAppsAddTitle => 'Paket adıyla ekle';

  @override
  String marsAppsRemoveTitle(String name) {
    return '“$name” kaldırılsın mı?';
  }

  @override
  String get remove => 'Kaldır';

  @override
  String get add => 'Ekle';

  @override
  String get marsAppsInvalidPackage => 'Geçerli bir paket adı değil.';

  @override
  String get marsAppsAlreadyListed => 'Listede zaten var.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Birkaç yıl önce Cal Newport\'un Dijital Minimalizm kitabını okudum ve akıllı telefonumu nasıl daha sakin, daha bilinçli kullanabileceğimi düşünmeye başladım. Tuşlu telefona geçemedim ama kendi telefonumun da öyle hissettirmesini istedim. Bu yüzden aradığım ana ekran uygulamasını kendim yaptım.';

  @override
  String get aboutStory2 =>
      'O günden beri her gün kullandım ve hayatıma uyacak şekilde yavaş yavaş değiştirdim. Zamanla hızlı ve sade bir ana ekrana dönüştü; küçük, özenle düşünülmüş araçlar ve göze batmayan hareketlerle. Amacım hiçbir zaman daha fazlasını eklemek değil, telefonumu kullanmayı kolaylaştırmaktı.';

  @override
  String get aboutStory3 =>
      'Kişisel bir araç olarak başlayan şey, başkalarıyla paylaşmak istediğim telefon deneyimine dönüştü. Belki senin de telefonunu daha sakin ve bilinçli kullanmana yardımcı olur. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Hava durumu verisi: $source ($license).';
  }

  @override
  String get aboutLicense => 'lisans';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Tek bir fikre dayanan, giderek büyüyen küçük ve sakin araçlar ailesi: bir sorunu iyi çözmek ve dikkatini çekmeye çalışmamak. Reklam yok, takip yok, seni kendine bağlamak için tasarlanmış hiçbir şey yok. Tek kişinin inandığı için yaptığı araçlar: sana hizmet eden, seni yönlendirmeyen araçlar.';

  @override
  String get aboutMoreApps => 'Diğer Mars uygulamaları';

  @override
  String get aboutGetInTouch => 'İletişime geç';

  @override
  String get aboutRate => 'Mars Launcher\'a puan ver';
}
