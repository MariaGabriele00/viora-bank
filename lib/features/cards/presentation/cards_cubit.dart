import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/domain/bank_card.dart';
import 'package:viora_bank/features/cards/domain/get_cards.dart';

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

final class CardsCubit extends Cubit<CardsState> {
  CardsCubit(this._getCards, this._toggleBlock) : super(const CardsLoading());

  final GetCards _getCards;
  final ToggleCardBlock _toggleBlock;

  Future<void> load() async {
    emit(const CardsLoading());
    await _resolve(_getCards());
  }

  Future<void> toggleBlock(String cardId) async {
    await _resolve(_toggleBlock(cardId));
  }

  Future<void> _resolve(Future<Result<List<BankCard>>> request) async {
    final result = await request;
    if (result is Success<List<BankCard>>) {
      emit(CardsReady(result.value));
      return;
    }
    emit(CardsFailure((result as Failure<List<BankCard>>).message));
  }
}
