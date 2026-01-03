import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import 'history_screen.dart';
import 'settings_screen.dart';
import '../widgets/conversion_display.dart';
import '../widgets/calculator_keyboard.dart';
import '../widgets/simple_calculator_display.dart';
import '../widgets/simple_calculator_keyboard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isCalculatorMode = false;

  void _toggleMode() {
    setState(() {
      _isCalculatorMode = !_isCalculatorMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.retroBeige,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.retroBeige,
              borderRadius: BorderRadius.circular(20),
              // 塑料外壳的立体效果
              boxShadow: [
                // 左上高光
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.6),
                  offset: const Offset(-4, -4),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
                // 右下阴影
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  offset: const Offset(4, 4),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
              // 模拟塑料的微弱纹理或斜角边缘
              border: Border.all(
                color: AppTheme.retroBeige,
                width: 4,
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  children: [
                    // 顶部标题栏区域
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              _isCalculatorMode ? '普通计算器' : '超级换算器',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                letterSpacing: 1.5,
                                color: AppTheme.keyText,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Row(
                            children: [
                              // Mode Switcher
                              Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.retroBeige,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    const BoxShadow(
                                      color: Colors.white,
                                      offset: Offset(-2, -2),
                                      blurRadius: 4,
                                    ),
                                    BoxShadow(
                                      color: AppTheme.shadowDark
                                          .withValues(alpha: 0.3),
                                      offset: const Offset(2, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: Icon(
                                      _isCalculatorMode
                                          ? Icons.compare_arrows
                                          : Icons.calculate,
                                      color: AppTheme.keyText),
                                  onPressed: _toggleMode,
                                  tooltip: _isCalculatorMode
                                      ? 'Converter Mode'
                                      : 'Calculator Mode',
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.retroBeige,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    const BoxShadow(
                                      color: Colors.white,
                                      offset: Offset(-2, -2),
                                      blurRadius: 4,
                                    ),
                                    BoxShadow(
                                      color: AppTheme.shadowDark
                                          .withValues(alpha: 0.3),
                                      offset: const Offset(2, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.settings,
                                      color: AppTheme.keyText),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SettingsScreen()),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.retroBeige,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    const BoxShadow(
                                      color: Colors.white,
                                      offset: Offset(-2, -2),
                                      blurRadius: 4,
                                    ),
                                    BoxShadow(
                                      color: AppTheme.shadowDark
                                          .withValues(alpha: 0.3),
                                      offset: const Offset(2, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.history,
                                      color: AppTheme.keyText),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const HistoryScreen()),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // 屏幕区域 (自适应高度)
                    Expanded(
                      flex: 45,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: _isCalculatorMode
                            ? const SimpleCalculatorDisplay()
                            : const ConversionDisplay(),
                      ),
                    ),

                    // 装饰性分隔线条
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 8.0),
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              AppTheme.shadowDark.withValues(alpha: 0.3),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),

                    // 键盘区域 (常驻固定)
                    Expanded(
                      flex: 55,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: _isCalculatorMode
                            ? const SimpleCalculatorKeyboard()
                            : const CalculatorKeyboard(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
