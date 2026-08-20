import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

abstract interface class PixRepository {
  Future<Result<BankTransaction>> transfer({
    required String recipient,
    required String pixKey,
    required Money amount,
  });
}
