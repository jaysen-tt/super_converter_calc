import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/simple_calculator_provider.dart';

class SimpleCalculatorDisplay extends StatelessWidget {
  const SimpleCalculatorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SimpleCalculatorProvider>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.retroScreen,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 0),
            blurRadius: 10,
            spreadRadius: 0,
          )
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
              color: Colors.black.withValues(alpha: 0.1), width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Input Expression (Top)
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      provider.inputExpression,
                      style: TextStyle(
                        fontFamily: 'RetroPixel',
                        fontFamilyFallback: const ['Courier', 'Menlo', 'Monospace'],
                        fontSize: 24,
                        color: AppTheme.retroScreenText.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ),
              ),

              // Divider
              Container(
                height: 1,
                color: AppTheme.retroScreenText.withValues(alpha: 0.1),
                margin: const EdgeInsets.symmetric(vertical: 8),
              ),

              // Result (Bottom)
              Expanded(
                flex: 3,
                child: Container(
                  alignment: Alignment.bottomRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      provider.result,
                      style: const TextStyle(
                        fontFamily: 'RetroPixel',
                        fontFamilyFallback: ['Courier', 'Menlo', 'Monospace'],
                        fontSize: 48,
                        color: AppTheme.retroScreenText,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
