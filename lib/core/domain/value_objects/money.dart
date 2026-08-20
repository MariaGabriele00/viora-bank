import 'package:equatable/equatable.dart';

final class Money extends Equatable implements Comparable<Money> {
  const Money(this.cents);

  final int cents;

  bool get isPositive => cents > 0;
  bool get isZeroOrNegative => cents <= 0;

  Money operator +(Money other) => Money(cents + other.cents);

  Money operator -(Money other) => Money(cents - other.cents);

  @override
  int compareTo(Money other) => cents.compareTo(other.cents);

  @override
  List<Object> get props => <Object>[cents];
}
