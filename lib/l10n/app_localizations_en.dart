// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ROADSoS';

  @override
  String get sosActivating => 'SOS Activating…';

  @override
  String get imOkay => 'I\'M OKAY';

  @override
  String get cancelSos => 'Cancel SOS';

  @override
  String get sosActive => 'SOS ACTIVE — Live location sharing ON';

  @override
  String get triggerSos => 'TRIGGER SOS';

  @override
  String get crashDetected => 'Crash Detected!';

  @override
  String get crashConfidence => 'Crash confidence';

  @override
  String get cprGuideTitle => 'CPR Guide';

  @override
  String get callEmergency => 'Call 112';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get done => 'Done';

  @override
  String get repeatNarration => 'Repeat narration';

  @override
  String get settings => 'Settings';

  @override
  String get medicalProfile => 'Medical Profile';

  @override
  String get emergencyContacts => 'Emergency Contacts';

  @override
  String get saveProfile => 'Save Profile';

  @override
  String get profileIncomplete => 'Incomplete — tap to complete';

  @override
  String get noContactsYet => 'No contacts added yet';

  @override
  String get bloodType => 'Blood Type';

  @override
  String get allergies => 'Allergies';

  @override
  String get medications => 'Medications';

  @override
  String get emergencyNotes => 'Emergency Notes';

  @override
  String get batteryPingToggleLabel => 'Battery Safety Ping';

  @override
  String get batteryPingTestButton => 'Send Test Ping';

  @override
  String get testSosSms => 'Test SOS SMS';

  @override
  String get crashDetectionTitle => 'Crash Detection';

  @override
  String get narrationToggleLabel => 'CPR Narration (TTS)';

  @override
  String get findHospital => 'Find Hospital';

  @override
  String get firstAid => 'First Aid';

  @override
  String get firstAidGuide => 'First Aid Guide';

  @override
  String get welcomeTitle => 'Every second counts.';

  @override
  String get welcomeSubtitle =>
      'ROADSoS detects crashes, alerts your contacts, and guides bystanders through CPR — automatically.';

  @override
  String get navigateButton => 'Navigate';

  @override
  String get incidentHistory => 'Incident History';

  @override
  String get aboutRoadsos => 'About ROADSoS';

  @override
  String get languageSelectTitle => 'Language / மொழி / भाषा';

  @override
  String get cprStep1Tts =>
      'Step 1. Check the scene for safety before approaching the victim.';

  @override
  String get cprStep2Tts =>
      'Step 2. Check the victim for responsiveness. Tap their shoulder and shout: Are you okay?';

  @override
  String get cprStep3Tts =>
      'Step 3. Call for help. Ask someone to call 112 while you begin CPR.';

  @override
  String get cprStep4Tts =>
      'Step 4. Open the airway. Tilt the head back and lift the chin.';

  @override
  String get cprStep5Tts =>
      'Step 5. Begin chest compressions. Push hard and fast at the centre of the chest, 100 to 120 beats per minute.';

  @override
  String get cprStep6Tts =>
      'Step 6. Give rescue breaths. Pinch the nose, seal your mouth over theirs, and give two breaths.';

  @override
  String get cprStep7Tts =>
      'Step 7. Continue the cycle. 30 compressions then 2 rescue breaths. Do not stop.';

  @override
  String get cprStep8Tts =>
      'Step 8. Keep going until help arrives or the victim recovers.';

  @override
  String get onboardingPermissionsTitle => 'Grant Permissions';

  @override
  String get onboardingMedicalTitle => 'Set Up Medical Profile';

  @override
  String get onboardingContactTitle => 'Add Emergency Contact';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get addContact => 'Add Contact';

  @override
  String get noIncidents => 'No incidents recorded';

  @override
  String get noIncidentsSubtitle =>
      'Stay safe — your history will appear here.';
}
