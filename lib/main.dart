import 'package:flutter/material.dart';
import 'login_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LoginForm(
          onLogin: (email, password) {
            // Simulasi proses login
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Login berhasil: $email')),
            );
          },
        ),
      ),
    );
  }
}