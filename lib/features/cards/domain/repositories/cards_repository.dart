import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

abstract interface class CardsRepository {
  Future<Result<List<BankCard>>> getCards();

  Future<Result<List<BankCard>>> toggleBlock(String cardId);
}
