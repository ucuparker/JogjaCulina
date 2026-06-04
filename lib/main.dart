import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const JogjaCulinaApp());
}

class JogjaCulinaApp extends StatelessWidget {
  const JogjaCulinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JogjaCulina', //
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE65100)), // Warna orange/brown sesuai desain
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFFAFAFA), elevation: 0),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}