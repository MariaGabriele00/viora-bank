import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';
import 'package:viora_bank/features/cards/domain/repositories/cards_repository.dart';

final class GetCards {
  const GetCards(this._repository);

  final CardsRepository _repository;

  Future<Result<List<BankCard>>> call() {
    return _repository.getCards();
  }
}
