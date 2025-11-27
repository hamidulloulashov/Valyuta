import 'package:equatable/equatable.dart';
import 'package:valuta/data/model/valute_model.dart';

abstract class ValuteState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CurrencyInitial extends ValuteState {}

class CurrencyLoading extends ValuteState {}

class CurrencyLoaded extends ValuteState {
  final List<ValuteModel> currencies;
  final String fromCurrency;
  final String toCurrency;
  final String amount;
  final double result;
  final bool isRefreshing;

  CurrencyLoaded({
    required this.currencies,
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
    required this.result,
    this.isRefreshing = false,
  });

  @override
  List<Object?> get props => [
        currencies,
        fromCurrency,
        toCurrency,
        amount,
        result,
        isRefreshing,
      ];

  CurrencyLoaded copyWith({
    List<ValuteModel>? currencies,
    String? fromCurrency,
    String? toCurrency,
    String? amount,
    double? result,
    bool? isRefreshing,
  }) {
    return CurrencyLoaded(
      currencies: currencies ?? this.currencies,
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      amount: amount ?? this.amount,
      result: result ?? this.result,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

class CurrencyError extends ValuteState {
  final String message;

  CurrencyError(this.message);

  @override
  List<Object?> get props => [message];
}
