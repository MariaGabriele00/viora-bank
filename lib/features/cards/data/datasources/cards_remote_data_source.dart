import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/cards/data/models/bank_card_model.dart';

abstract interface class CardsRemoteDataSource {
  Future<List<BankCardModel>> getCards();

  Future<List<BankCardModel>> toggleBlock(String cardId);
}

final class CardsRemoteDataSourceImpl
    implements CardsRemoteDataSource {
  const CardsRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<List<BankCardModel>> getCards() async {
    final json = await _client.getCards();
    return _mapCards(json);
  }

  @override
  Future<List<BankCardModel>> toggleBlock(String cardId) async {
    final json = await _client.toggleCardBlock(cardId);
    return _mapCards(json);
  }

  List<BankCardModel> _mapCards(
    List<Map<String, Object?>> json,
  ) {
    return json
        .map(BankCardModel.fromJson)
        .toList(growable: false);
  }
}
