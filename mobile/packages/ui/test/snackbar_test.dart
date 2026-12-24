import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immich_ui/src/snackbar.dart';
import 'package:immich_ui/src/translation.dart';

import 'test_utils.dart';

void main() {
  group('SnackbarManager', () {
    testWidgets('shows the message', (tester) async {
      await tester.pumpTestWidget(const SizedBox());

      snackbar.success('hello');
      await tester.pump();

      expect(find.text('hello'), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('replaces the current snackbar', (tester) async {
      await tester.pumpTestWidget(const SizedBox());

      snackbar.info('first');
      await tester.pump();
      snackbar.error('second');
      await tester.pump();

      expect(find.text('first'), findsNothing);
      expect(find.text('second'), findsOneWidget);
    });

    testWidgets('no-ops when the messenger is unmounted', (tester) async {
      expect(snackbar.show('x', .info), isNull);
    });

    testWidgets('falls back to the default English undo label', (tester) async {
      await tester.pumpTestWidget(const SizedBox());

      snackbar.success('deleted', action: SnackbarAction(onPressed: () {}));
      await tester.pump();

      expect(find.text('Undo'), findsOneWidget);
    });

    testWidgets('uses the localized undo label from ImmichTranslationProvider', (tester) async {
      await tester.pumpLocalizedApp(const ImmichTranslations(undo: 'Annulla'));

      snackbar.success('deleted', action: SnackbarAction(onPressed: () {}));
      await tester.pump();

      expect(find.text('Annulla'), findsOneWidget);
      expect(find.text('Undo'), findsNothing);
    });

    testWidgets('updates the undo label when translations change', (tester) async {
      await tester.pumpLocalizedApp(const ImmichTranslations(undo: 'Annulla'));

      snackbar.success('deleted', action: SnackbarAction(onPressed: () {}));
      await tester.pump();
      expect(find.text('Annulla'), findsOneWidget);

      await tester.pumpLocalizedApp(const ImmichTranslations(undo: 'Rückgängig'));
      snackbar.success('restored', action: SnackbarAction(onPressed: () {}));
      await tester.pump();

      expect(find.text('Rückgängig'), findsOneWidget);
      expect(find.text('Annulla'), findsNothing);
      expect(find.text('Undo'), findsNothing);
    });
  });
}
