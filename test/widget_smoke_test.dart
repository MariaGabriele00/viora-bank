import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/app/app.dart';
import 'package:viora_bank/app/dependency_injection/dependency_injection.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';

void main() {
  testWidgets(
    'login demo abre home com saldo',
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

      expect(
        find.text('Saldo disponível'),
        findsOneWidget,
      );

      expect(
        find.byKey(
          const Key('balanceText'),
        ),
        findsOneWidget,
      );
    },
  );
}
