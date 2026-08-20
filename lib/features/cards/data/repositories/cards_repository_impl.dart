import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/data/datasources/cards_remote_data_source.dart';
import 'package:viora_bank/features/cards/data/models/bank_card_model.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';
import 'package:viora_bank/features/cards/domain/repositories/cards_repository.dart';

final class CardsRepositoryImpl implements CardsRepository {
  const CardsRepositoryImpl(this._dataSource);

  final CardsRemoteDataSource _dataSource;

  @override
  Future<Result<List<BankCard>>> getCards() {
    return _load(_dataSource.getCards);
  }

  @override
  Future<Result<List<BankCard>>> toggleBlock(String cardId) {
    return _load(
      () => _dataSource.toggleBlock(cardId),
    );
  }

  Future<Result<List<BankCard>>> _load(
    Future<List<BankCardModel>> Function() request,
  ) async {
    try {
      final models = await request();
      final cards = models
          .map((BankCardModel model) => model.toEntity())
          .toList(growable: false);

      return Success<List<BankCard>>(cards);
    } on FakeApiException catch (error) {
      return Failure<List<BankCard>>(error.message);
    }
  }
}
