import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:viora_bank/app/app.dart';
import 'package:viora_bank/app/dependency_injection/dependency_injection.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'usuário entra e conclui um Pix',
    (WidgetTester tester) async {
      await getIt.reset();

      configureDependencies(
        apiClient: FakeApiClient(
          latency: Duration.zero,
        ),
      );

      await tester.pumpWidget(
        const VioraBankApp(),
      );

      await tester.tap(
        find.byKey(
          const Key('demoCredentialsButton'),
        ),
      );

      await tester.tap(
        find.text('Entrar'),
      );

      await tester.pumpAndSettle();

      await tester.tap(
        find.text('Pix').first,
      );

      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(
          const Key('pixRecipientField'),
        ),
        'Ana Souza',
      );

      await tester.enterText(
        find.byKey(
          const Key('pixKeyField'),
        ),
        'ana@email.com',
      );

      await tester.enterText(
        find.byKey(
          const Key('pixAmountField'),
        ),
        '100,00',
      );

      await tester.tap(
        find.byKey(
          const Key('pixSubmitButton'),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Pix enviado'),
        findsOneWidget,
      );

      expect(
        find.textContaining('100,00'),
        findsOneWidget,
      );
    },
  );
}
