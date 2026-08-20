import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';
import 'package:viora_bank/features/cards/domain/usecases/get_cards.dart';
import 'package:viora_bank/features/cards/domain/usecases/toggle_card_block.dart';
import 'package:viora_bank/features/cards/presentation/cubit/cards_state.dart';

final class CardsCubit extends Cubit<CardsState> {
  CardsCubit(
    this._getCards,
    this._toggleCardBlock,
  ) : super(const CardsLoading());

  final GetCards _getCards;
  final ToggleCardBlock _toggleCardBlock;

  Future<void> load() async {
    emit(const CardsLoading());
    await _resolve(_getCards());
  }

  Future<void> toggleBlock(String cardId) async {
    await _resolve(_toggleCardBlock(cardId));
  }

  Future<void> _resolve(
    Future<Result<List<BankCard>>> request,
  ) async {
    final result = await request;

    if (result is Success<List<BankCard>>) {
      emit(CardsReady(result.value));
      return;
    }

    final failure = result as Failure<List<BankCard>>;
    emit(CardsFailure(failure.message));
  }
}
