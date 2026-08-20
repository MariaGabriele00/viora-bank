import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';
import 'package:viora_bank/features/home/domain/usecases/get_account_overview.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_state.dart';

final class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getAccountOverview)
      : super(const HomeLoading());

  final GetAccountOverview _getAccountOverview;

  Future<void> load() async {
    emit(const HomeLoading());

    final result = await _getAccountOverview();

    if (result is Success<AccountOverview>) {
      emit(HomeReady(overview: result.value));
      return;
    }

    final failure = result as Failure<AccountOverview>;
    emit(HomeFailure(failure.message));
  }

  void toggleBalance() {
    final current = state;

    if (current is! HomeReady) {
      return;
    }

    emit(
      current.copyWith(
        balanceVisible: !current.balanceVisible,
      ),
    );
  }
}
