import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';

final class FakeAuthEndpoint {
  const FakeAuthEndpoint({
    required this.latency,
  });

  final Duration latency;

  Future<Map<String, Object?>> authenticate({
    required String document,
    required String password,
  }) async {
    await Future<void>.delayed(latency);

    if (document != '12345678900' || password != '1234') {
      throw const FakeApiException(
        'CPF ou senha inválidos. Use os dados de demonstração.',
      );
    }

    return <String, Object?>{
      'customerName': 'Maria Gabriele',
      'token': 'viora-demo-token',
    };
  }
}
