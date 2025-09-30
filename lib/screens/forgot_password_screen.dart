import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtl = TextEditingController();

  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Forgot Password')),
        body: Padding(padding: const EdgeInsets.all(24),
            child: Form(key: _formKey,
                child: Column(children: [
                  TextFormField(controller: _emailCtl,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter email'
                          : null),
                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Password reset link sent (mock).')));
                      Navigator.pop(context);
                    }
                  }, child: const Text('Send reset link'))
                ]))));
  }
}