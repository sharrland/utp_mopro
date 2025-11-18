import 'package:flutter/material.dart';
import 'package:utp_mopro/pages/setting_page.dart';

class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 28.0, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Foto Profil
              Center(
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Bar 1
              Row(children: [_smallBar()]),
              const SizedBox(height: 8),
              _longBar(),

              const SizedBox(height: 16),

              // Bar 2
              Row(children: [_smallBar()]),
              const SizedBox(height: 8),
              _longBar(),

              const SizedBox(height: 16),

              // Bar 3
              Row(children: [_smallBar()]),
              const SizedBox(height: 8),
              _longBar(),

              const SizedBox(height: 32),

              // Bar Kecil
              Row(children: [_smallBar()]),
              const SizedBox(height: 8),

              _wideBar(),

              const Spacer(),

              // Tombol Save
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingPage(),
                    ),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profil berhasil diubah'),
                    ),
                  );
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                  ),
                  child: Center(
                    child: Container(
                      width: 120,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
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

  // Bar Kecil
  Widget _smallBar() {
    return Container(
      width: 60,
      height: 14,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  // Bar Panjang
  Widget _longBar() {
    return Container(
      width: double.infinity,
      height: 26,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  // Bar Lebar
  Widget _wideBar() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
