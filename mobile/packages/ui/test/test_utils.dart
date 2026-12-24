import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immich_ui/src/snackbar.dart';
import 'package:immich_ui/src/translation.dart';

extension WidgetTesterExtension on WidgetTester {
  Future<void> pumpTestWidget(Widget widget) {
    return pumpWidget(
      MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
        home: Scaffold(body: widget),
      ),
    );
  }

  Future<void> pumpLocalizedApp(ImmichTranslations translations) {
    return pumpWidget(
      ImmichTranslationProvider(
        translations: translations,
        child: MaterialApp(
          scaffoldMessengerKey: scaffoldMessengerKey,
          home: const Scaffold(body: SizedBox()),
        ),
      ),
    );
  }
}
