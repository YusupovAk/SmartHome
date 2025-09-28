
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:myapp/dashboard_screen.dart'; // Yangi ekran
import 'device_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => DeviceProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkColorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1A1A2E),
      brightness: Brightness.dark,
      primary: const Color(0xFF4E4E91),
      background: const Color(0xFF1A1A2E),
      surface: const Color(0xFF242442),
    );

    final appTextTheme = TextTheme(
      displayLarge: GoogleFonts.poppins(fontSize: 57, fontWeight: FontWeight.bold, color: Colors.white),
      titleLarge: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
      titleMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white70),
      bodyLarge: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
      bodyMedium: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
    );

    final darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: darkColorScheme.background,
      colorScheme: darkColorScheme,
      textTheme: appTextTheme,
      iconTheme: const IconThemeData(color: Colors.white70),
      // TV uchun maxsus sozlamalar
      focusColor: Colors.amber,
      splashFactory: InkRipple.splashFactory,
    );

    return MaterialApp(
      title: 'Smart Home Dashboard',
      theme: darkTheme, // Faqat to'q mavzu ishlatiladi
      darkTheme: darkTheme,
      themeMode: ThemeMode.dark, // To'q mavzuni majburiy qilish
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
