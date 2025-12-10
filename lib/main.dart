import 'package:flutter/material.dart';
import 'package:perpustakaan/helpers/user_info.dart';
import 'package:perpustakaan/ui/login_page.dart';
import 'package:perpustakaan/ui/buku_page.dart';
import 'package:perpustakaan/ui/splashscreeen_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget page = const Center(child: CircularProgressIndicator());

  @override
  void initState() {
    super.initState();
    isLogin();
  }

  void isLogin() async {
    var token = await UserInfo().getToken();
    if (token != null) {
      setState(() {
        page = const BukuPage();
      });
    } else {
      setState(() {
        page = const SplashScreenPage();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buku Perpus',
      debugShowCheckedModeBanner: false,
      home: page,
    );
  }
}
