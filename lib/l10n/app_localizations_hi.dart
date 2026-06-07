// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'ROADSoS';

  @override
  String get sosActivating => 'SOS सक्रिय हो रहा है…';

  @override
  String get imOkay => 'मैं ठीक हूँ';

  @override
  String get cancelSos => 'SOS रद्द करें';

  @override
  String get sosActive => 'SOS सक्रिय है — लाइव लोकेशन शेयरिंग ऑन';

  @override
  String get triggerSos => 'SOS ट्रिगर करें';

  @override
  String get crashDetected => 'दुर्घटना का पता चला!';

  @override
  String get crashConfidence => 'दुर्घटना विश्वास';

  @override
  String get cprGuideTitle => 'CPR गाइड';

  @override
  String get callEmergency => '112 पर कॉल करें';

  @override
  String stepOf(int current, int total) {
    return 'चरण $current / $total';
  }

  @override
  String get previous => 'पिछला';

  @override
  String get next => 'अगला';

  @override
  String get done => 'हो गया';

  @override
  String get repeatNarration => 'विवरण दोहराएं';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get medicalProfile => 'मेडिकल प्रोफाइल';

  @override
  String get emergencyContacts => 'आपातकालीन संपर्क';

  @override
  String get saveProfile => 'प्रोफाइल सहेजें';

  @override
  String get profileIncomplete => 'अधूरा — पूरा करने के लिए टैप करें';

  @override
  String get noContactsYet => 'अभी तक कोई संपर्क नहीं जोड़ा गया';

  @override
  String get bloodType => 'ब्लड ग्रुप';

  @override
  String get allergies => 'एलर्जी';

  @override
  String get medications => 'दवाएं';

  @override
  String get emergencyNotes => 'आपातकालीन नोट्स';

  @override
  String get batteryPingToggleLabel => 'बैटरी सुरक्षा पिंग';

  @override
  String get batteryPingTestButton => 'टेस्ट पिंग भेजें';

  @override
  String get testSosSms => 'SOS SMS टेस्ट करें';

  @override
  String get crashDetectionTitle => 'दुर्घटना का पता लगाना';

  @override
  String get narrationToggleLabel => 'CPR विवरण (TTS)';

  @override
  String get findHospital => 'अस्पताल खोजें';

  @override
  String get firstAid => 'प्राथमिक चिकित्सा';

  @override
  String get firstAidGuide => 'प्राथमिक चिकित्सा गाइड';

  @override
  String get welcomeTitle => 'हर सेकंड कीमती है।';

  @override
  String get welcomeSubtitle =>
      'ROADSoS दुर्घटनाओं का पता लगाता है, आपके संपर्कों को सचेत करता है, और स्वचालित रूप से CPR के माध्यम से मार्गदर्शन करता है।';

  @override
  String get navigateButton => 'नेविगेट करें';

  @override
  String get incidentHistory => 'घटना इतिहास';

  @override
  String get aboutRoadsos => 'ROADSoS के बारे में';

  @override
  String get languageSelectTitle => 'Language / மொழி / भाषा';

  @override
  String get cprStep1Tts =>
      'चरण 1. पीड़ित के पास जाने से पहले सुरक्षा के लिए घटनास्थल की जाँच करें।';

  @override
  String get cprStep2Tts =>
      'चरण 2. पीड़ित की प्रतिक्रिया की जाँच करें। उनके कंधे को थपथपाएं और चिल्लाएं: क्या आप ठीक हैं?';

  @override
  String get cprStep3Tts =>
      'चरण 3. मदद के लिए बुलाएं। जब आप CPR शुरू करें तो किसी से 112 पर कॉल करने के लिए कहें।';

  @override
  String get cprStep4Tts =>
      'चरण 4. वायुमार्ग खोलें। सिर को पीछे झुकाएं और ठुड्डी को ऊपर उठाएं।';

  @override
  String get cprStep5Tts =>
      'चरण 5. छाती को दबाना शुरू करें। छाती के केंद्र में प्रति मिनट 100 से 120 बार जोर से और तेजी से दबाएं।';

  @override
  String get cprStep6Tts =>
      'चरण 6. कृत्रिम सांस दें। नाक को दबाएं, अपना मुंह उनके मुंह पर रखें और दो सांसें दें।';

  @override
  String get cprStep7Tts =>
      'चरण 7. चक्र जारी रखें। 30 बार दबाना फिर 2 बार सांस देना। रुकें नहीं।';

  @override
  String get cprStep8Tts =>
      'चरण 8. तब तक जारी रखें जब तक मदद न मिल जाए या पीड़ित ठीक न हो जाए।';

  @override
  String get onboardingPermissionsTitle => 'अनुमतियाँ दें';

  @override
  String get onboardingMedicalTitle => 'मेडिकल प्रोफाइल सेट करें';

  @override
  String get onboardingContactTitle => 'आपातकालीन संपर्क जोड़ें';

  @override
  String get onboardingGetStarted => 'शुरू करें';

  @override
  String get skipForNow => 'अभी के लिए छोड़ें';

  @override
  String get addContact => 'संपर्क जोड़ें';

  @override
  String get noIncidents => 'कोई घटना दर्ज नहीं';

  @override
  String get noIncidentsSubtitle =>
      'सुरक्षित रहें — आपका इतिहास यहाँ दिखाई देगा।';
}
