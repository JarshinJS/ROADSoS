import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ta.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ta'),
    Locale('hi')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'ROADSoS'**
  String get appName;

  /// No description provided for @sosActivating.
  ///
  /// In en, this message translates to:
  /// **'SOS Activating…'**
  String get sosActivating;

  /// No description provided for @imOkay.
  ///
  /// In en, this message translates to:
  /// **'I\'M OKAY'**
  String get imOkay;

  /// No description provided for @cancelSos.
  ///
  /// In en, this message translates to:
  /// **'Cancel SOS'**
  String get cancelSos;

  /// No description provided for @sosActive.
  ///
  /// In en, this message translates to:
  /// **'SOS ACTIVE — Live location sharing ON'**
  String get sosActive;

  /// No description provided for @triggerSos.
  ///
  /// In en, this message translates to:
  /// **'TRIGGER SOS'**
  String get triggerSos;

  /// No description provided for @crashDetected.
  ///
  /// In en, this message translates to:
  /// **'Crash Detected!'**
  String get crashDetected;

  /// No description provided for @crashConfidence.
  ///
  /// In en, this message translates to:
  /// **'Crash confidence'**
  String get crashConfidence;

  /// No description provided for @cprGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'CPR Guide'**
  String get cprGuideTitle;

  /// No description provided for @callEmergency.
  ///
  /// In en, this message translates to:
  /// **'Call 112'**
  String get callEmergency;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @repeatNarration.
  ///
  /// In en, this message translates to:
  /// **'Repeat narration'**
  String get repeatNarration;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @medicalProfile.
  ///
  /// In en, this message translates to:
  /// **'Medical Profile'**
  String get medicalProfile;

  /// No description provided for @emergencyContacts.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contacts'**
  String get emergencyContacts;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get saveProfile;

  /// No description provided for @profileIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete — tap to complete'**
  String get profileIncomplete;

  /// No description provided for @noContactsYet.
  ///
  /// In en, this message translates to:
  /// **'No contacts added yet'**
  String get noContactsYet;

  /// No description provided for @bloodType.
  ///
  /// In en, this message translates to:
  /// **'Blood Type'**
  String get bloodType;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @medications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get medications;

  /// No description provided for @emergencyNotes.
  ///
  /// In en, this message translates to:
  /// **'Emergency Notes'**
  String get emergencyNotes;

  /// No description provided for @batteryPingToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'Battery Safety Ping'**
  String get batteryPingToggleLabel;

  /// No description provided for @batteryPingTestButton.
  ///
  /// In en, this message translates to:
  /// **'Send Test Ping'**
  String get batteryPingTestButton;

  /// No description provided for @testSosSms.
  ///
  /// In en, this message translates to:
  /// **'Test SOS SMS'**
  String get testSosSms;

  /// No description provided for @crashDetectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Crash Detection'**
  String get crashDetectionTitle;

  /// No description provided for @narrationToggleLabel.
  ///
  /// In en, this message translates to:
  /// **'CPR Narration (TTS)'**
  String get narrationToggleLabel;

  /// No description provided for @findHospital.
  ///
  /// In en, this message translates to:
  /// **'Find Hospital'**
  String get findHospital;

  /// No description provided for @firstAid.
  ///
  /// In en, this message translates to:
  /// **'First Aid'**
  String get firstAid;

  /// No description provided for @firstAidGuide.
  ///
  /// In en, this message translates to:
  /// **'First Aid Guide'**
  String get firstAidGuide;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Every second counts.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'ROADSoS detects crashes, alerts your contacts, and guides bystanders through CPR — automatically.'**
  String get welcomeSubtitle;

  /// No description provided for @navigateButton.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get navigateButton;

  /// No description provided for @incidentHistory.
  ///
  /// In en, this message translates to:
  /// **'Incident History'**
  String get incidentHistory;

  /// No description provided for @aboutRoadsos.
  ///
  /// In en, this message translates to:
  /// **'About ROADSoS'**
  String get aboutRoadsos;

  /// No description provided for @languageSelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Language / மொழி / भाषा'**
  String get languageSelectTitle;

  /// No description provided for @cprStep1Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 1. Check the scene for safety before approaching the victim.'**
  String get cprStep1Tts;

  /// No description provided for @cprStep2Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 2. Check the victim for responsiveness. Tap their shoulder and shout: Are you okay?'**
  String get cprStep2Tts;

  /// No description provided for @cprStep3Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 3. Call for help. Ask someone to call 112 while you begin CPR.'**
  String get cprStep3Tts;

  /// No description provided for @cprStep4Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 4. Open the airway. Tilt the head back and lift the chin.'**
  String get cprStep4Tts;

  /// No description provided for @cprStep5Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 5. Begin chest compressions. Push hard and fast at the centre of the chest, 100 to 120 beats per minute.'**
  String get cprStep5Tts;

  /// No description provided for @cprStep6Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 6. Give rescue breaths. Pinch the nose, seal your mouth over theirs, and give two breaths.'**
  String get cprStep6Tts;

  /// No description provided for @cprStep7Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 7. Continue the cycle. 30 compressions then 2 rescue breaths. Do not stop.'**
  String get cprStep7Tts;

  /// No description provided for @cprStep8Tts.
  ///
  /// In en, this message translates to:
  /// **'Step 8. Keep going until help arrives or the victim recovers.'**
  String get cprStep8Tts;

  /// No description provided for @onboardingPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Grant Permissions'**
  String get onboardingPermissionsTitle;

  /// No description provided for @onboardingMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Up Medical Profile'**
  String get onboardingMedicalTitle;

  /// No description provided for @onboardingContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Emergency Contact'**
  String get onboardingContactTitle;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get addContact;

  /// No description provided for @noIncidents.
  ///
  /// In en, this message translates to:
  /// **'No incidents recorded'**
  String get noIncidents;

  /// No description provided for @noIncidentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stay safe — your history will appear here.'**
  String get noIncidentsSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
