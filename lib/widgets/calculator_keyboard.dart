import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/unit_models.dart';
import '../providers/calculator_provider.dart';

class CalculatorButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final bool isAction; // C, Delete
  final bool isOperator; // +, -, etc
  final VoidCallback onTap;
  final double flex;

  const CalculatorButton({
    super.key,
    this.text = '',
    this.icon,
    this.isAction = false,
    this.isOperator = false,
    required this.onTap,
    this.flex = 1.0,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    Color baseColor = AppTheme.keyLight;
    Color textColor = AppTheme.keyText;

    if (widget.isAction) {
      baseColor = AppTheme.keyAccent;
      textColor = Colors.white;
    } else if (widget.isOperator) {
      baseColor = AppTheme.keyDark;
    }

    return Expanded(
      flex: widget.flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: GestureDetector(
          onTapDown: (_) {
            setState(() => _isPressed = true);
            HapticFeedback.heavyImpact(); // 模拟机械按键的重触感
          },
          onTapUp: (_) {
            setState(() => _isPressed = false);
            widget.onTap();
          },
          onTapCancel: () {
            setState(() => _isPressed = false);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 50),
            // 模拟按压时的物理位移
            transform: Matrix4.translationValues(0, _isPressed ? 4 : 0, 0),
            decoration: BoxDecoration(
              color: baseColor,
              borderRadius: BorderRadius.circular(6), // 硬斜角
              boxShadow: _isPressed
                  ? [
                      // 按下状态：只有微弱的内阴影或完全平坦
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 1),
                        blurRadius: 0,
                      ),
                    ]
                  : [
                      // 侧面3D阴影 (Bevel effect)
                      const BoxShadow(
                        color: AppTheme.shadowDark,
                        offset: Offset(0, 4), // 垂直高度
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                      // 投射阴影 (Soft shadow)
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(0, 6),
                        blurRadius: 6,
                      ),
                    ],
            ),
            child: Container(
              // 添加内部高光以增强塑料感
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.4),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.3],
                ),
              ),
              child: Center(
                child: widget.icon != null
                    ? Icon(widget.icon, color: textColor, size: 24)
                    : Text(
                        widget.text,
                        style: TextStyle(
                          fontFamily: 'RetroPixel',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CalculatorKeyboard extends StatelessWidget {
  const CalculatorKeyboard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context, listen: false);

    // 使用 Column 和 Expanded 让键盘行自动填充可用高度，而不是固定高度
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
                isOperator: true, // Change to dark key for consistency
                onTap: () => provider.delete(),
              ),
              CalculatorButton(
                text: '=',
                isAction: true, // Orange accent for result
                onTap: () => provider.saveHistory(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
