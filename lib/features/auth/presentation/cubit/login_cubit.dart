import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';
import 'package:viora_bank/features/auth/domain/usecases/authenticate.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_state.dart';

final class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authenticate) : super(const LoginIdle());

  final Authenticate _authenticate;

  Future<void> submit({
    required String document,
    required String password,
  }) async {
    emit(const LoginLoading());

    final result = await _authenticate(
      document: document,
      password: password,
    );

    if (result is Success<AuthSession>) {
      emit(LoginSuccess(result.value));
      return;
    }

    final failure = result as Failure<AuthSession>;
    emit(LoginFailure(failure.message));
  }
}
