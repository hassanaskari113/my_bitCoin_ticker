import 'package:http/http.dart' as http;
import 'dart:convert';

const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR',
  'PKR',
];

const List<String> cryptoList = [
  'bitcoin',
  'ethereum',
  'litecoin',
  'binancecoin',
  'solana',
  'dogecoin',
];

class CoinData {
  Future<Map<String, Map<String, double>>> getBTCPrices() async {
    final vsCurrencies = currenciesList.map((e) => e.toLowerCase()).join(',');

    final cryptoIds = cryptoList.join(',');

    final url =
        'https://api.coingecko.com/api/v3/simple/price?ids=$cryptoIds&vs_currencies=$vsCurrencies';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      Map<String, Map<String, double>> prices = {};

      data.forEach((coin, values) {
        prices[coin] = Map<String, double>.from(
          (values as Map).map(
            (k, v) => MapEntry(k.toString(), (v as num).toDouble()),
          ),
        );
      });

      return prices;
    } else {
      print('Error fetching coin prices: ${response.statusCode}');
      return {};
    }
  }
}
