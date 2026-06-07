# ROADSoS 🚨

**ROADSoS** is a comprehensive, production-ready emergency response application designed to save lives on the road. It combines real-time AI crash detection, automated emergency communication, and critical medical guidance into a single, high-performance mobile platform.

---

## 🌟 Key Features

### 1. AI-Powered Crash Detection
*   **Production-Grade Classifier:** Uses a TFLite Machine Learning model trained on the SMASH dataset to detect severe impacts via accelerometer and gyroscope data.
*   **Intelligent Debounce:** Requires 3 consecutive high-confidence windows to trigger, preventing false alarms from speed bumps or dropped phones.
*   **Sensitivity Control:** Users can choose between Conservative, Balanced, and Sensitive modes in settings.
*   **Safety Fallback:** Automatically reverts to a raw 25 m/s² threshold if the ML model fails to load.

### 2. SOS Orchestrator (Parallel Action)
When a crash is detected or the SOS button is pressed:
*   **15s Countdown:** A full-screen overlay with an "I'M OKAY" cancel option.
*   **Automated SMS:** Sends localized SOS alerts to all saved emergency contacts.
*   **Audio Evidence:** Automatically records 60 seconds of ambient audio stored securely in a local Drift database.
*   **Medical Notification:** Displays a persistent, high-priority notification on the lock screen with the user's blood type, allergies, and medications.
*   **CPR Launch:** Immediately opens the interactive CPR guide.

### 3. Live GPS Streaming & Web Tracker
*   **Real-time Sharing:** Streams coordinates, speed, and accuracy to Firebase Realtime Database.
*   **Dynamic Links:** Contacts receive a unique, shareable URL via SMS.
*   **Web Micro-App:** Friends/family can track the victim's location in real-time through a dedicated Flutter Web app with a pulsing marker.
*   **Privacy:** Sessions automatically expire after 4 hours and are cleaned up by a Firebase Cloud Function.

### 4. Interactive CPR & First Aid Guide
*   **AHA Compliant:** Step-by-step guidance for life-saving procedures.
*   **104 BPM Metronome:** Visual (pulsing heart) and audible ("Push!") cues synced to the standard CPR rhythm.
*   **TTS Narration:** Full voice-guided instructions available in English, Tamil, and Hindi.
*   **Wakelock:** Keeps the screen active during the entire emergency procedure.

### 5. Last-Known Location Ping
*   **Low Battery Protection:** Automatically sends a "Last-Known Location" SMS to contacts if the battery level drops to 5% (configurable).
*   **Zero-Power Logic:** Prioritizes cached GPS data before requesting a fresh fix to save the final bits of battery life.

### 6. Emergency Map
*   **Overpass API Integration:** Fetches nearby Hospitals, Police Stations, Ambulance points, Towing services, and Petrol pumps.
*   **One-Tap Navigation:** Seamlessly handoff to Google Maps or Apple Maps for turn-by-step directions.
*   **Offline Cache:** Stores recent search results in a local database for use when network signal is lost.

---

## 🛠 How to Use the App

### 1. Initial Setup (Onboarding)
1.  **Select Language:** Choose your preferred language (English, தமிழ், or हिन्दी).
2.  **Permissions:** Grant Location (Always), Microphone, SMS, and Notification permissions. 
    *   *Note: 'Always' location is required for background crash detection.*
3.  **Consent:** Confirm the privacy consent for live location sharing.

### 2. Configure Your Safety Profile
1.  Navigate to the **Settings** tab.
2.  **Medical Profile:** Fill in your name, blood type, and any allergies or medications. This info will appear on your lock screen during an emergency.
3.  **Emergency Contacts:** Add at least one contact with a valid phone number. Use the "Test SOS SMS" button to verify the connection.

### 3. Monitoring (Home Screen)
*   Check the **Status Cards** on the dashboard. They should indicate that **Crash Detection** and **Battery Safety** are active (Green).
*   The **Battery Indicator** in the top right shows your live level and status.

### 4. In an Emergency
*   **Manual Trigger:** Tap the large red **SOS FAB** floating in the center of the navigation bar.
*   **Automatic Trigger:** If the phone experiences a sudden high-G impact, the app will automatically start the 15-second countdown.
*   **Stopping SOS:** If you are safe, press the **"I'M OKAY"** or **"STOP SHARING"** button. This will terminate the live stream and notify contacts.

---

## 🏗 Technology Stack

*   **Framework:** Flutter (Mobile + Web)
*   **State Management:** Flutter Riverpod
*   **Navigation:** GoRouter
*   **Database:** Drift (SQLite) & Firebase Realtime Database
*   **Machine Learning:** TFLite (TensorFlow Lite)
*   **Background Services:** flutter_background_service
*   **Localisation:** Flutter Gen-L10n (ARB)
*   **Maps:** Google Maps Flutter SDK

---

## 🚀 Development Setup

1.  **Firebase:**
    *   Run `flutterfire configure` to generate `google-services.json`.
    *   Enable Anonymous Auth and Realtime Database.
2.  **Google Maps:**
    *   Add your `API_KEY` to `AndroidManifest.xml` and `AppDelegate.swift`.
3.  **ML Model:**
    *   The model is located in `assets/models/crash_classifier.tflite`.
    *   Training scripts are available in the `ml/` directory.

---

**Developed for road safety. Every second counts.**
