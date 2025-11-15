import 'package:flutter/material.dart';

class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Halaman Edit Akun",
          style: TextStyle(fontSize: 22, color: Colors.grey[600]),
        ),
      ),
    );
  }
}
