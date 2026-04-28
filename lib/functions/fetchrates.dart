// ignore: unused_import
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/ratesmodel.dart';
import 'package:fyp/models/allcurrencies.dart';



Future<RatesModel> fetchrates() async {
  final response = await http.get(Uri.parse(
      'https://openexchangerates.org/api/latest.json?app_id=6d9804c680e840c98170ca6086123bf8'));

  print(response.body);
  final result = ratesModelFromJson(response.body);

  return (result);
}

Future<Map<String, dynamic>> fetchcurrencies() async {
  final response = await http.get(Uri.parse(
      'https://openexchangerates.org/api/currencies.json?app_id=6d9804c680e840c98170ca6086123bf8'));
  print(response.body);
  final allCurrencies = allCurrenciesFromJson(response.body);
  return allCurrencies;
}

String convertusd(Map exchangerates, String usd, String currency) {
  String output =
      ((exchangerates[currency] * double.parse(usd)).toStringAsFixed(2))
          .toString();
  return output;
}

String convertany(Map exchangerates, String amount, String currencybase,
    String currencyfinal) {
  String output = ((double.parse(amount) / exchangerates[currencybase]) *
          exchangerates[currencyfinal])
      .toStringAsFixed(2)
      .toString();
  return output;
}



