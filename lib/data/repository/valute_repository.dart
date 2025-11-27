import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:valuta/data/model/valute_model.dart';

class ValuteRepository {
  String get cbuBaseUrl {
    final now = DateTime.now();
    final dateStr = '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year}';
    return 'https://cbu.uz/oz/arkhiv-kursov-valyut/json/?date=$dateStr';
  }
  
  final Map<String, Map<String, String>> currencyInfo = {
    'USD': {'name': 'AQSH dollari', 'flag': '🇺🇸'},
    'EUR': {'name': 'Yevro', 'flag': '🇪🇺'},
    'RUB': {'name': 'Rossiya rubli', 'flag': '🇷🇺'},
    'GBP': {'name': 'Angliya funt sterling', 'flag': '🇬🇧'},
    'JPY': {'name': 'Yaponiya iyenasi', 'flag': '🇯🇵'},
    'CNY': {'name': 'Xitoy yuani', 'flag': '🇨🇳'},
    'KRW': {'name': 'Koreya voni', 'flag': '🇰🇷'},
    'TRY': {'name': 'Turkiya lirasi', 'flag': '🇹🇷'},
    'AED': {'name': 'BAA dirhami', 'flag': '🇦🇪'},
    'CHF': {'name': 'Shveytsariya franki', 'flag': '🇨🇭'},
    'CAD': {'name': 'Kanada dollari', 'flag': '🇨🇦'},
    'SEK': {'name': 'Shvetsiya kronasi', 'flag': '🇸🇪'},
  };

  Future<List<ValuteModel>> fetchCurrencies() async {
    try {
      final response = await http.get(
        Uri.parse(cbuBaseUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final List<dynamic> data = json.decode(decodedBody);
        
        List<ValuteModel> currencies = [];

        currencies.add(ValuteModel(
          code: 'UZS',
          name: "O'zbek so'mi",
          flag: '🇺🇿',
          rate: 1.0,
        ));

        for (var item in data) {
          String code = item['Ccy'] ?? '';

          if (currencyInfo.containsKey(code)) {
            double rate = double.tryParse(item['Rate']?.toString() ?? '0') ?? 0.0;

            if (rate > 0) {
              currencies.add(ValuteModel(
                code: code,
                name: currencyInfo[code]!['name']!,
                flag: currencyInfo[code]!['flag']!,
                rate: rate,
              ));
            }
          }
        }


        for (var currency in currencies.take(5)) {
        }

        return currencies;
      } else {
        throw Exception('CBU API xatolik: ${response.statusCode}');
      }
    } catch (e) {
      return _getMockCurrencies();
    }
  }

  List<ValuteModel> _getMockCurrencies() {
    return [
      ValuteModel(code: 'UZS', name: "O'zbek so'mi", flag: '🇺🇿', rate: 1.0),
      ValuteModel(code: 'USD', name: 'AQSH dollari', flag: '🇺🇸', rate: 12920.00),
      ValuteModel(code: 'EUR', name: 'Yevro', flag: '🇪🇺', rate: 13612.50),
      ValuteModel(code: 'RUB', name: 'Rossiya rubli', flag: '🇷🇺', rate: 128.15),
      ValuteModel(code: 'GBP', name: 'Angliya funt sterling', flag: '🇬🇧', rate: 16350.00),
      ValuteModel(code: 'JPY', name: 'Yaponiya iyenasi', flag: '🇯🇵', rate: 83.50),
      ValuteModel(code: 'CNY', name: 'Xitoy yuani', flag: '🇨🇳', rate: 1785.00),
      ValuteModel(code: 'KRW', name: 'Koreya voni', flag: '🇰🇷', rate: 9.25),
      ValuteModel(code: 'TRY', name: 'Turkiya lirasi', flag: '🇹🇷', rate: 375.00),
      ValuteModel(code: 'AED', name: 'BAA dirhami', flag: '🇦🇪', rate: 3520.00),
      ValuteModel(code: 'CHF', name: 'Shveytsariya franki', flag: '🇨🇭', rate: 14700.00),
      ValuteModel(code: 'CAD', name: 'Kanada dollari', flag: '🇨🇦', rate: 9260.00),
      ValuteModel(code: 'SEK', name: 'Shvetsiya kronasi', flag: '🇸🇪', rate: 1240.00),
    ];
  }

  double convertCurrency({
    required double amount,
    required String from,
    required String to,
    required List<ValuteModel> currencies,
  }) {
    if (amount <= 0) return 0.0;

    if (from == to) return amount;

    if (from == 'UZS') {
      final toCurrency = currencies.firstWhere((c) => c.code == to);
      return amount / toCurrency.rate;
    }

    if (to == 'UZS') {
      final fromCurrency = currencies.firstWhere((c) => c.code == from);
      return amount * fromCurrency.rate;
    }

    final fromCurrency = currencies.firstWhere((c) => c.code == from);
    final toCurrency = currencies.firstWhere((c) => c.code == to);
    double amountInUzs = amount * fromCurrency.rate;
    double result = amountInUzs / toCurrency.rate;
    return result;
  }
}