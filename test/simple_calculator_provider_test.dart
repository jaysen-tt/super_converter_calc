import 'package:flutter_test/flutter_test.dart';
import 'package:super_converter_calc/providers/simple_calculator_provider.dart';

void main() {
  late SimpleCalculatorProvider provider;

  setUp(() {
    provider = SimpleCalculatorProvider();
  });

  group('SimpleCalculatorProvider', () {
    test('Initial state', () {
      expect(provider.inputExpression, '0');
      expect(provider.result, '0');
    });

    test('Add input digits', () {
      provider.addInput('1');
      expect(provider.inputExpression, '1');
      provider.addInput('2');
      expect(provider.inputExpression, '12');
    });

    test('Add operator', () {
      provider.addInput('5');
      provider.addInput('+');
      expect(provider.inputExpression, '5+');
    });

    test('Replace operator', () {
      provider.addInput('5');
      provider.addInput('+');
      provider.addInput('-');
      expect(provider.inputExpression, '5-');
    });

    test('Basic addition', () {
      provider.addInput('2');
      provider.addInput('+');
      provider.addInput('3');
      provider.calculate();
      expect(provider.result, '5');
    });

    test('Basic subtraction', () {
      provider.addInput('5');
      provider.addInput('-');
      provider.addInput('2');
      provider.calculate();
      expect(provider.result, '3');
    });

    test('Basic multiplication', () {
      provider.addInput('4');
      provider.addInput('×');
      provider.addInput('2');
      provider.calculate();
      expect(provider.result, '8');
    });

    test('Basic division', () {
      provider.addInput('8');
      provider.addInput('÷');
      provider.addInput('2');
      provider.calculate();
      expect(provider.result, '4');
    });

    test('Division by zero', () {
      provider.addInput('5');
      provider.addInput('÷');
      provider.addInput('0');
      provider.calculate();
      expect(provider.result, 'Error');
    });

    test('Decimal precision', () {
      provider.addInput('1');
      provider.addInput('÷');
      provider.addInput('3');
      provider.calculate();
      // Should be 0.33333333 (8 decimals)
      expect(provider.result, '0.33333333');
    });

    test('Complex expression', () {
      // 2 + 3 * 4 = 14
      provider.addInput('2');
      provider.addInput('+');
      provider.addInput('3');
      provider.addInput('×');
      provider.addInput('4');
      provider.calculate();
      expect(provider.result, '14');
    });

    test('Clear', () {
      provider.addInput('1');
      provider.addInput('2');
      provider.clear();
      expect(provider.inputExpression, '0');
      expect(provider.result, '0');
    });

    test('Delete', () {
      provider.addInput('1');
      provider.addInput('2');
      provider.delete();
      expect(provider.inputExpression, '1');
      provider.delete();
      expect(provider.inputExpression, '0');
    });

    test('Continue calculation after result', () {
      provider.addInput('2');
      provider.addInput('+');
      provider.addInput('2');
      provider.calculate(); // Result 4

      provider.addInput('×'); // Should use 4
      expect(provider.inputExpression, '4×');

      provider.addInput('3');
      provider.calculate();
      expect(provider.result, '12');
    });

    test('New calculation after result', () {
      provider.addInput('2');
      provider.addInput('+');
      provider.addInput('2');
      provider.calculate(); // Result 4

      provider.addInput('3'); // Should start new
      expect(provider.inputExpression, '3');
    });
  });
}
