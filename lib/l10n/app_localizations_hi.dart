// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get settingsCheatSheet => 'जेस्चर की सूची';

  @override
  String get settingsSetDefaultLauncher => 'डिफ़ॉल्ट होम ऐप चुनें';

  @override
  String get settingsSectionAppShortcuts => 'ऐप शॉर्टकट';

  @override
  String get settingsAppNumber => 'ऐप की संख्या';

  @override
  String get settingsSwipeLeft => 'बाएं स्वाइप करें';

  @override
  String get settingsSwipeRight => 'दाएं स्वाइप करें';

  @override
  String get settingsClock => 'घड़ी';

  @override
  String get settingsWeather => 'मौसम';

  @override
  String get settingsBattery => 'बैटरी';

  @override
  String get settingsCalendar => 'कैलेंडर';

  @override
  String get settingsSectionAppearance => 'दिखावट';

  @override
  String get settingsFontSize => 'फ़ॉन्ट का साइज़';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'बैकग्राउंड का रंग';

  @override
  String get settingsSearchColor => 'खोज के टेक्स्ट का रंग';

  @override
  String get settingsSectionOther => 'अन्य';

  @override
  String get settingsKeyboardOnSearch => 'खोजते समय कीबोर्ड खोलें';

  @override
  String get settingsHiddenApps => 'छिपे हुए ऐप';

  @override
  String get settingsMarsApps => 'Mars के ऐप';

  @override
  String get settingsAbout => 'ऐप के बारे में';

  @override
  String get notSet => 'सेट नहीं है';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get done => 'हो गया';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get weatherDialogTitle => 'मौसम दिखाएं?';

  @override
  String get weatherDialogBody =>
      'अभी का तापमान दिखाने के लिए आपकी लोकेशन Open-Meteo को गुमनाम रूप से भेजी जाती है।\n\nइस डेटा का इस्तेमाल सिर्फ़ मौसम की जानकारी देने के लिए होता है। इसे कभी ट्रैक नहीं किया जाता, न ही बेचा जाता है।';

  @override
  String get weatherDialogEnable => 'चालू करें';

  @override
  String get weatherPermissionRequired =>
      'मौसम की जानकारी के लिए लोकेशन की अनुमति ज़रूरी है';

  @override
  String get weatherPermissionOpenSettings =>
      'लोकेशन की अनुमति चाहिए — ऐप की सेटिंग खुल रही है';

  @override
  String get cheatSheetTitle => 'जेस्चर की सूची';

  @override
  String get cheatSectionCore => 'बुनियादी';

  @override
  String get cheatSectionNavigation => 'नेविगेशन';

  @override
  String get cheatSectionWidgets => 'विजेट';

  @override
  String get cheatTapApp => 'ऐप पर टैप करें';

  @override
  String get cheatOpen => 'खोलें';

  @override
  String get cheatHoldApp => 'ऐप दबाकर रखें';

  @override
  String get cheatSetApp => 'ऐप चुनें';

  @override
  String get cheatHoldAnywhere => 'खाली जगह दबाकर रखें';

  @override
  String get cheatDoubleTap => 'दो बार टैप करें';

  @override
  String get cheatToggleTheme => 'थीम बदलें';

  @override
  String get cheatSwipeUp => 'ऊपर स्वाइप करें';

  @override
  String get cheatSearch => 'खोजें';

  @override
  String get cheatSwipeDown => 'नीचे स्वाइप करें';

  @override
  String cheatQuickApp(int number) {
    return 'स्वाइप वाला ऐप $number';
  }

  @override
  String get cheatTapWidget => 'विजेट पर टैप करें';

  @override
  String get cheatOpenLinkedApp => 'जुड़ा हुआ ऐप खोलें';

  @override
  String get cheatHoldClock => 'घड़ी दबाकर रखें';

  @override
  String get cheatAlarmMaker => 'अलार्म लगाएं';

  @override
  String get cheatHoldEvent => 'इवेंट दबाकर रखें';

  @override
  String get cheatTodoList => 'कामों की सूची';

  @override
  String get cheatHoldTemp => 'तापमान दबाकर रखें';

  @override
  String get cheatSunUv => 'सूर्योदय/सूर्यास्त, UV';

  @override
  String get onboardingWelcomeTitle => 'Mars में आपका स्वागत है';

  @override
  String get onboardingWelcomeBody =>
      'यहाँ ज़्यादा कुछ नहीं है। ऐसा ही जानबूझकर रखा गया है।';

  @override
  String get onboardingShortcutsTitle => 'आपके ऐप शॉर्टकट';

  @override
  String get onboardingShortcutsBody =>
      'ऐप चुनने के लिए [जगह दबाकर रखें]। खोलने के लिए उस पर टैप करें।';

  @override
  String get onboardingSearchBody =>
      'कोई और ऐप खोजने के लिए [ऊपर स्वाइप करें]।';

  @override
  String get onboardingSettingsBody =>
      'Mars को अपने हिसाब से ढालने के लिए [किसी भी खाली जगह पर दबाकर रखें]।';

  @override
  String get onboardingRestTitle => 'बाकी ख़ुद देखें';

  @override
  String get onboardingRestBody =>
      'विजेट, थीम और जेस्चर। इन्हें इस्तेमाल करते-करते जानें, या सेटिंग में [जेस्चर की सूची] देखें।';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get onboardingBack => 'पीछे';

  @override
  String get onboardingNext => 'आगे';

  @override
  String get appMenuRename => 'नाम बदलें';

  @override
  String get appMenuHide => 'छिपाएं';

  @override
  String get appMenuInfo => 'ऐप की जानकारी';

  @override
  String get appMenuUninstall => 'अनइंस्टॉल करें';

  @override
  String toastRenamed(String oldName, String newName) {
    return '“$oldName” का नाम बदलकर “$newName” कर दिया गया।';
  }

  @override
  String toastNameReset(String name) {
    return 'नाम फिर से “$name” कर दिया गया';
  }

  @override
  String toastAppHidden(String appName) {
    return 'अब $appName छिपा हुआ है।';
  }

  @override
  String renameDialogTitle(String appName) {
    return '“$appName” का नाम बदलें';
  }

  @override
  String get renameHint => 'नया नाम लिखें';

  @override
  String get renameErrorEmpty => 'नाम खाली नहीं हो सकता।';

  @override
  String get renameChange => 'बदलें';

  @override
  String get todoTitle => 'कामों की सूची';

  @override
  String get todoClearAll => 'सब हटाएं';

  @override
  String get todoHint => 'काम लिखें';

  @override
  String get calendarNoEvents => 'कोई इवेंट नहीं';

  @override
  String get alarmDialogTitle => 'नया अलार्म लगाएं';

  @override
  String get marsAppsAdd => '+ ऐप जोड़ें';

  @override
  String get marsAppsAddTitle => 'पैकेज के नाम से जोड़ें';

  @override
  String marsAppsRemoveTitle(String name) {
    return '“$name” हटाएं?';
  }

  @override
  String get remove => 'हटाएं';

  @override
  String get add => 'जोड़ें';

  @override
  String get marsAppsInvalidPackage => 'पैकेज का नाम मान्य नहीं है।';

  @override
  String get marsAppsAlreadyListed => 'पहले से सूची में है।';

  @override
  String get marsAppsPlayStore => 'प्ले स्टोर ↗';

  @override
  String get aboutStory1 =>
      'कुछ साल पहले मैंने कैल न्यूपोर्ट की “Digital Minimalism” पढ़ी। तब सोचने लगा कि स्मार्टफ़ोन को ऐसा कैसे बनाया जाए कि वह कम ध्यान भटकाए और उसका इस्तेमाल सोच-समझकर हो। बिना ऐप वाला सादा फ़ोन इस्तेमाल करना मेरे लिए मुमकिन नहीं था, पर अपने फ़ोन में वैसी ही सादगी चाहता था। इसलिए जो लॉन्चर मुझे चाहिए था, वह मैंने ख़ुद बना लिया।';

  @override
  String get aboutStory2 =>
      'तब से इसे रोज़ इस्तेमाल करता आया हूं और धीरे-धीरे अपनी रोज़मर्रा की ज़रूरतों के हिसाब से बदलता रहा हूं। समय के साथ यह एक तेज़, ध्यान कम भटकाने वाली होम स्क्रीन बन गई। इसमें छोटे, सोच-समझकर बनाए गए टूल हैं और जेस्चर से काम होते हैं। ये ज़रूरत पड़ने पर काम आते हैं, बाकी समय आपका ध्यान नहीं खींचते। मकसद कभी ज़्यादा चीज़ें जोड़ना नहीं था, बस फ़ोन का इस्तेमाल आसान बनाना था।';

  @override
  String get aboutStory3 =>
      'जो शुरुआत में सिर्फ़ मेरे काम की चीज़ थी, वह फ़ोन इस्तेमाल करने का ऐसा तरीका बन गई जिसे मैं दूसरों के साथ बांटना चाहता था। शायद इससे आपका फ़ोन भी थोड़ा कम ध्यान भटकाए और आप उसे ज़रूरत के हिसाब से इस्तेमाल कर पाएं। :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'मौसम का डेटा $source से ($license)।';
  }

  @override
  String get aboutLicense => 'लाइसेंस';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. छोटे, शांत टूल का एक बढ़ता हुआ परिवार। सबके पीछे एक ही सोच है: एक समस्या को अच्छे से हल करना और कभी आपका ध्यान खींचने की होड़ में न लगना। न विज्ञापन, न ट्रैकिंग, न आपको उलझाए रखने वाली कोई चीज़। इसी सोच पर भरोसा रखने वाले एक व्यक्ति ने इन्हें बनाया है — ऐसे टूल जो आपके काम आएं, आपको अपने हिसाब से न चलाएं।';

  @override
  String get aboutMoreApps => 'Mars के और ऐप';

  @override
  String get aboutGetInTouch => 'संपर्क करें';

  @override
  String get aboutRate => 'Mars Launcher को रेटिंग दें';
}
