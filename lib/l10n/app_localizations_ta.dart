// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appName => 'ROADSoS';

  @override
  String get sosActivating => 'SOS செயல்படுத்தப்படுகிறது…';

  @override
  String get imOkay => 'நான் நலமாக இருக்கிறேன்';

  @override
  String get cancelSos => 'SOS ஐ ரத்துசெய்';

  @override
  String get sosActive =>
      'SOS செயல்பாட்டில் உள்ளது — நேரலை இருப்பிடப் பகிர்வு ஆன்';

  @override
  String get triggerSos => 'SOS ஐத் தூண்டு';

  @override
  String get crashDetected => 'விபத்து கண்டறியப்பட்டது!';

  @override
  String get crashConfidence => 'விபத்து நம்பிக்கை';

  @override
  String get cprGuideTitle => 'CPR வழிகாட்டி';

  @override
  String get callEmergency => '112 ஐ அழைக்கவும்';

  @override
  String stepOf(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get previous => 'முந்தைய';

  @override
  String get next => 'அடுத்து';

  @override
  String get done => 'முடிந்தது';

  @override
  String get repeatNarration => 'விவரிப்பை மீண்டும் செய்யவும்';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get medicalProfile => 'மருத்துவ சுயவிவரம்';

  @override
  String get emergencyContacts => 'அவசரகால தொடர்புகள்';

  @override
  String get saveProfile => 'சுயவிவரத்தைச் சேமி';

  @override
  String get profileIncomplete => 'முழுமையடையவில்லை — முடிக்க தட்டவும்';

  @override
  String get noContactsYet => 'தொடர்புகள் இன்னும் சேர்க்கப்படவில்லை';

  @override
  String get bloodType => 'இரத்த வகை';

  @override
  String get allergies => 'ஒவ்வாமை';

  @override
  String get medications => 'மருந்துகள்';

  @override
  String get emergencyNotes => 'அவசரகால குறிப்புகள்';

  @override
  String get batteryPingToggleLabel => 'பேட்டரி பாதுகாப்பு பிங்';

  @override
  String get batteryPingTestButton => 'சோதனை பிங் அனுப்பவும்';

  @override
  String get testSosSms => 'SOS SMS ஐ சோதிக்கவும்';

  @override
  String get crashDetectionTitle => 'விபத்து கண்டறிதல்';

  @override
  String get narrationToggleLabel => 'CPR விவரிப்பு (TTS)';

  @override
  String get findHospital => 'மருத்துவமனையைக் கண்டுபிடி';

  @override
  String get firstAid => 'முதலுதவி';

  @override
  String get firstAidGuide => 'முதலுதவி வழிகாட்டி';

  @override
  String get welcomeTitle => 'ஒவ்வொரு நொடியும் முக்கியம்.';

  @override
  String get welcomeSubtitle =>
      'ROADSoS விபத்துகளைக் கண்டறிகிறது, உங்கள் தொடர்புகளை எச்சரிக்கிறது மற்றும் தானாகவே CPR மூலம் வழிகாட்டுகிறது.';

  @override
  String get navigateButton => 'வழிசெலுத்து';

  @override
  String get incidentHistory => 'சம்பவ வரலாறு';

  @override
  String get aboutRoadsos => 'ROADSoS பற்றி';

  @override
  String get languageSelectTitle => 'Language / மொழி / भाषा';

  @override
  String get cprStep1Tts =>
      'படி 1. பாதிக்கப்பட்டவரை அணுகும் முன் பாதுகாப்பிற்காக அந்த இடத்தைச் சரிபார்க்கவும்.';

  @override
  String get cprStep2Tts =>
      'படி 2. பாதிக்கப்பட்டவரின் பதிலளிப்பைச் சரிபார்க்கவும். அவர்களின் தோளைத் தட்டி சத்தமாக கேட்கவும்: நீங்கள் நலமா?';

  @override
  String get cprStep3Tts =>
      'படி 3. உதவிக்கு அழைக்கவும். நீங்கள் CPR ஐத் தொடங்கும் போது 112 ஐ அழைக்க ஒருவரிடம் சொல்லுங்கள்.';

  @override
  String get cprStep4Tts =>
      'படி 4. சுவாசப்பாதையைத் திறக்கவும். தலையை பின்னால் சாய்த்து தாடையை உயர்த்தவும்.';

  @override
  String get cprStep5Tts =>
      'படி 5. மார்பு அழுத்தங்களைத் தொடங்கவும். மார்பின் மையத்தில் நிமிடத்திற்கு 100 முதல் 120 முறை வேகமாகவும் பலமாகவும் அழுத்தவும்.';

  @override
  String get cprStep6Tts =>
      'படி 6. சுவாசத்தை வழங்கவும். மூக்கைக் கிள்ளி, உங்கள் வாயை அவர்களின் வாயின் மேல் வைத்து இரண்டு முறை ஊதவும்.';

  @override
  String get cprStep7Tts =>
      'படி 7. சுழற்சியைத் தொடரவும். 30 அழுத்தங்கள் பின்னர் 2 சுவாசங்கள். நிறுத்த வேண்டாம்.';

  @override
  String get cprStep8Tts =>
      'படி 8. உதவி வரும் வரை அல்லது பாதிக்கப்பட்டவர் குணமடையும் வரை தொடரவும்.';

  @override
  String get onboardingPermissionsTitle => 'அனுமதிகளை வழங்கவும்';

  @override
  String get onboardingMedicalTitle => 'மருத்துவ சுயவிவரத்தை அமைக்கவும்';

  @override
  String get onboardingContactTitle => 'அவசரகால தொடர்பைச் சேர்க்கவும்';

  @override
  String get onboardingGetStarted => 'தொடங்குங்கள்';

  @override
  String get skipForNow => 'இப்போதைக்குத் தவிர்க்கவும்';

  @override
  String get addContact => 'தொடர்பைச் சேர்க்கவும்';

  @override
  String get noIncidents => 'சம்பவங்கள் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get noIncidentsSubtitle =>
      'பாதுகாப்பாக இருங்கள் — உங்கள் வரலாறு இங்கே தோன்றும்.';
}
