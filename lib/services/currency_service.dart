import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/unit_models.dart';

class CurrencyService {
  static const String _baseUrl = 'https://api.frankfurter.app/latest';
  static const String _baseCurrency = 'USD'; // We use USD as base for factors

  // Singleton
  static final CurrencyService _instance = CurrencyService._internal();
  factory CurrencyService() => _instance;
  CurrencyService._internal();

  DateTime? _lastUpdate;
  Map<String, double>? _cachedRates;

  DateTime? get lastUpdate => _lastUpdate;

  Future<Map<String, double>?> fetchRates() async {
    try {
      // Fetch rates with USD as base
      final response = await http.get(Uri.parse('$_baseUrl?from=$_baseCurrency'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rates = Map<String, dynamic>.from(data['rates']);
        
        // Convert to <String, double>
        final Map<String, double> parsedRates = {};
        
        // Base currency (USD) is always 1.0
        parsedRates[_baseCurrency] = 1.0;

        rates.forEach((key, value) {
          if (value is num) {
            parsedRates[key] = value.toDouble();
          }
        });

        _cachedRates = parsedRates;
        _lastUpdate = DateTime.now();
        return parsedRates;
      } else {
        print('Failed to load exchange rates: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error fetching exchange rates: $e');
      return null;
    }
  }

  // Update a list of units with the latest rates
  List<Unit> updateUnitsWithRates(List<Unit> units, Map<String, double> rates) {
    return units.map((unit) {
      if (unit.code != null && rates.containsKey(unit.code)) {
        // Calculate factor relative to base unit (USD)
        // If USD is base (factor 1.0), and 1 USD = 7.2 CNY
        // Then CNY factor should be 1/7.2 because:
        // Value in Base (USD) = Value in Unit * Factor
        // 100 CNY * (1/7.2) = 13.88 USD
        
        final rate = rates[unit.code]!;
        // Avoid division by zero
        final newFactor = rate != 0 ? 1.0 / rate : unit.factor;
        
        return unit.copyWith(factor: newFactor);
      }
      return unit;
    }).toList();
  }
}
