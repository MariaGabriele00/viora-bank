import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

abstract interface class PaymentRepository {
  Future<Result<BankTransaction>> pay({
    required String barcode,
    required Money amount,
  });
}
