import 'package:flutter/material.dart';
import 'package:utp_mopro/pages/setting_page.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.only(top: 22, left: 16, right: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleLeft(context),     
              _topBar(),
              _circleRight(context),    
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // BAR 1
              _midBar(),
              const SizedBox(height: 8),
              _divider(),

              const SizedBox(height: 16),

              // BAR 2
              _midBar(),
              const SizedBox(height: 8),
              _divider(),

              const SizedBox(height: 16),

              // BAR 3
              _midBar(),
              const SizedBox(height: 8),
              _divider(),
            ],
          ),
        ),
      ),
    );
  }

// Appbar 
  // Lingkaran kiri
  Widget _circleLeft(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingPage()),
        );
      },
      child: _circleShape(),
    );
  }

  // Lingkaran kanan 
  Widget _circleRight(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const SettingPage()),
          (route) => true, // tetap di-stack, hanya mengikuti pola konsep
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Password berhasil diubah"),
            duration: Duration(seconds: 2),
          ),
        );
      },
      child: _circleShape(),
    );
  }


  // Bentuk lingkaran abu-abu
  Widget _circleShape() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey[350],
        shape: BoxShape.circle,
      ),
    );
  }

  // Bar tengah AppBar
  Widget _topBar() {
    return Container(
      width: 150,
      height: 22,
      decoration: BoxDecoration(
        color: Colors.grey[350],
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  // Bar input (pendek)
  Widget _midBar() {
    return Container(
      width: 200,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  // Garis pemisah abu-abu panjang
  Widget _divider() {
    return Container(
      width: double.infinity,
      height: 1.2,
      color: Colors.grey[300],
    );
  }
}
