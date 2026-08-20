import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/pix/domain/repositories/pix_repository.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class TransferPix {
  const TransferPix(this._repository);

  final PixRepository _repository;

  Future<Result<BankTransaction>> call({
    required String recipient,
    required String pixKey,
    required Money amount,
  }) {
    if (recipient.trim().length < 3) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>(
          'Informe o nome do destinatário.',
        ),
      );
    }

    if (pixKey.trim().length < 5) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>(
          'Informe uma chave Pix válida.',
        ),
      );
    }

    if (amount.isZeroOrNegative) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>(
          'O valor precisa ser maior que zero.',
        ),
      );
    }

    return _repository.transfer(
      recipient: recipient.trim(),
      pixKey: pixKey.trim(),
      amount: amount,
    );
  }
}
