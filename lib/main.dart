import 'package:flutter/material.dart';
import 'screens/home_map_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BalalaApp());
}

class BalalaApp extends StatelessWidget {
  const BalalaApp({super.key});

  static const Color balalaYellow = Color(0xFFFFC107);
  static const Color balalaAmber = Color(0xFFFFB300);
  static const Color balalaDark = Color(0xFF1E293B);
  static const Color balalaBg = Color(0xFFFFFDF5);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Balala: Languages to the Top',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: balalaBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: balalaYellow,
          primary: balalaAmber,
          secondary: balalaDark,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const HomeMapScreen(),
    );
  }
}
