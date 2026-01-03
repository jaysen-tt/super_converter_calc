import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:intl/intl.dart';
import '../services/history_service.dart';

class SimpleCalculatorProvider with ChangeNotifier {
  String _inputExpression = '0';
  String _result = '0';
  bool _isResultCalculated = false;

  String get inputExpression => _inputExpression;
  String get result => _result;

  void addInput(String value) {
    if (_isResultCalculated) {
      // If a result was just calculated
      if (['+', '-', '×', '÷'].contains(value)) {
        // If operator, continue with result
        _inputExpression = _result;
      } else {
        // If number, start fresh
        _inputExpression = '0';
      }
      _isResultCalculated = false;
    }

    if (_inputExpression == '0' && !['.', '+', '-', '×', '÷'].contains(value)) {
      _inputExpression = value;
    } else {
      // Prevent multiple decimals in one number
      if (value == '.') {
        final lastNumber = _inputExpression.split(RegExp(r'[+\-×÷]')).last;
        if (lastNumber.contains('.')) return;
      }
      // Prevent multiple operators in a row (replace the last one if it's an operator)
      if (['+', '-', '×', '÷'].contains(value)) {
        if (_inputExpression.isNotEmpty) {
          String lastChar =
              _inputExpression.substring(_inputExpression.length - 1);
          if (['+', '-', '×', '÷'].contains(lastChar)) {
            _inputExpression =
                _inputExpression.substring(0, _inputExpression.length - 1) +
                    value;
            notifyListeners();
            return;
          }
        }
      }

      _inputExpression += value;
    }

    // Auto-calculate for continuous feedback, but catch errors silently
    if (!_isResultCalculated && !['+', '-', '×', '÷'].contains(value)) {
      tryCalculate(silent: true);
    }

    notifyListeners();
  }

  void clear() {
    _inputExpression = '0';
    _result = '0';
    _isResultCalculated = false;
    notifyListeners();
  }

  void delete() {
    if (_isResultCalculated) {
      _inputExpression = '0';
      _result = '0';
      _isResultCalculated = false;
    } else if (_inputExpression.length > 1) {
      _inputExpression =
          _inputExpression.substring(0, _inputExpression.length - 1);
    } else {
      _inputExpression = '0';
    }
    tryCalculate(silent: true);
    notifyListeners();
  }

  void calculate() {
    tryCalculate(silent: false);
    _isResultCalculated = true;
    if (_result != 'Error') {
      saveHistory();
    }
    notifyListeners();
  }

  Future<void> saveHistory() async {
    if (_inputExpression == '0') return;

    final item = HistoryItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: DateTime.now(),
      expression: _inputExpression,
      sourceAmount: '',
      sourceUnit: '',
      targetAmount: _result,
      targetUnit: '',
      category: 'Calculator',
    );

    await HistoryService.addHistory(item);
  }

  void tryCalculate({bool silent = false}) {
    try {
      String finalExpression =
          _inputExpression.replaceAll('×', '*').replaceAll('÷', '/');

      // Remove trailing operators for calculation
      if (finalExpression.isNotEmpty) {
        String lastChar = finalExpression.substring(finalExpression.length - 1);
        if (['+', '-', '*', '/'].contains(lastChar)) {
          finalExpression =
              finalExpression.substring(0, finalExpression.length - 1);
        }
      }

      Parser p = Parser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      if (eval.isInfinite || eval.isNaN) {
        if (!silent) _result = 'Error';
      } else {
        // Format result: remove trailing zeros, max 8 decimal places
        NumberFormat formatter = NumberFormat("#.########", "en_US");
        _result = formatter.format(eval);
      }
    } catch (e) {
      if (!silent) _result = 'Error';
    }
  }
}
