// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'फ़्लटर डेमो';

  @override
  String get homeTitle => 'होम';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get homeHeading => 'यह एक सरल परीक्षण ऐप है';

  @override
  String get homeIntro =>
      'यह ऐप विचारों को आज़माने और सुविधाओं का परीक्षण करने के लिए एक छोटा-सा प्लेग्राउंड है। इसमें एक होम स्क्रीन और एक प्रोफ़ाइल स्क्रीन है, और आप नीचे दिए गए नेविगेशन बार से इनके बीच जा सकते हैं। यहाँ अभी कुछ भी असली नहीं है, इसलिए बेझिझक देखें।';

  @override
  String get homeSimpleCardTitle => 'साधारण कार्ड';

  @override
  String get homeSimpleCardSubtitle =>
      'गोल किनारों और ठोस बॉर्डर वाला कार्ड, जिसमें एक शीर्षक और एक उपशीर्षक है।';

  @override
  String get homeActionCardTitle => 'एक्शन कार्ड';

  @override
  String get homeActionCardSubtitle =>
      'वही कार्ड, जिसके नीचे एक प्राथमिक और एक द्वितीयक बटन है।';

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get profileName => 'नाम';

  @override
  String get commonAppLanguage => 'ऐप की भाषा';

  @override
  String get commonChooseLanguage => 'भाषा चुनें';
}
