import 'package:equatable/equatable.dart';

final class AuthSession extends Equatable {
  const AuthSession({
    required this.customerName,
    required this.token,
  });

  final String customerName;
  final String token;

  @override
  List<Object> get props => <Object>[customerName, token];
}
