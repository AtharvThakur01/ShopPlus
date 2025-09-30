import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userCtl = TextEditingController(text: 'mor_2314');
  final _passCtl = TextEditingController(text: '83r5^_');

  @override Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final cs = Theme
        .of(context)
        .colorScheme;
    return Scaffold(body: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420),
            child: Card(child: Padding(padding: const EdgeInsets.all(24),
                child: Form(key: _formKey,
                    child: Column(mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(children: [
                            Icon(Icons.shopping_bag, color: cs.primary),
                            const SizedBox(width: 8),
                            Text('ShopPlus', style: Theme
                                .of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold))
                          ]),
                          const SizedBox(height: 16),
                          const Text('Sign in to continue'),
                          const SizedBox(height: 16),
                          TextFormField(controller: _userCtl,
                              decoration: const InputDecoration(
                                  labelText: 'Username / Email'),
                              validator: (v) =>
                              (v == null || v.isEmpty)
                                  ? 'Enter username'
                                  : null),
                          const SizedBox(height: 12),
                          TextFormField(controller: _passCtl,
                              obscureText: true,
                              decoration: const InputDecoration(
                                  labelText: 'Password'),
                              validator: (v) =>
                              (v == null || v.isEmpty)
                                  ? 'Enter password'
                                  : null),
                          const SizedBox(height: 16),
                          Align(alignment: Alignment.centerRight,
                              child: TextButton(onPressed: () =>
                                  Navigator.push(
                                  context, MaterialPageRoute(builder: (
                                  _) => const ForgotPasswordScreen())),
                                  child: const Text('Forgot password?'))),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                              onPressed: auth.isLoading ? null : () async {
                                if (_formKey.currentState!.validate()) {
                                  final ok = await auth.login(
                                      _userCtl.text.trim(),
                                      _passCtl.text.trim());
                                  if (!mounted) return;
                                  if (ok) {
                                    Navigator.pushReplacement(context,
                                        MaterialPageRoute(builder: (
                                            _) => const HomeScreen()));
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text('Login failed')));
                                  }
                                }
                              },
                              icon: const Icon(Icons.login),
                              label: auth.isLoading ? const Text(
                                  'Signing in...') : const Text('Sign In')),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(onPressed: () =>
                              Navigator.push(context, MaterialPageRoute(
                                  builder: (_) => const SignupScreen())),
                              icon: const Icon(Icons.person_add_alt_1),
                              label: const Text('Create an account'))
                        ]))))))));
  }
}