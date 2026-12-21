// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get settingsCheatSheet => 'Panduan gestur';

  @override
  String get settingsSetDefaultLauncher => 'Setel layar utama default';

  @override
  String get settingsSectionAppShortcuts => 'Pintasan aplikasi';

  @override
  String get settingsAppNumber => 'Jumlah pintasan';

  @override
  String get settingsSwipeLeft => 'Geser ke kiri';

  @override
  String get settingsSwipeRight => 'Geser ke kanan';

  @override
  String get settingsClock => 'Jam';

  @override
  String get settingsWeather => 'Cuaca';

  @override
  String get settingsBattery => 'Baterai';

  @override
  String get settingsCalendar => 'Kalender';

  @override
  String get settingsSectionAppearance => 'Tampilan';

  @override
  String get settingsFontSize => 'Ukuran font';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Warna latar belakang';

  @override
  String get settingsSearchColor => 'Warna teks pencarian';

  @override
  String get settingsSectionOther => 'Lainnya';

  @override
  String get settingsKeyboardOnSearch => 'Keyboard saat mencari';

  @override
  String get settingsHiddenApps => 'Aplikasi tersembunyi';

  @override
  String get settingsMarsApps => 'Aplikasi Mars';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get notSet => 'Belum diatur';

  @override
  String get cancel => 'Batal';

  @override
  String get done => 'Selesai';

  @override
  String get reset => 'Atur ulang';

  @override
  String get weatherDialogTitle => 'Aktifkan cuaca?';

  @override
  String get weatherDialogBody =>
      'Untuk menampilkan suhu saat ini, lokasi Anda dikirim secara anonim ke Open-Meteo.\n\nData ini hanya digunakan untuk pembaruan cuaca dan tidak pernah dilacak atau dijual.';

  @override
  String get weatherDialogEnable => 'Aktifkan';

  @override
  String get weatherPermissionRequired =>
      'Izin lokasi diperlukan untuk pembaruan cuaca';

  @override
  String get weatherPermissionOpenSettings =>
      'Izin lokasi diperlukan — membuka setelan aplikasi';

  @override
  String get cheatSheetTitle => 'Panduan gestur';

  @override
  String get cheatSectionCore => 'Dasar';

  @override
  String get cheatSectionNavigation => 'Navigasi';

  @override
  String get cheatSectionWidgets => 'Widget';

  @override
  String get cheatTapApp => 'Ketuk aplikasi';

  @override
  String get cheatOpen => 'Buka';

  @override
  String get cheatHoldApp => 'Tekan lama aplikasi';

  @override
  String get cheatSetApp => 'Pilih aplikasi';

  @override
  String get cheatHoldAnywhere => 'Tekan lama area kosong';

  @override
  String get cheatDoubleTap => 'Ketuk dua kali';

  @override
  String get cheatToggleTheme => 'Ganti tema';

  @override
  String get cheatSwipeUp => 'Geser ke atas';

  @override
  String get cheatSearch => 'Cari';

  @override
  String get cheatSwipeDown => 'Geser ke bawah';

  @override
  String cheatQuickApp(int number) {
    return 'Pintasan $number';
  }

  @override
  String get cheatTapWidget => 'Ketuk widget';

  @override
  String get cheatOpenLinkedApp => 'Buka aplikasi terkait';

  @override
  String get cheatHoldClock => 'Tekan lama jam';

  @override
  String get cheatAlarmMaker => 'Buat alarm';

  @override
  String get cheatHoldEvent => 'Tekan lama acara';

  @override
  String get cheatTodoList => 'Daftar tugas';

  @override
  String get cheatHoldTemp => 'Tekan lama suhu';

  @override
  String get cheatSunUv => 'Terbit/terbenam, UV';

  @override
  String get onboardingWelcomeTitle => 'Selamat datang di Mars';

  @override
  String get onboardingWelcomeBody => 'Tidak banyak isinya. Memang sengaja.';

  @override
  String get onboardingShortcutsTitle => 'Pintasan Anda';

  @override
  String get onboardingShortcutsBody =>
      '[Tekan lama slot] untuk memilih aplikasi. Ketuk untuk membukanya.';

  @override
  String get onboardingSearchBody =>
      '[Geser ke atas] untuk mencari aplikasi lain.';

  @override
  String get onboardingSettingsBody =>
      '[Tekan lama di ruang kosong] untuk mengatur Mars sesuai keinginan.';

  @override
  String get onboardingRestTitle => 'Sisanya terserah Anda';

  @override
  String get onboardingRestBody =>
      'Widget, tema, gestur. Coba sendiri, atau lihat [panduan gestur] di Setelan.';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingBack => 'Kembali';

  @override
  String get onboardingNext => 'Berikutnya';

  @override
  String get appMenuRename => 'Ganti nama';

  @override
  String get appMenuHide => 'Sembunyikan';

  @override
  String get appMenuInfo => 'Info aplikasi';

  @override
  String get appMenuUninstall => 'Uninstal';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Nama “$oldName” diganti menjadi “$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Nama dikembalikan ke “$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '“$appName” disembunyikan.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Ganti nama “$appName”';
  }

  @override
  String get renameHint => 'Masukkan nama baru';

  @override
  String get renameErrorEmpty => 'Nama tidak boleh kosong.';

  @override
  String get renameChange => 'Ubah';

  @override
  String get todoTitle => 'Daftar tugas';

  @override
  String get todoClearAll => 'hapus semua';

  @override
  String get todoHint => 'Masukkan tugas';

  @override
  String get calendarNoEvents => 'tak ada acara';

  @override
  String get alarmDialogTitle => 'Buat alarm baru';

  @override
  String get marsAppsAdd => '+ tambah aplikasi';

  @override
  String get marsAppsAddTitle => 'Tambah dengan nama paket';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Hapus “$name”?';
  }

  @override
  String get remove => 'Hapus';

  @override
  String get add => 'Tambah';

  @override
  String get marsAppsInvalidPackage => 'Nama paket tidak valid.';

  @override
  String get marsAppsAlreadyListed => 'Sudah ada di daftar.';

  @override
  String get marsAppsPlayStore => 'play store ↗';

  @override
  String get aboutStory1 =>
      'Beberapa tahun lalu, saya membaca Digital Minimalism karya Cal Newport dan mulai memikirkan cara menggunakan ponsel dengan lebih tenang dan terarah. Saya tidak bisa beralih ke ponsel sederhana tanpa aplikasi, tetapi ingin ponsel saya terasa seperti itu. Jadi, saya membuat layar utama yang selama ini saya cari.';

  @override
  String get aboutStory2 =>
      'Sejak itu, saya menggunakannya setiap hari dan perlahan menyesuaikannya dengan kebutuhan sehari-hari. Lama-kelamaan, aplikasi ini menjadi layar utama yang cepat dan membantu saya tetap fokus, dengan fitur-fitur kecil yang dirancang dengan cermat serta gestur yang tidak mengganggu. Tujuannya bukan terus menambah fitur, melainkan membuat ponsel terasa lebih mudah digunakan.';

  @override
  String get aboutStory3 =>
      'Awalnya, saya membuat aplikasi ini untuk dipakai sendiri. Lama-kelamaan, saya ingin berbagi pengalaman ini dengan orang lain. Mungkin aplikasi ini juga bisa membantu Anda menggunakan ponsel dengan lebih tenang dan terarah. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Data cuaca dari $source ($license).';
  }

  @override
  String get aboutLicense => 'lisensi';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Kumpulan aplikasi kecil yang terus berkembang, dibuat berdasarkan satu gagasan: selesaikan satu masalah dengan baik, tanpa mengganggu atau berebut perhatian Anda. Tanpa iklan, tanpa pelacakan, dan tanpa fitur yang sengaja membuat Anda ketagihan. Dibuat oleh satu orang dengan keyakinan bahwa aplikasi seharusnya membantu Anda, bukan memanipulasi Anda.';

  @override
  String get aboutMoreApps => 'Aplikasi Mars lainnya';

  @override
  String get aboutGetInTouch => 'Hubungi pengembang';

  @override
  String get aboutRate => 'Nilai Mars Launcher';
}
