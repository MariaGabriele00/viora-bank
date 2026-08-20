import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => <Object?>[];
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeReady extends HomeState {
  const HomeReady({
    required this.overview,
    this.balanceVisible = true,
  });

  final AccountOverview overview;
  final bool balanceVisible;

  HomeReady copyWith({
    bool? balanceVisible,
  }) {
    return HomeReady(
      overview: overview,
      balanceVisible: balanceVisible ?? this.balanceVisible,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        overview,
        balanceVisible,
      ];
}

final class HomeFailure extends HomeState {
  const HomeFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
