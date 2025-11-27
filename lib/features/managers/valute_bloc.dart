import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valuta/data/repository/valute_repository.dart';
import 'package:valuta/features/managers/valute_event.dart';
import 'package:valuta/features/managers/valute_state.dart';

class ValuteBloc extends Bloc<ValuteEvent, ValuteState> {
  final ValuteRepository repository;

  ValuteBloc({required this.repository}) : super(CurrencyInitial()) {
    on<LoadCurrencies>(_onLoadCurrencies);
    on<RefreshCurrencies>(_onRefreshCurrencies);
    on<ConvertCurrency>(_onConvertCurrency);
    on<SwapCurrencies>(_onSwapCurrencies);
    on<UpdateAmount>(_onUpdateAmount);
  }

  Future<void> _onLoadCurrencies(
    LoadCurrencies event,
    Emitter<ValuteState> emit,
  ) async {
    emit(CurrencyLoading());
    
    try {
      final currencies = await repository.fetchCurrencies();

      emit(CurrencyLoaded(
        currencies: currencies,
        fromCurrency: 'USD',
        toCurrency: 'UZS',
        amount: '100',
        result: 100 * currencies.firstWhere((c) => c.code == 'USD').rate,
      ));
    } catch (e) {
      emit(CurrencyError('CBU dan ma\'lumot olishda xatolik: $e'));
    }
  }

  Future<void> _onRefreshCurrencies(
    RefreshCurrencies event,
    Emitter<ValuteState> emit,
  ) async {
    if (state is CurrencyLoaded) {
      final currentState = state as CurrencyLoaded;
      
      emit(currentState.copyWith(isRefreshing: true));
      
      try {
        final currencies = await repository.fetchCurrencies();
        
        final fromRate = currencies.firstWhere((c) => c.code == currentState.fromCurrency).rate;
        final toRate = currencies.firstWhere((c) => c.code == currentState.toCurrency).rate;
        final amount = double.tryParse(currentState.amount) ?? 0.0;
        
        double result;
        if (currentState.fromCurrency == 'UZS') {
          result = amount / toRate;
        } else if (currentState.toCurrency == 'UZS') {
          result = amount * fromRate;
        } else {
          double amountInUzs = amount * fromRate;
          result = amountInUzs / toRate;
        }

        emit(CurrencyLoaded(
          currencies: currencies,
          fromCurrency: currentState.fromCurrency,
          toCurrency: currentState.toCurrency,
          amount: currentState.amount,
          result: result,
          isRefreshing: false,
        ));
      } catch (e) {
        emit(CurrencyError('Yangilashda xatolik: $e'));
      }
    }
  }

  void _onConvertCurrency(
    ConvertCurrency event,
    Emitter<ValuteState> emit,
  ) {
    if (state is CurrencyLoaded) {
      final currentState = state as CurrencyLoaded;
      
      final result = repository.convertCurrency(
        amount: event.amount,
        from: event.from,
        to: event.to,
        currencies: currentState.currencies,
      );

      emit(currentState.copyWith(
        fromCurrency: event.from,
        toCurrency: event.to,
        amount: event.amount.toString(),
        result: result,
      ));
    }
  }

  void _onSwapCurrencies(
    SwapCurrencies event,
    Emitter<ValuteState> emit,
  ) {
    if (state is CurrencyLoaded) {
      final currentState = state as CurrencyLoaded;
      
      final amount = double.tryParse(currentState.amount) ?? 0.0;
      
      add(ConvertCurrency(
        amount: amount,
        from: currentState.toCurrency,
        to: currentState.fromCurrency,
      ));
    }
  }

  void _onUpdateAmount(
    UpdateAmount event,
    Emitter<ValuteState> emit,
  ) {
    if (state is CurrencyLoaded) {
      final currentState = state as CurrencyLoaded;
      final amount = double.tryParse(event.amount) ?? 0.0;
      
      add(ConvertCurrency(
        amount: amount,
        from: currentState.fromCurrency,
        to: currentState.toCurrency,
      ));
    }
  }
}