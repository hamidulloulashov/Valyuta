import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valuta/features/managers/valute_bloc.dart';
import 'package:valuta/features/managers/valute_event.dart';
import 'package:valuta/features/managers/valute_state.dart';
import 'currency_input_card.dart';
import 'currency_result_card.dart';
import 'swap_button_widget.dart';

class ConverterCardWidget extends StatelessWidget {
  final CurrencyLoaded state;

  const ConverterCardWidget({
    Key? key,
    required this.state,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        children: [
          CurrencyInputCard(
            label: 'Konvertatsiya qilish',
            amount: state.amount,
            selectedCurrency: state.fromCurrency,
            currencies: state.currencies,
            onAmountChanged: (value) {
              context.read<ValuteBloc>().add(UpdateAmount(value));
            },
            onCurrencyChanged: (value) {
              final amount = double.tryParse(state.amount) ?? 0.0;
              context.read<ValuteBloc>().add(
                    ConvertCurrency(
                      amount: amount,
                      from: value,
                      to: state.toCurrency,
                    ),
                  );
            },
          ),
          SwapButtonWidget(
            onSwap: () {
              context.read<ValuteBloc>().add(SwapCurrencies());
            },
          ),
          CurrencyResultCard(
            label: 'Natija',
            amount: _formatNumber(state.result),
            selectedCurrency: state.toCurrency,
            currencies: state.currencies,
            onCurrencyChanged: (value) {
              final amount = double.tryParse(state.amount) ?? 0.0;
              context.read<ValuteBloc>().add(
                    ConvertCurrency(
                      amount: amount,
                      from: state.fromCurrency,
                      to: value,
                    ),
                  );
            },
          ),
        ],
      ),
    );
  }

  String _formatNumber(double number) {
    final formattedNumber = number.toStringAsFixed(2);
    final parts = formattedNumber.split('.');
    final intPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    String formatted = '';
    int count = 0;

    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count == 3) {
        formatted = ',$formatted';
        count = 0;
      }
      formatted = intPart[i] + formatted;
      count++;
    }

    return '$formatted.$decimalPart';
  }
}