# 📱 WhatsApp Status Saver

A Flutter-based Android application that allows users to save and view WhatsApp statuses (images and videos) directly from their device.

## 📋 Overview and Screenshots

WhatsApp Status Saver is a convenient mobile application built with Flutter that enables users to browse, view, and save WhatsApp statuses from their device. The app provides an intuitive interface with separate sections for images and videos, making it easy to manage and preserve your favorite statuses.

<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 1" src="https://github.com/user-attachments/assets/1e643f9a-b74c-460d-b4f6-55e938185a8d" />
<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 2" src="https://github.com/user-attachments/assets/55fe3668-060e-49e6-8639-a2453b4fcfa2" />
<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 3" src="https://github.com/user-attachments/assets/dc709237-3bd4-4b58-ba4f-4d0f21116702" />
<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 4" src="https://github.com/user-attachments/assets/625d7081-5136-49a6-a624-8b94a88dc5c4" />
<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 5" src="https://github.com/user-attachments/assets/480b54e3-5d10-4fe8-a5a2-843288b9175a" />
<img width="120" height="260" alt="Apple iPhone 11 Pro Max Screenshot 6" src="https://github.com/user-attachments/assets/d59184c2-054a-4cd9-8a89-993728bc35c2" />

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

## 📦 Installation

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
- `MANAGE_EXTERNAL_STORAGE`: For accessing status directory


## 📞 Support

If you like this project, please give it a ⭐️! It helps others discover the project.

For questions or support, please open an issue in the GitHub repository.

---

  **Note**: Fill out all required credentials before running the application.

