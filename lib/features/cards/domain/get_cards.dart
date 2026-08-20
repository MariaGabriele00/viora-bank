import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/domain/bank_card.dart';
import 'package:viora_bank/features/cards/domain/cards_repository.dart';

final class GetCards {
  const GetCards(this._repository);

  final CardsRepository _repository;

  Future<Result<List<BankCard>>> call() => _repository.getCards();
}

final class ToggleCardBlock {
  const ToggleCardBlock(this._repository);

  final CardsRepository _repository;

  Future<Result<List<BankCard>>> call(String cardId) =>
      _repository.toggleBlock(cardId);
}
