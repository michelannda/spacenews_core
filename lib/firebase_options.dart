import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web.',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBkf0K5XAZnKwSaub_lNVgQ3ZjBV6FNBxs',
    appId: '1:656624299742:android:86ea45a9bed26097299c4f',
    messagingSenderId: '656624299742',
    projectId: 'spacenews-core-57dea',
    storageBucket: 'spacenews-core-57dea.firebasestorage.app',
  );
}