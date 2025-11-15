import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Halaman Ubah Password",
          style: TextStyle(fontSize: 22, color: Colors.grey[600]),
        ),
      ),
    );
  }
}
