import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _mobileCtl = TextEditingController();
  final _userCtl = TextEditingController();
  final _passCtl = TextEditingController();
  final _confirmCtl = TextEditingController();

  @override Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(appBar: AppBar(title: const Text('Create account')),
        body: SingleChildScrollView(padding: const EdgeInsets.all(24),
            child: Form(key: _formKey,
                child: Column(children: [
                  TextFormField(controller: _nameCtl,
                      decoration: const InputDecoration(labelText: 'Full name'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter name'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _emailCtl,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter email'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _mobileCtl,
                      decoration: const InputDecoration(
                          labelText: 'Mobile number'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter mobile'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _userCtl,
                      decoration: const InputDecoration(labelText: 'Username'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter username'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _passCtl,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (v) =>
                      v == null || v.length < 6
                          ? 'Min 6 chars'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _confirmCtl,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: 'Confirm Password'),
                      validator: (v) =>
                      v != _passCtl.text
                          ? 'Passwords don\'t match'
                          : null),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                      onPressed: auth.isLoading ? null : () async {
                        if (_formKey.currentState!.validate()) {
                          final ok = await auth.signup(
                              username: _userCtl.text.trim(),
                              password: _passCtl.text.trim(),
                              email: _emailCtl.text.trim(),
                              name: _nameCtl.text.trim(),
                              phone: _mobileCtl.text.trim());
                          if (!mounted) return;
                          if (ok) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text(
                                    'Account created. Please sign in.')));
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text(
                                    'Sign up failed')));
                          }
                        }
                      },
                      icon: const Icon(Icons.person_add_alt_1),
                      label: auth.isLoading
                          ? const Text('Creating...')
                          : const Text('Create account'))
                ]))));
  }
}