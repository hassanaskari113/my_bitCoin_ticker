import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'coin_data.dart';
import 'dart:async';
import 'package:intl/intl.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: PriceScreen());
  }
}

class PriceScreen extends StatefulWidget {
  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  Map<String, Map<String, double>> coinsPrices = {};
  Timer? refreshTimer;
  String displayCurrency = 'AUD';
  CoinData coinsData = CoinData();

  double btcCurrRate = 0.0;
  double ethCurrRate = 0.0;
  double ltcCurrRate = 0.0;
  double bnbCurrRate = 0.0;
  double solCurrRate = 0.0;
  double dogeCurrRate = 0.0;

  final NumberFormat formatter = NumberFormat.compact();

  @override
  void initState() {
    super.initState();
    fetchCoinPrices();

    refreshTimer = Timer.periodic(Duration(seconds: 60), (_) {
      fetchCoinPrices();
    });
  }

  Future<void> fetchCoinPrices() async {
    coinsPrices = await coinsData.getBTCPrices();
    setState(() {
      btcCurrRate =
          coinsPrices['bitcoin']?[displayCurrency.toLowerCase()] ?? 0.0;
      ethCurrRate =
          coinsPrices['ethereum']?[displayCurrency.toLowerCase()] ?? 0.0;
      ltcCurrRate =
          coinsPrices['litecoin']?[displayCurrency.toLowerCase()] ?? 0.0;
      bnbCurrRate =
          coinsPrices['binancecoin']?[displayCurrency.toLowerCase()] ?? 0.0;
      solCurrRate =
          coinsPrices['solana']?[displayCurrency.toLowerCase()] ?? 0.0;
      dogeCurrRate =
          coinsPrices['dogecoin']?[displayCurrency.toLowerCase()] ?? 0.0;
    });
  }

  Widget coinCard(String coin, double price, String iconUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 6,
      margin: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
        child: Row(
          children: [
            Image.network(
              iconUrl,
              width: 36,
              height: 36,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.monetization_on,
                  size: 36,
                  color: Colors.grey,
                );
              },
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                '1 $coin = ${price == 0 ? '?' : formatter.format(price)} $displayCurrency',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget currencyPicker() {
    return Container(
      height: 140,
      color: Colors.lightBlue.shade100,
      child: CupertinoPicker(
        backgroundColor: Colors.transparent,
        itemExtent: 32,
        onSelectedItemChanged: (index) {
          setState(() {
            displayCurrency = currenciesList[index];
            btcCurrRate =
                coinsPrices['bitcoin']?[displayCurrency.toLowerCase()] ?? 0.0;
            ethCurrRate =
                coinsPrices['ethereum']?[displayCurrency.toLowerCase()] ?? 0.0;
            ltcCurrRate =
                coinsPrices['litecoin']?[displayCurrency.toLowerCase()] ?? 0.0;
            bnbCurrRate =
                coinsPrices['binancecoin']?[displayCurrency.toLowerCase()] ??
                0.0;
            solCurrRate =
                coinsPrices['solana']?[displayCurrency.toLowerCase()] ?? 0.0;
            dogeCurrRate =
                coinsPrices['dogecoin']?[displayCurrency.toLowerCase()] ?? 0.0;
          });
        },
        children: currenciesList
            .map((c) => Text(c, style: TextStyle(fontSize: 18)))
            .toList(),
      ),
    );
  }

  @override
  void dispose() {
    refreshTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.blue.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 12),
              Text(
                'Crypto-Coins Ticker',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5),
              Expanded(
                child: ListView(
                  children: [
                    coinCard(
                      'BTC',
                      btcCurrRate,
                      'https://assets.coingecko.com/coins/images/1/large/bitcoin.png',
                    ),
                    coinCard(
                      'ETH',
                      ethCurrRate,
                      'https://assets.coingecko.com/coins/images/279/large/ethereum.png',
                    ),
                    coinCard(
                      'LTC',
                      ltcCurrRate,
                      'https://assets.coingecko.com/coins/images/2/large/litecoin.png',
                    ),
                    coinCard(
                      'BNB',
                      bnbCurrRate,
                      'https://assets.coingecko.com/coins/images/825/large/binance-coin-logo.png',
                    ),
                    coinCard(
                      'SOL',
                      solCurrRate,
                      'https://assets.coingecko.com/coins/images/4128/large/solana.png',
                    ),
                    coinCard(
                      'DOGE',
                      dogeCurrRate,
                      'https://assets.coingecko.com/coins/images/5/large/dogecoin.png',
                    ),
                  ],
                ),
              ),
              currencyPicker(),
            ],
          ),
        ),
      ),
    );
  }
}
