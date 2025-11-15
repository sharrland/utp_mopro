import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Halaman Login Akun",
          style: TextStyle(fontSize: 22, color: Colors.grey[600]),
        ),
      ),
    );
  }
}
