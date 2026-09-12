import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'screens/auth_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/store_shell.dart';
import 'state/shop_state.dart';

class ShopPlusApp extends StatelessWidget {
  const ShopPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShopState>(
      builder: (context, state, _) {
        final lightScheme = ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        );
        final darkScheme = ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.dark,
        );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ShopPlus',
          theme: _theme(lightScheme),
          darkTheme: _theme(darkScheme),
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: _homeFor(state),
        );
      },
    );
  }

  Widget _homeFor(ShopState state) {
    if (!state.isReady) return const SplashScreen();
    if (!state.isSignedIn) return const AuthScreen();
    return const StoreShell();
  }

  ThemeData _theme(ColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: GoogleFonts.interTextTheme(),
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: const AppBarTheme(centerTitle: false),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}
