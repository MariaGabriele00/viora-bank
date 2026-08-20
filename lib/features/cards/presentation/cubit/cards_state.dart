import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

sealed class CardsState extends Equatable {
  const CardsState();

  @override
  List<Object?> get props => <Object?>[];
}

final class CardsLoading extends CardsState {
  const CardsLoading();
}

final class CardsReady extends CardsState {
  const CardsReady(this.cards);

  final List<BankCard> cards;

  @override
  List<Object?> get props => <Object?>[cards];
}

final class CardsFailure extends CardsState {
  const CardsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
