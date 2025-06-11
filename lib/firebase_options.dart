// File generated manually using Firebase configuration.
// ignore_for_file: lines_longer_than_80_chars, avoid_classes_with_only_static_members

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('DefaultFirebaseOptions have not been configured for web.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for macOS.');
      case TargetPlatform.windows:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for Windows.');
      case TargetPlatform.linux:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for Linux.');
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDIOBL9M6pUDQTwmhWpMCbS-NeOm7asHWU',
    appId: '1:926973945157:android:502494ebcb5b84b4388a2c',
    messagingSenderId: '926973945157',
    projectId: 'arabian-peaks-3f2a6',
    storageBucket: 'arabian-peaks-3f2a6.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCjJDu1UyWitltvKZZ5j5KJJbLNMEsNPCo',
    appId: '1:926973945157:ios:7b024c66f78b3b95388a2c',
    messagingSenderId: '926973945157',
    projectId: 'arabian-peaks-3f2a6',
    storageBucket: 'arabian-peaks-3f2a6.firebasestorage.app',
    iosBundleId: 'com.arabian.peaks',
  );
}
