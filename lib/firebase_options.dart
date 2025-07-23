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
    apiKey: 'AIzaSyB45-tpzrE_dvhFy0S_WqsGat0zQnRn8a4',
    appId: '1:746997422489:android:804c62e9885aaa88c0db08',
    messagingSenderId: '746997422489',
    projectId: 'arabian-peaks-d8bed',
    storageBucket: 'arabian-peaks-d8bed.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCO97mmPfNYmzH5T6fnuv-swjQzQi9fNg8',
    appId: '1:746997422489:ios:60cb81bdd23d93b0c0db08',
    messagingSenderId: '746997422489',
    projectId: 'arabian-peaks-d8bed',
    storageBucket: 'arabian-peaks-d8bed.firebasestorage.app',
    iosBundleId: 'com.arabian.peaks',
  );

}