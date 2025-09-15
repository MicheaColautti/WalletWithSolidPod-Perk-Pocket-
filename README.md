# Loyalty Card Wallet

## Project Overview

This project focuses on developing a mobile application using Dart/Flutter that serves as a digital wallet for loyalty cards. The app will enable users to store, manage, and share loyalty cards securely using a Solid Pod backend.

## Features
- **Intuitive User Interface**: Easy navigation and quick access to frequently used cards.
- **Barcode Scanning**: Users can add cards by scanning barcodes using the device's camera.
- **Card Management**: Users can edit card details, including name, logo, expiration date, and description.
- **Secure Data Storage**: Data is stored locally and on a **Solid Pod**, ensuring encryption and privacy.
- **Card Sharing**: Generate a QR code to share loyalty card details with another user.
- **Geolocation (Optional)**: Remembers where a card was used and suggests it later.
- **Backup & Restore**: Users can back up and restore data via Solid Pods.
- **Notifications**: Reminds users of upcoming loyalty card expirations.

## Running on Web

To run the app in a web browser (e.g., Chrome), follow these steps:

To run the app in a web browser (e.g., Chrome), follow these steps:

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)  
- Chrome or another supported web browser  
- Possibly an exisiting Pod on SolidCommunity 

### Steps

1. Navigate to the project directory  
   ```
   cd perk_pocket
   ```

2. Install dependencies  
   ```
   flutter pub get
   ```

3. Run the app in Chrome  
   ```
   flutter run    
  	```
And select the chrome option.

To run it locally, just connect a physical device, **esnsure developer mode** and **usb debugging** are installed, and run the app.

## Link to VT Cluster Deployment
- [PerkPocket](https://perkpocket.discovery.cs.vt.edu)

## Timeline
- **Start Date:** February 27, 2025
- **End Date:** May 7, 2025

## Team Members
- **Zihao Bao**
- **Michea Colautti**
- **Julian Cummaudo**
- **Adien Hrnjez**
- **Valentina Ranz**


## Folder Structure & Dependencies

```plaintext
perk-pocket/
├── lib/
│   ├── controllers/               # Business logic controllers
│   │   └── card_controller.dart
│   ├── Models/                   # Hive data models
│   │   └── [...]
│   ├── Pages/                    # UI pages/screens
│   │   └── [...]
│   ├── services/                 # Data, session and backend integration
│   │   └── [...]
│   ├── utils/                    # Utility helpers
│   │   └── turtle_converter.dart
│   ├── generated/               # Intl languages generated files
│   │   ├── intl/
│   │   └── l10n.dart
│   ├── l10n/                     # ARB files for languages
│   │   └── [...].arb
│   ├── web_plugin.dart           # Web support entry point
│   └── main.dart
├── assets/                       # App logos, icons and images
│   └── [...]
└── pubspec.yaml                  # Dependencies and asset definitions                 

```



## Screenshots

Screenshots of the app in action:

<p align="center">
  <img src="./04_attachments/04. AppScreens/AppHome.png" alt="Logo" width="200"/>
  <img src="./04_attachments/04. AppScreens/CardCostumize.png" alt="Scan Code" width="200"/>
  <img src="./04_attachments/04. AppScreens//CardDetail.png" alt="Login" width="200"/>
</p>


## First step

Please see [First Step](FirstStep.md)

### Note

Project cloned from SUPSI GitHub

