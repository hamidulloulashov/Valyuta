import 'package:flutter/material.dart';
import 'package:valuta/features/managers/valute_state.dart';
import 'package:valuta/features/widgets/number_formatter.dart';

class ExchangeRateInfoWidget extends StatelessWidget {
  final CurrencyLoaded state;

  const ExchangeRateInfoWidget({
    Key? key,
    required this.state,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '1 ${state.fromCurrency} = ',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                _getExchangeRate(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: Colors.white.withOpacity(0.9),
                ),
                const SizedBox(width: 6),
                Text(
                  'Yangilangan: ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getExchangeRate() {
    try {
      final fromCurrency = state.currencies.firstWhere((c) => c.code == state.fromCurrency);
      final toCurrency = state.currencies.firstWhere((c) => c.code == state.toCurrency);

      double rate;

      if (state.fromCurrency == 'UZS') {
        rate = 1.0 / toCurrency.rate;
      } else if (state.toCurrency == 'UZS') {
        rate = fromCurrency.rate;
      } else {
        rate = fromCurrency.rate / toCurrency.rate;
      }

      return '${NumberFormatter.format(rate)} ${state.toCurrency}';
    } catch (e) {
      return '0.00 ${state.toCurrency}';
    }
  }
}