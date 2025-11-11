import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return apple;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        return android;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_ANDROID_API_KEY', defaultValue: 'REPLACE_ME'),
    appId: String.fromEnvironment('FIREBASE_ANDROID_APP_ID', defaultValue: 'REPLACE_ME'),
    messagingSenderId: String.fromEnvironment('FIREBASE_ANDROID_MESSAGING_ID', defaultValue: 'REPLACE_ME'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'REPLACE_ME'),
    storageBucket: String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'REPLACE_ME'),
    androidClientId: String.fromEnvironment('FIREBASE_ANDROID_CLIENT_ID', defaultValue: 'REPLACE_ME'),
  );

  static const FirebaseOptions apple = FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_IOS_API_KEY', defaultValue: 'REPLACE_ME'),
    appId: String.fromEnvironment('FIREBASE_IOS_APP_ID', defaultValue: 'REPLACE_ME'),
    messagingSenderId: String.fromEnvironment('FIREBASE_IOS_MESSAGING_ID', defaultValue: 'REPLACE_ME'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'REPLACE_ME'),
    iosBundleId: String.fromEnvironment('FIREBASE_IOS_BUNDLE_ID', defaultValue: 'com.example.bibleAiApp'),
    androidClientId: String.fromEnvironment('FIREBASE_IOS_ANDROID_CLIENT_ID', defaultValue: 'REPLACE_ME'),
    storageBucket: String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'REPLACE_ME'),
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_WINDOWS_API_KEY', defaultValue: 'REPLACE_ME'),
    appId: String.fromEnvironment('FIREBASE_WINDOWS_APP_ID', defaultValue: 'REPLACE_ME'),
    messagingSenderId: String.fromEnvironment('FIREBASE_WINDOWS_MESSAGING_ID', defaultValue: 'REPLACE_ME'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'REPLACE_ME'),
    storageBucket: String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'REPLACE_ME'),
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_LINUX_API_KEY', defaultValue: 'REPLACE_ME'),
    appId: String.fromEnvironment('FIREBASE_LINUX_APP_ID', defaultValue: 'REPLACE_ME'),
    messagingSenderId: String.fromEnvironment('FIREBASE_LINUX_MESSAGING_ID', defaultValue: 'REPLACE_ME'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: 'REPLACE_ME'),
    storageBucket: String.fromEnvironment('FIREBASE_STORAGE_BUCKET', defaultValue: 'REPLACE_ME'),
  );
}



