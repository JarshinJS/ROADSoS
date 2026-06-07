# ROADSoS: Full SOS Pipeline Flow

This document outlines the end-to-end SOS pipeline from detection to resolution.

## Flow Diagram

```mermaidgraph TD
    %% Entry Points
    Start((Start)) --> Monitor[Background Monitoring]
    Monitor --> CrashDetect{Crash Detected?}
    Start --> ManualTrigger[Manual SOS Button Press]

    %% Detection Logic
    CrashDetect -- Yes (High Confidence) --> AutoTrigger[Auto-Trigger SOS]
    CrashDetect -- Yes (Low Confidence) --> ConfirmDialog[Show Confirmation Overlay]
    ConfirmDialog -- No Response (Timeout) --> AutoTrigger
    ConfirmDialog -- User Dismissed --> Monitor

    %% Activation Phase
    AutoTrigger --> Countdown[10s Countdown State]
    ManualTrigger --> Countdown

    Countdown -- User Cancels --> Monitor
    Countdown -- Timer Ends --> ActiveState[SOS ACTIVE STATE]

    %% Active State Actions
    subgraph "Execution Pipeline"
        ActiveState --> LocShare[Enable Live Location Sharing]
        ActiveState --> SendSMS[Broadcast SOS SMS to Emergency Contacts]
        ActiveState --> EmergencyCall[Initiate 112 Emergency Call]
        ActiveState --> DisplayProfile[Display Medical Profile on Screen]
        ActiveState --> CPRLaunch[Launch Interactive CPR Guide]
    end

    %% Ongoing State
    LocShare --> ActiveMode[Emergency Active Mode]
    SendSMS --> ActiveMode
    EmergencyCall --> ActiveMode
    DisplayProfile --> ActiveMode
    CPRLaunch --> ActiveMode

    %% Resolution
    ActiveMode --> Resolution{Resolution}
    Resolution -- "I'm Okay" (User) --> Deactivate[Deactivate SOS & Stop Sharing]
    Resolution -- Handover (First Responders) --> Deactivate

    Deactivate --> LogHistory[Log Incident to Local History]
    LogHistory --> End((End))
```

## Detailed Pipeline Phases

### 1. Detection Phase
- **Background Service**: Continuously monitors accelerometer and gyroscope data.
- **TFLite Model**: Processes sensor windows to identify crash signatures.
- **Manual Override**: User can trigger SOS immediately via the floating action button or power button shortcut.

### 2. Verification Phase
- **Countdown**: A 10-second window allows users to cancel accidental triggers.
- **Haptic/Audio Feedback**: Intense vibration and sound alerts ensure the user is aware of the impending activation.

### 3. Execution Phase (Simultaneous)
- **Communications**: SMS alerts include the last known GPS coordinates and a live tracking link.
- **UI/UX**: The app enters a "High Visibility" mode, showing critical medical data (Blood Type, Allergies) for first responders.
- **Guidance**: The CPR guide provides step-by-step instructions with Text-to-Speech (TTS) narration.

### 4. Resolution & Logging
- **Safe State**: Once the user confirms they are safe, location sharing is disabled to preserve battery.
- **Audit Trail**: Every incident is stored locally with timestamps and sensor data for future medical or insurance reference.
