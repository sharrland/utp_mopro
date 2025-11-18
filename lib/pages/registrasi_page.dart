import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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

  Widget greyCircle() {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // Buletan atas 
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/login'),
                child: greyCircle(),
              ),

              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    greyBox(w: 200, h: 50, child: const SizedBox()),
                    const SizedBox(height: 18),

                    // Bar panjang 
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/login'),
                      child: greyBox(w: 500, h: 32, child: const SizedBox()),
                    ),
                    const SizedBox(height: 50),

                    greyBox(
                      w: 1150,
                      h: 65,
                      child: Align(
                        alignment: const Alignment(-1, -0.3),
                        child: whiteSmallBox(150, 20),
                      ),
                    ),
                    const SizedBox(height: 22),

                    greyBox(
                      w: 1150,
                      h: 65,
                      child: Align(
                        alignment: const Alignment(-1, -0.3),
                        child: whiteSmallBox(150, 20),
                      ),
                    ),
                    const SizedBox(height: 22),

                    greyBox(
                      w: 1150,
                      h: 65,
                      child: Align(
                        alignment: const Alignment(-1, -0.3),
                        child: whiteSmallBox(150, 20),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Tombol Registrasi
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/home');

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registrasi berhasil'),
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
