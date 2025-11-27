import 'package:flutter/material.dart';
import 'package:valuta/data/model/valute_model.dart';
import 'package:valuta/features/widgets/number_formatter.dart';

class CurrencyPickerModal extends StatelessWidget {
  final List<ValuteModel> currencies;
  final String selectedCurrency;
  final Function(String) onCurrencySelected;

  const CurrencyPickerModal({
    Key? key,
    required this.currencies,
    required this.selectedCurrency,
    required this.onCurrencySelected,
  }) : super(key: key);

  static void show({
    required BuildContext context,
    required List<ValuteModel> currencies,
    required String selectedCurrency,
    required Function(String) onCurrencySelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CurrencyPickerModal(
        currencies: currencies,
        selectedCurrency: selectedCurrency,
        onCurrencySelected: onCurrencySelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Valyuta tanlang',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2d3748),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: currencies.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: Colors.grey[200],
              ),
              itemBuilder: (context, index) {
                final currency = currencies[index];
                final isSelected = currency.code == selectedCurrency;

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  leading: Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF667eea).withOpacity(0.1)
                          : Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      currency.flag,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                  title: Text(
                    currency.code,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isSelected
                          ? const Color(0xFF667eea)
                          : const Color(0xFF2d3748),
                    ),
                  ),
                  subtitle: Text(
                    currency.name,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                  trailing: isSelected
                      ? Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFF667eea),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        )
                      : currency.code != 'UZS'
                          ? Text(
                              '${NumberFormatter.format(currency.rate)} so\'m',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          : null,
                  onTap: () {
                    onCurrencySelected(currency.code);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}