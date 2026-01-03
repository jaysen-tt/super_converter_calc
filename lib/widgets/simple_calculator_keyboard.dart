import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/simple_calculator_provider.dart';
import 'calculator_keyboard.dart'; // Import to reuse CalculatorButton

class SimpleCalculatorKeyboard extends StatelessWidget {
  const SimpleCalculatorKeyboard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SimpleCalculatorProvider>(context, listen: false);

    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: 'C',
                isAction: true,
                onTap: () => provider.clear(),
              ),
              CalculatorButton(
                text: '(',
                isOperator: true,
                onTap: () => provider.addInput('('),
              ),
              CalculatorButton(
                text: ')',
                isOperator: true,
                onTap: () => provider.addInput(')'),
              ),
              CalculatorButton(
                text: '÷',
                isOperator: true,
                onTap: () => provider.addInput('÷'),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              CalculatorButton(text: '7', onTap: () => provider.addInput('7')),
              CalculatorButton(text: '8', onTap: () => provider.addInput('8')),
              CalculatorButton(text: '9', onTap: () => provider.addInput('9')),
              CalculatorButton(
                text: '×',
                isOperator: true,
                onTap: () => provider.addInput('×'),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              CalculatorButton(text: '4', onTap: () => provider.addInput('4')),
              CalculatorButton(text: '5', onTap: () => provider.addInput('5')),
              CalculatorButton(text: '6', onTap: () => provider.addInput('6')),
              CalculatorButton(
                text: '-',
                isOperator: true,
                onTap: () => provider.addInput('-'),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              CalculatorButton(text: '1', onTap: () => provider.addInput('1')),
              CalculatorButton(text: '2', onTap: () => provider.addInput('2')),
              CalculatorButton(text: '3', onTap: () => provider.addInput('3')),
              CalculatorButton(
                text: '+',
                isOperator: true,
                onTap: () => provider.addInput('+'),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              CalculatorButton(
                text: '0',
                onTap: () => provider.addInput('0'),
              ),
              CalculatorButton(
                text: '.',
                onTap: () => provider.addInput('.'),
              ),
              CalculatorButton(
                icon: Icons.backspace_outlined,
                isOperator: true,
                onTap: () => provider.delete(),
              ),
              CalculatorButton(
                text: '=',
                isAction: true,
                onTap: () => provider.calculate(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
