import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'providers/calculator_provider.dart';
import 'screens/home_screen.dart';
import 'services/history_service.dart';
import 'providers/simple_calculator_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  await HistoryService.init();
  
  // Set system UI overlay style for full screen effect
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark, // Change to dark icons for beige background
    systemNavigationBarColor: AppTheme.retroBeige, // Updated constant name
    systemNavigationBarIconBrightness: Brightness.dark, // Change to dark icons
  ));

  runApp(const SuperConverterApp());
}

class SuperConverterApp extends StatelessWidget {
  const SuperConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalculatorProvider()),
        ChangeNotifierProvider(create: (_) => SimpleCalculatorProvider()),
      ],
      child: MaterialApp(
        title: '超级换算器',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.retroTheme, // Use the new theme getter
        home: const HomeScreen(),
      ),
    );
  }
}

