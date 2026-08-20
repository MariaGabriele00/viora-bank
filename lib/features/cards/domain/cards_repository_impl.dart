import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/cards/domain/bank_card.dart';
import 'package:viora_bank/features/cards/domain/cards_repository.dart';
import 'package:viora_bank/features/home/domain/money.dart';

final class CardsRepositoryImpl implements CardsRepository {
  const CardsRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<List<BankCard>>> getCards() => _load(_api.getCards);

  @override
  Future<Result<List<BankCard>>> toggleBlock(String cardId) =>
      _load(() => _api.toggleCardBlock(cardId));

  Future<Result<List<BankCard>>> _load(
    Future<List<CardDto>> Function() request,
  ) async {
    try {
      final values = await request();
      return Success<List<BankCard>>(
        values.map(_mapCard).toList(growable: false),
      );
    } on FakeApiException catch (error) {
      return Failure<List<BankCard>>(error.message);
    }
  }

  BankCard _mapCard(CardDto dto) => BankCard(
        id: dto.id,
        label: dto.label,
        lastFour: dto.lastFour,
        type: BankCardType.values.byName(dto.type),
        isBlocked: dto.isBlocked,
        limit: Money(dto.limitCents),
        availableLimit: Money(dto.availableLimitCents),
      );
}
