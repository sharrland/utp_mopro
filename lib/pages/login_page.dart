import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  Widget greyBox({
    required double w,
    required double h,
    required Widget child,
  }) {
    return Container(
      width: w,
      height: h,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  Widget whiteSmallBox(double w, double h) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget whiteCircle() {
    return Container(
      width: 22,
      height: 22,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // Bar Pendek
              greyBox(w: 260, h: 50, child: const SizedBox()),
              const SizedBox(height: 26),

              // Bar Panjang
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/register'),
                child: greyBox(w: 500, h: 32, child: const SizedBox()),
              ),
              const SizedBox(height: 50),

              greyBox(
                w: 1150,
                h: 70,
                child: Align(
                  alignment: const Alignment(-1, -0.3),
                  child: whiteSmallBox(150, 20),
                ),
              ),
              const SizedBox(height: 35),

              greyBox(
                w: 1150,
                h: 70,
                child: Align(
                  alignment: const Alignment(-1, -0.3),
                  child: whiteSmallBox(150, 20),
                ),
              ),
              const SizedBox(height: 50),

              // Tombol Login
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/home');
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Berhasil login'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: greyBox(
                      w: 200,
                      h: 55,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          whiteSmallBox(120, 30),
                          const SizedBox(width: 10),
                          whiteCircle(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
