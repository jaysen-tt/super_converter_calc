import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 复古配色方案
  static const Color retroBeige = Color(0xFFE0E0D1);   // 外壳米色
  static const Color retroScreen = Color(0xFF9EA792);  // LCD 灰绿色
  static const Color retroScreenText = Color(0xFF2B3325); // LCD 文字深色
  
  static const Color keyLight = Color(0xFFF0F0E0);     // 浅色按键
  static const Color keyDark = Color(0xFFD0D0C0);      // 深色功能键
  static const Color keyAccent = Color(0xFFFF7E5F);    // 复古橙色 (C/AC)
  static const Color keyText = Color(0xFF3D3D3D);      // 按键文字颜色
  
  static const Color shadowDark = Color(0xFF8A8A7B);   // 深色阴影
  static const Color shadowLight = Color(0xFFFFFFF0);  // 浅色高光

  static ThemeData get retroTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: retroBeige,
      primaryColor: keyAccent,
      colorScheme: const ColorScheme.light(
        primary: keyAccent,
        secondary: keyDark,
        surface: retroBeige,
        onSurface: keyText,
      ),
      // 使用 Roboto Mono 作为默认等宽字体，或者之后在组件中指定特定 LCD 字体
      textTheme: GoogleFonts.robotoMonoTextTheme(ThemeData.light().textTheme).apply(
        bodyColor: keyText,
        displayColor: keyText,
      ),
      iconTheme: const IconThemeData(color: keyText),
    );
  }
}
