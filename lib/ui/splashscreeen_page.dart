import 'dart:async';
import 'package:flutter/material.dart';
import 'package:perpustakaan/ui/login_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => SplashScreenPageState();
}

class SplashScreenPageState extends State<SplashScreenPage> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(
              image: AssetImage("assets/images/logo.jpg"),
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text(
              "Perpus",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontFamily: "EquilibriumSerif",
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    color: Colors.black54,
                    blurRadius: 4,
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Aplikasi Perpustakaan",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontFamily: "Grandson",
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    color: Colors.blue,
                    blurRadius: 2,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
