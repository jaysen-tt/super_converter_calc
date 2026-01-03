import 'dart:async'; // Added for Timer
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Added for Clipboard
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
// import 'package:google_fonts/google_fonts.dart'; // Temporarily disable to debug
import '../core/app_theme.dart';
import '../providers/calculator_provider.dart';
import '../models/unit_models.dart';

class ConversionDisplay extends StatelessWidget {
  final VoidCallback? onInputTap;

  const ConversionDisplay({super.key, this.onInputTap});

  void _showUnitPicker(BuildContext context, bool isSource) {
    // Only show picker if category is selected
    final provider = Provider.of<CalculatorProvider>(context, listen: false);
    if (!provider.isCategorySelected) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.retroBeige,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Consumer<CalculatorProvider>(
          builder: (context, provider, _) {
            if (!provider.isCategorySelected) return const SizedBox.shrink();

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    isSource ? '选择源单位' : '选择目标单位',
                    style: const TextStyle(
                      fontFamily: 'RetroPixel', // Use the local font
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.keyText,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.currentCategory!.units.length,
                    itemBuilder: (context, index) {
                      final unit = provider.currentCategory!.units[index];
                      final isSelected = isSource
                          ? provider.sourceUnit == unit
                          : provider.targetUnit == unit;

                      return ListTile(
                        title: Text(
                          unit.name,
                          style: TextStyle(
                            fontFamily: 'RetroPixel',
                            fontFamilyFallback: const [
                              'Courier',
                              'Menlo',
                              'Monospace'
                            ],
                            color: isSelected
                                ? AppTheme.keyAccent
                                : AppTheme.keyText,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        trailing: Text(
                          unit.symbol,
                          style: TextStyle(
                            fontFamily: 'RetroPixel',
                            fontFamilyFallback: const [
                              'Courier',
                              'Menlo',
                              'Monospace'
                            ],
                            color: isSelected
                                ? AppTheme.keyAccent
                                : AppTheme.keyText.withValues(alpha: 0.6),
                          ),
                        ),
                        onTap: () {
                          if (isSource) {
                            provider.setSourceUnit(unit);
                          } else {
                            provider.setTargetUnit(unit);
                          }
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    return Column(
      children: [
        // Category Selector - Retro Buttons
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: UnitData.categories.map((category) {
              final isSelected = provider.isCategorySelected &&
                  provider.currentCategory!.name == category.name;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => provider.setCategory(category),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppTheme.keyDark : AppTheme.retroBeige,
                      borderRadius: BorderRadius.circular(4), // Harder edges
                      border: Border.all(
                        color:
                            isSelected ? AppTheme.keyText : Colors.transparent,
                        width: 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              // Pressed state: Inner shadow
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                offset: const Offset(1, 1),
                                blurRadius: 2,
                                spreadRadius: 0,
                              )
                            ]
                          : [
                              // Unpressed state: Pop out
                              const BoxShadow(
                                color: Colors.white,
                                offset: Offset(-1, -1),
                                blurRadius: 0,
                                spreadRadius: 0,
                              ),
                              BoxShadow(
                                color:
                                    AppTheme.shadowDark.withValues(alpha: 0.4),
                                offset: const Offset(1, 1),
                                blurRadius: 1,
                                spreadRadius: 0,
                              ),
                            ],
                    ),
                    child: Text(
                      category.name.toUpperCase(),
                      style: TextStyle(
                        fontFamily: 'RetroPixel', // Use local font
                        color: AppTheme.keyText,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        // LCD Screen Container
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.retroScreen,
              borderRadius: BorderRadius.circular(8),
              // border: Border.all(
              //   color: Colors.black.withOpacity(0.2),
              //   width: 4,
              // ), // Replaced custom border with simple border all to fix borderRadius error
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
              // Add inner container for the bezel effect using margin instead of border
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                    color: Colors.black.withValues(alpha: 0.1), width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: !provider.isCategorySelected
                    ? Center(
                        child: Text(
                          "请选择换算单位",
                          style: TextStyle(
                            fontFamily: 'RetroPixel',
                            fontSize: 18,
                            color:
                                AppTheme.retroScreenText.withValues(alpha: 0.5),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Source Line
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () => _showUnitPicker(context, true),
                                child: Row(
                                  children: [
                                    Text(
                                      provider.sourceUnit!.name,
                                      style: TextStyle(
                                        fontFamily: 'RetroPixel',
                                        fontFamilyFallback: const [
                                          'Courier',
                                          'Menlo',
                                          'Monospace'
                                        ],
                                        color: AppTheme.retroScreenText
                                            .withValues(alpha: 0.7),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const Icon(Icons.arrow_drop_down,
                                        size: 16,
                                        color: AppTheme.retroScreenText),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: onInputTap,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    reverse: true, // Scroll to end
                                    child: FittedBox(
                                      // Auto-scale down for input expression too
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            provider.inputExpression.isEmpty
                                                ? "0"
                                                : provider.inputExpression,
                                            style: TextStyle(
                                              fontFamily: 'RetroPixel',
                                              fontFamilyFallback: const [
                                                'Courier',
                                                'Menlo',
                                                'Monospace'
                                              ],
                                              fontSize: 32,
                                              color: AppTheme.retroScreenText
                                                  .withValues(alpha: 0.8),
                                            ),
                                          ),
                                          const _BlinkingCursor(),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Divider inside LCD
                          Container(
                            height: 1,
                            color:
                                AppTheme.retroScreenText.withValues(alpha: 0.1),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                          ),

                          // Target Line (Main Result)
                          Expanded(
                            child: SizedBox(
                              width: double.infinity,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      GestureDetector(
                                        onTap: () =>
                                            _showUnitPicker(context, false),
                                        child: Row(
                                          children: [
                                            Text(
                                              provider.targetUnit!.name,
                                              style: const TextStyle(
                                                fontFamily: 'RetroPixel',
                                                fontFamilyFallback: [
                                                  'Courier',
                                                  'Menlo',
                                                  'Monospace'
                                                ],
                                                color: AppTheme.retroScreenText,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const Icon(Icons.arrow_drop_down,
                                                size: 16,
                                                color:
                                                    AppTheme.retroScreenText),
                                          ],
                                        ),
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        icon: const Icon(Icons.copy,
                                            size: 16,
                                            color: AppTheme.retroScreenText),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: () {
                                          Clipboard.setData(ClipboardData(
                                              text: provider.result));
                                          provider.saveHistory();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                '已复制: ${provider.result}',
                                                style: const TextStyle(
                                                    fontFamily: 'RetroPixel'),
                                              ),
                                              duration:
                                                  const Duration(seconds: 1),
                                              backgroundColor: AppTheme.keyDark,
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: onInputTap,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          reverse: true,
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            alignment: Alignment.centerRight,
                                            child: Text(
                                              provider.result,
                                              style: const TextStyle(
                                                fontFamily: 'RetroPixel',
                                                fontFamilyFallback: [
                                                  'Courier',
                                                  'Menlo',
                                                  'Monospace'
                                                ],
                                                fontSize: 56,
                                                fontWeight: FontWeight.bold,
                                                color: AppTheme.retroScreenText,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Currency Rate Status Bar
                          if (provider.currentCategory?.type ==
                              UnitType.currency)
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (provider.isLoadingRates)
                                    const SizedBox(
                                      width: 12,
                                      height: 12,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppTheme.retroScreenText,
                                      ),
                                    )
                                  else
                                    GestureDetector(
                                      onTap: () => provider.refreshRates(),
                                      child: const Icon(Icons.refresh,
                                          size: 14,
                                          color: AppTheme.retroScreenText),
                                    ),
                                  const SizedBox(width: 4),
                                  Text(
                                    provider.isLoadingRates
                                        ? "正在更新汇率..."
                                        : provider.ratesError != null
                                            ? provider.ratesError!
                                            : provider.lastRatesUpdate != null
                                                ? "汇率更新于 ${DateFormat('HH:mm').format(provider.lastRatesUpdate!)}"
                                                : "使用内置汇率",
                                    style: TextStyle(
                                      fontFamily: 'RetroPixel',
                                      fontSize: 10,
                                      color: AppTheme.retroScreenText
                                          .withValues(alpha: 0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
              ),
            ),
          ),
        ),

        // Currency Status Indicator
        if (provider.isCategorySelected &&
            provider.currentCategory!.type == UnitType.currency)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (provider.isLoadingRates)
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppTheme.retroScreenText,
                    ),
                  )
                else
                  const Icon(Icons.check_circle_outline,
                      size: 14, color: AppTheme.keyText),
                const SizedBox(width: 6),
                Text(
                  provider.isLoadingRates
                      ? "正在更新汇率..."
                      : provider.ratesError ??
                          (provider.lastRatesUpdate != null
                              ? "汇率更新于: ${DateFormat('HH:mm').format(provider.lastRatesUpdate!)}"
                              : "使用内置汇率"),
                  style: TextStyle(
                    fontFamily: 'RetroPixel',
                    fontSize: 10,
                    color: AppTheme.keyText.withValues(alpha: 0.6),
                  ),
                ),
                if (!provider.isLoadingRates)
                  GestureDetector(
                    onTap: () => provider.refreshRates(),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: Icon(Icons.refresh,
                          size: 14, color: AppTheme.keyText),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  _BlinkingCursorState createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 2,
        height: 24,
        color: AppTheme.retroScreenText.withValues(alpha: 0.8),
        margin: const EdgeInsets.only(left: 2),
      ),
    );
  }
}
