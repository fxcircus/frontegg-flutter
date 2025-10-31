# Frontegg Flutter Demo

A Flutter application demonstrating Frontegg authentication integration.

## Prerequisites

Before you can run this application, you need to install Flutter:

### Installing Flutter on macOS

1. Download Flutter SDK:
   ```bash
   cd ~/development
   git clone https://github.com/flutter/flutter.git -b stable
   ```

2. Add Flutter to your PATH:
   ```bash
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
   source ~/.zshrc
   ```

3. Install Xcode from the App Store (required for iOS development)

4. Install CocoaPods:
   ```bash
   sudo gem install cocoapods
   ```

5. Run Flutter doctor to verify installation:
   ```bash
   flutter doctor
   ```

## Frontegg Configuration

This app is pre-configured with the following Frontegg settings:

- **Base URL**: https://app-g5ko0h87dcay.us.frontegg.com
- **Client ID**: f226891e-6a9e-4e21-b5d1-343811cac6ed
- **Region**: US (https://portal.us.frontegg.com/)

The configuration is set in `lib/main.dart` in the `FronteggApp.init()` call.

## Setup Instructions

1. Navigate to the project directory:
   ```bash
   cd /Users/roy/Desktop/frontegg-flutter
   ```

2. Get Flutter dependencies:
   ```bash
   flutter pub get
   ```

3. Install iOS dependencies:
   ```bash
   cd ios
   pod install
   cd ..
   ```

## Running on iPhone Simulator

1. Open the iOS simulator:
   ```bash
   open -a Simulator
   ```

2. Run the app:
   ```bash
   flutter run
   ```

   Or select a specific device:
   ```bash
   flutter devices
   flutter run -d <device-id>
   ```

## Running from Xcode

1. Open the iOS project in Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. Select a simulator or connected device from the device dropdown

3. Click the Run button or press Cmd+R

## Features

This demo app includes:

- Frontegg authentication initialization
- Login flow using Frontegg hosted login
- User information display after authentication
- Logout functionality
- Authentication state management

## Project Structure

```
frontegg-flutter/
├── lib/
│   └── main.dart           # Main application code with Frontegg integration
├── ios/
│   ├── Podfile             # iOS dependencies (min iOS 14.0)
│   └── Runner/
│       └── Info.plist      # iOS configuration with URL scheme
├── android/
│   └── app/
│       ├── build.gradle    # Android configuration
│       └── src/main/
│           ├── AndroidManifest.xml  # Android manifest with intent filters
│           └── kotlin/...  # MainActivity
└── pubspec.yaml           # Flutter dependencies
```

## Troubleshooting

### Flutter not found
If you get "command not found: flutter", make sure you've added Flutter to your PATH:
```bash
export PATH="$PATH:$HOME/development/flutter/bin"
```

### CocoaPods errors
If you encounter CocoaPods errors:
```bash
cd ios
pod repo update
pod install
cd ..
```

### Xcode issues
Make sure you have the latest Xcode command line tools:
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

## Additional Resources

- [Frontegg Documentation](https://developers.frontegg.com)
- [Frontegg Flutter SDK](https://pub.dev/packages/frontegg_flutter)
- [Flutter Documentation](https://docs.flutter.dev)
