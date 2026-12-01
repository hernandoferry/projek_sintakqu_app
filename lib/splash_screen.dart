import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: screenHeight * 1,
              width: 420,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Color(0xFF021D39),
                    Color(0xFF062C58),
                    Color(0xFF0E478A),
                  ],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(),

                    Image.asset(
                      "assets/images/icon_splashsc_new.png",
                      width: 330,
                      height: 330,
                    ),
                    Text(
                      'SintakQu',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Sistem Informasi Catatan Keuangan Keluarga Qu',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsetsGeometry.only(bottom: 14.0),
                      child: Text(
                        'Versi : 1.0.0',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
