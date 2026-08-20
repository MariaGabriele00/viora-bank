import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';

final class AuthSessionModel {
  const AuthSessionModel({
    required this.customerName,
    required this.token,
  });

  factory AuthSessionModel.fromJson(Map<String, Object?> json) {
    return AuthSessionModel(
      customerName: json['customerName'] as String,
      token: json['token'] as String,
    );
  }

  final String customerName;
  final String token;

  AuthSession toEntity() {
    return AuthSession(
      customerName: customerName,
      token: token,
    );
  }
}
