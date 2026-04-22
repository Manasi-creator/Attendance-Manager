import 'package:flutter/material.dart';
import 'package:attendance_manager/config/configurations.dart';
import 'utils/utility.dart';

class RegisterPage extends StatefulWidget {
  final List<String> existingUsernames;
  const RegisterPage({super.key, required this.existingUsernames});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  void validate() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    String? error;
    if (username.isEmpty) {
      error = 'Username cannot be empty';
    } else if (widget.existingUsernames.contains(username)) {
      error = 'Username already exists';
    } else if (!Utility.validatePassword(password)) {
      error =
          'Password must have 1 lower, 1 upper, 1 digit, 1 symbol, length > 3';
    } else if (password != confirmPassword) {
      error = 'Passwords do not match';
    }

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    } else {
      // Add new user to credentials
      // ignore: avoid_classes_with_only_static_members
      Configurations.credentials.add({
        'userid': username,
        'password': password,
      });
      Configurations.saveCredentials();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration successful!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Username'),
              ),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                ),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: validate,
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
