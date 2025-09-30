import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';
import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _email;
  late TextEditingController _mobile;
  late TextEditingController _address;
  String _gender = 'Other';

  @override void initState() {
    super.initState();
    final p = context
        .read<ProfileProvider>()
        .profile;
    _name = TextEditingController(text: p.name);
    _email = TextEditingController(text: p.email);
    _mobile = TextEditingController(text: p.mobile);
    _address = TextEditingController(text: p.address);
    _gender = p.gender;
  }

  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Profile')),
        body: SingleChildScrollView(padding: const EdgeInsets.all(16),
            child: Form(key: _formKey,
                child: Column(children: [
                  const CircleAvatar(
                      radius: 36, child: Icon(Icons.person, size: 36)),
                  const SizedBox(height: 16),
                  TextFormField(controller: _name,
                      decoration: const InputDecoration(labelText: 'Full name'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter name'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _email,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter email'
                          : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _mobile,
                      decoration: const InputDecoration(
                          labelText: 'Mobile number'),
                      validator: (v) =>
                      v == null || v.isEmpty
                          ? 'Enter mobile'
                          : null),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(value: _gender,
                      items: const ['Male', 'Female', 'Other'].map((g) =>
                          DropdownMenuItem(value: g, child: Text(g))).toList(),
                      onChanged: (v) => setState(() => _gender = v ?? 'Other'),
                      decoration: const InputDecoration(labelText: 'Gender')),
                  const SizedBox(height: 12),
                  TextFormField(controller: _address,
                      decoration: const InputDecoration(labelText: 'Address'),
                      maxLines: 2),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final d = UserProfile(name: _name.text.trim(),
                          email: _email.text.trim(),
                          mobile: _mobile.text.trim(),
                          gender: _gender,
                          address: _address.text.trim());
                      await context.read<ProfileProvider>().save(d);
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profile saved')));
                    }
                  },
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save'))
                ]))));
  }
}