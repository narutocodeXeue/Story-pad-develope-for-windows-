import 'dart:io';

import 'package:flutter/foundation.dart';
import 'firebase_options/community.dart' deferred as community;
import 'main.dart' deferred as source;

Future<void> main() async {
  await community.loadLibrary();
  await source.loadLibrary();

  // Firebase isn't configured for Linux or Windows desktop targets.
  final firebaseOptions = (!kIsWeb && (Platform.isLinux || Platform.isWindows))
      ? null
      : community.DefaultFirebaseOptions.currentPlatform;

  return source.main(
    firebaseOptions: firebaseOptions,
  );
}
