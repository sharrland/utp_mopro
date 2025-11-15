import 'package:flutter/material.dart';
import 'package:utp_mopro/pages/login_page.dart';
import 'user_page.dart';
import 'edit_account_page.dart';
import 'change_password_page.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ======== HEADER ========
              Row(
                children: [
                  // Bulat kecil kiri atas (klik ke UserPage)
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const UserPage()),
                      );
                    },
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD6D6D6),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Bar panjang di sampingnya
                  Container(
                    width: 120,
                    height: 25,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6D6D6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ======== Edit Akun ========
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bar pendek
                  Container(
                    height: 20,
                    width: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6D6D6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Bar panjang (Button Edit Akun)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const EditAccountPage()),
                      );
                    },
                    child: Container(
                      height: 25,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6D6D6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ======== Ubah Password ========
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bar pendek
                  Container(
                    height: 20,
                    width: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6D6D6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Bar panjang (button Ubah Password)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ChangePasswordPage()),
                      );
                    },
                    child: Container(
                      height: 25,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6D6D6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // ======== Bar Tengah ========
              Center(
                child: Container(
                  height: 25,
                  width: 180,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6D6D6),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),

              const Spacer(),

              // ======== Logout ========
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                      (route) => false, 
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Logout berhasil')),
                    );
                  },
                  child: Container(
                    height: 30,
                    width: 150,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6D6D6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
