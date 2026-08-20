import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/account_overview.dart';
import 'package:viora_bank/features/home/domain/get_account_overview.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => <Object?>[];
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeReady extends HomeState {
  const HomeReady({required this.overview, this.balanceVisible = true});

  final AccountOverview overview;
  final bool balanceVisible;

  HomeReady copyWith({bool? balanceVisible}) => HomeReady(
        overview: overview,
        balanceVisible: balanceVisible ?? this.balanceVisible,
      );

  @override
  List<Object?> get props => <Object?>[overview, balanceVisible];
}

final class HomeFailure extends HomeState {
  const HomeFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}

final class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getOverview) : super(const HomeLoading());

  final GetAccountOverview _getOverview;

  Future<void> load() async {
    emit(const HomeLoading());
    final result = await _getOverview();
    if (result is Success<AccountOverview>) {
      emit(HomeReady(overview: result.value));
      return;
    }
    emit(HomeFailure((result as Failure<AccountOverview>).message));
  }

  void toggleBalance() {
    final current = state;
    if (current is! HomeReady) {
      return;
    }
    emit(current.copyWith(balanceVisible: !current.balanceVisible));
  }
}
