import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'viewmodels/user_viewmodel.dart';
import 'views/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeViewModel()), // <-- Injected Theme Engine
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Consumer lazmi hai taake jab theme toggle ho toh MyApp rebuild ho
    return Consumer<ThemeViewModel>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Enterprise Flutter Task',
          themeMode: themeProvider.themeMode, // Controlled by ViewModel

          // ================= LIGHT PREMIUM THEME =================
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF8FAFC), // Slate 50 (Very soft white)
            primaryColor: const Color(0xFF6366F1), // Modern Indigo
            cardColor: Colors.white.withOpacity(0.85),
            dividerColor: Colors.grey[200],
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Color(0xFF0F172A)), // Slate 900
              bodyMedium: TextStyle(color: Color(0xFF475569)), // Slate 600
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6366F1),
              brightness: Brightness.light,
            ),
          ),

          // ================= DARK AMBIENT THEME =================
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF090D16), // Deep Pitch Slate
            primaryColor: const Color(0xFF818CF8), // Soft Indigo Glow
            cardColor: const Color(0xFF1E293B).withOpacity(0.7), // Translucent Slate
            dividerColor: const Color(0xFF334155),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Color(0xFFF8FAFC)), // Slate 50
              bodyMedium: TextStyle(color: Color(0xFF94A3B8)), // Slate 400
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF818CF8),
              brightness: Brightness.dark,
            ),
          ),

          home: const HomeScreen(),
        );
      },
    );
  }
}