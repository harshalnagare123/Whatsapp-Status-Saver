# 📱 WhatsApp Status Saver

A Flutter-based Android application that allows users to save and view WhatsApp statuses (images and videos) directly from their device.

## 📋 Overview

WhatsApp Status Saver is a convenient mobile application built with Flutter that enables users to browse, view, and save WhatsApp statuses from their device. The app provides an intuitive interface with separate sections for images and videos, making it easy to manage and preserve your favorite statuses.

## ✨ Key Features

- **📸 Image Status Viewing**: Browse all image statuses from WhatsApp
- **🎥 Video Status Viewing**: Access and view all video statuses
- **💾 Status Saving**: Save your favorite statuses to your device
- **🖼️ Full-Screen Preview**: View images and videos in full-screen mode
- **📂 Organized Navigation**: Bottom navigation bar for easy switching between images and videos
- **🎨 Modern UI**: Clean and intuitive user interface
- **📱 Permission Management**: Proper storage permissions handling
- **🔄 Real-time Updates**: Automatically detects new statuses

## 🏗️ Project Structure

```
Whatsapp-Status-Saver/
├── android/                    # Android-specific configurations
│   ├── app/
│   │   ├── src/main/
│   │   │   └── AndroidManifest.xml
│   │   └── build.gradle
│   └── build.gradle
├── assets/
│   └── images/                 # App assets and images
├── lib/
│   ├── Bottom_Nav_Pages/       # Bottom navigation screens
│   │   ├── ImageView.dart      # Full-screen image viewer
│   │   ├── Images.dart         # Image statuses grid
│   │   ├── VideoView.dart      # Video player screen
│   │   └── Videos.dart         # Video statuses list
│   ├── Screens/
│   │   └── HomeScreen.dart     # Main home screen with bottom nav
│   └── main.dart               # Application entry point
├── test/                       # Unit and widget tests
├── web/                        # Web platform support files
├── .gitignore
├── .metadata
├── analysis_options.yaml       # Dart analysis configuration
├── pubspec.yaml                # Project dependencies
├── pubspec.lock
└── README.md                   # This file
```

## 🛠️ Technologies & Dependencies

- **Flutter SDK**: Cross-platform mobile app framework
- **Dart**: Programming language
- **Material Design**: UI/UX design system

### Main Dependencies:
- `path_provider`: Access device file system paths
- `permission_handler`: Request and check storage permissions
- `video_player`: Play video statuses
- `gallery_saver`: Save media to device gallery

## 📦 Installation

### Prerequisites

1. **Flutter SDK** (Latest stable version)
   - [Install Flutter](https://docs.flutter.dev/get-started/install)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Android SDK** (API Level 21 or higher)
4. **Java JDK** (11 or higher)

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/harshalnagare123/Whatsapp-Status-Saver.git
   cd Whatsapp-Status-Saver
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Check Flutter setup**
   ```bash
   flutter doctor
   ```

4. **Connect an Android device or start an emulator**

5. **Run the app**
   ```bash
   flutter run
   ```

## 🔨 Build Instructions

### Build APK (Debug)
```bash
flutter build apk --debug
```

### Build APK (Release)
```bash
flutter build apk --release
```

### Build App Bundle (For Google Play)
```bash
flutter build appbundle --release
```

The output files will be located in:
- APK: `build/app/outputs/flutter-apk/`
- App Bundle: `build/app/outputs/bundle/release/`

## 📱 How to Use

1. **Install the app** on your Android device

2. **Grant permissions**:
   - Storage permission (to access WhatsApp status files)
   - When prompted, allow the app to access device storage

3. **View Statuses**:
   - The app will automatically detect WhatsApp statuses
   - Use the bottom navigation to switch between Images and Videos tabs

4. **Save Status**:
   - Tap on any status to view it in full-screen
   - Use the save button to download the status to your device
   - Saved files will be stored in your device gallery

## ⚙️ Permissions Required

The app requires the following Android permissions:

- `READ_EXTERNAL_STORAGE`: To read WhatsApp status files
- `WRITE_EXTERNAL_STORAGE`: To save statuses to device
- `MANAGE_EXTERNAL_STORAGE` (Android 11+): For accessing status directory

These permissions are declared in `android/app/src/main/AndroidManifest.xml`

## 🧪 Testing

Run unit and widget tests:
```bash
flutter test
```

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/AmazingFeature
   ```
3. **Commit your changes**
   ```bash
   git commit -m 'Add some AmazingFeature'
   ```
4. **Push to the branch**
   ```bash
   git push origin feature/AmazingFeature
   ```
5. **Open a Pull Request**

### Contribution Guidelines

- Follow Flutter/Dart style guidelines
- Write clear commit messages
- Add tests for new features
- Update documentation as needed
- Ensure code passes `flutter analyze`

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

```
MIT License

Copyright (c) 2025 Harshal Nagare

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 👨‍💻 Author

**Harshal Nagare**
- GitHub: [@harshalnagare123](https://github.com/harshalnagare123)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for UI/UX guidelines
- All contributors and users of this project
- WhatsApp for creating the status feature

## 📞 Support

If you encounter any issues or have questions:

- **Open an Issue**: [GitHub Issues](https://github.com/harshalnagare123/Whatsapp-Status-Saver/issues)
- **Discussions**: Feel free to start a discussion for feature requests

## ⚠️ Disclaimer

This app is designed for personal use only. Please respect the privacy of others and only save statuses with permission from the original content creators. The developers are not responsible for any misuse of this application.

## 🌟 Show Your Support

If you find this project helpful, please consider giving it a ⭐ on GitHub!

---

**Made with ❤️ using Flutter**
