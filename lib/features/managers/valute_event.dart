import 'package:equatable/equatable.dart';

abstract class ValuteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCurrencies extends ValuteEvent {}

class RefreshCurrencies extends ValuteEvent {}

class ConvertCurrency extends ValuteEvent {
  final double amount;
  final String from;
  final String to;

  ConvertCurrency({
    required this.amount,
    required this.from,
    required this.to,
  });

  @override
  List<Object?> get props => [amount, from, to];
}

class SwapCurrencies extends ValuteEvent {}

class UpdateAmount extends ValuteEvent {
  final String amount;

  UpdateAmount(this.amount);

  @override
  List<Object?> get props => [amount];
}

class UpdateFromCurrency extends ValuteEvent {
  final String currency;

  UpdateFromCurrency(this.currency);

  @override
  List<Object?> get props => [currency];
}

class UpdateToCurrency extends ValuteEvent {
  final String currency;

  UpdateToCurrency(this.currency);

  @override
  List<Object?> get props => [currency];
}
