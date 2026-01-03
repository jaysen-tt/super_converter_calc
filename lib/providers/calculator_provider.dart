import 'dart:async'; // Added for Timer
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import '../models/unit_models.dart';
import '../services/currency_service.dart';
import 'package:intl/intl.dart';

import '../services/history_service.dart';

class CalculatorProvider with ChangeNotifier {
  String _inputExpression = '0';
  String _result = '0';
  Timer? _debounceTimer;

  UnitCategory? _currentCategory;
  Unit? _sourceUnit;
  Unit? _targetUnit;

  // Currency specific state
  bool _isLoadingRates = false;
  String? _ratesError;
  DateTime? _lastRatesUpdate;

  CalculatorProvider() {
    // Initial state is empty
  }

  String get inputExpression => _inputExpression;
  String get result => _result;
  UnitCategory? get currentCategory => _currentCategory;
  Unit? get sourceUnit => _sourceUnit;
  Unit? get targetUnit => _targetUnit;

  bool get isCategorySelected => _currentCategory != null;
  bool get isLoadingRates => _isLoadingRates;
  String? get ratesError => _ratesError;
  DateTime? get lastRatesUpdate => _lastRatesUpdate;

  void setCategory(UnitCategory category) {
    // Save previous category state if valid
    if (_inputExpression != '0' && isCategorySelected) {
      saveHistory();
    }
    _debounceTimer?.cancel();

    _currentCategory = category;

    // Default unit selection logic
    if (category.type == UnitType.currency) {
      // Default currency: RMB (CNY) to USD
      try {
        _sourceUnit = category.units.firstWhere((u) => u.code == 'CNY',
            orElse: () => category.units[0]);
        _targetUnit = category.units.firstWhere((u) => u.code == 'USD',
            orElse: () => category.units[1]);
      } catch (e) {
        _sourceUnit = category.units[0];
        _targetUnit =
            category.units.length > 1 ? category.units[1] : category.units[0];
      }

      // Auto-update rates when currency is selected
      _fetchCurrencyRates();
    } else {
      _sourceUnit = category.units[0];
      if (category.units.length > 1) {
        _targetUnit = category.units[1];
      } else {
        _targetUnit = category.units[0];
      }
    }

    _inputExpression = '0';
    _result = '0';

    notifyListeners();
  }

  Future<void> _fetchCurrencyRates() async {
    if (_currentCategory == null || _currentCategory!.type != UnitType.currency)
      return;

    _isLoadingRates = true;
    _ratesError = null;
    notifyListeners();

    final service = CurrencyService();
    // Check if we need to fetch (e.g., if cache is old or empty)
    // For now, fetch every time category is selected or refreshed
    final rates = await service.fetchRates();

    if (rates != null) {
      // Update units in current category with new rates
      final updatedUnits =
          service.updateUnitsWithRates(_currentCategory!.units, rates);

      // Update the category with new units
      _currentCategory = _currentCategory!.copyWith(units: updatedUnits);

      // Also update source/target units if they are in the list
      // We need to find the updated unit object that corresponds to current source/target
      if (_sourceUnit != null) {
        _sourceUnit = updatedUnits.firstWhere(
            (u) => u.name == _sourceUnit!.name,
            orElse: () => _sourceUnit!);
      }
      if (_targetUnit != null) {
        _targetUnit = updatedUnits.firstWhere(
            (u) => u.name == _targetUnit!.name,
            orElse: () => _targetUnit!);
      }

      _lastRatesUpdate = service.lastUpdate;

      // Recalculate result with new rates
      calculate();
    } else {
      _ratesError = "更新汇率失败";
    }

    _isLoadingRates = false;
    notifyListeners();
  }

  // Public method to manually refresh rates
  Future<void> refreshRates() async {
    await _fetchCurrencyRates();
  }

  void setSourceUnit(Unit unit) {
    _sourceUnit = unit;
    calculate();
    notifyListeners();
  }

  void setTargetUnit(Unit unit) {
    _targetUnit = unit;
    calculate();
    notifyListeners();
  }

  void addInput(String value) {
    if (!isCategorySelected) return;

    if (_inputExpression == '0' && value != '.') {
      _inputExpression = value;
    } else {
      _inputExpression += value;
    }
    calculate();
    _resetDebounceTimer();
    notifyListeners();
  }

  void clear() {
    saveHistory(); // Save before clearing if there's valid data
    _inputExpression = '0';
    _result = '0';
    notifyListeners();
  }

  void delete() {
    if (!isCategorySelected) return;

    if (_inputExpression.length > 1) {
      _inputExpression =
          _inputExpression.substring(0, _inputExpression.length - 1);
    } else {
      _inputExpression = '0';
    }
    calculate();
    _resetDebounceTimer();
    notifyListeners();
  }

  void _resetDebounceTimer() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(seconds: 2), () {
      saveHistory();
    });
  }

  void calculate() {
    if (!isCategorySelected || _sourceUnit == null || _targetUnit == null)
      return;

    try {
      String finalExpression =
          _inputExpression.replaceAll('×', '*').replaceAll('÷', '/');

      Parser p = Parser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      double valueInBase = (eval + _sourceUnit!.offset) * _sourceUnit!.factor;
      double finalValue =
          (valueInBase / _targetUnit!.factor) - _targetUnit!.offset;

      NumberFormat formatter = NumberFormat("#,##0.########", "en_US");
      _result = formatter.format(finalValue);
    } catch (e) {
      // Ignore errors during typing
    }
  }

  Future<void> saveHistory() async {
    if (_inputExpression == '0' || !isCategorySelected) return;

    final item = HistoryItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      expression: _inputExpression,
      sourceAmount: _inputExpression,
      sourceUnit: _sourceUnit!.symbol,
      targetAmount: _result,
      targetUnit: _targetUnit!.symbol,
      category: _currentCategory!.name,
    );

    await HistoryService.addHistory(item);
  }
}
