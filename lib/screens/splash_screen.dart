import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scale;

  @override void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..forward();
    _scale = CurvedAnimation(parent: _c, curve: Curves.easeOutBack);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<AuthProvider>().load();
      await context.read<ProfileProvider>().load();
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted) return;
      final auth = context.read<AuthProvider>();
      Navigator.pushReplacement(context, PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
          auth.isLoggedIn
              ? const HomeScreen()
              : const HomeScreen(),
          transitionsBuilder: (_, a, __, child) =>
              FadeTransition(opacity: a, child: child)));
    });
  }

  @override Widget build(BuildContext context) {
    final cs = Theme
        .of(context)
        .colorScheme;
    return Scaffold(body: Center(child: ScaleTransition(scale: _scale,
        child: Container(padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(color: cs.primaryContainer,
                borderRadius: BorderRadius.circular(28)),
            child: Icon(Icons.shopping_cart_rounded, size: 84,
                color: cs.onPrimaryContainer)))));
  }
}