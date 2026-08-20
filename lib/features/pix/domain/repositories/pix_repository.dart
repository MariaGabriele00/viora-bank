import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

abstract interface class PixRepository {
  Future<Result<BankTransaction>> transfer({
    required String recipient,
    required String pixKey,
    required Money amount,
  });
}
