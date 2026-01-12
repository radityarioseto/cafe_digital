import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'login_page.dart';
import 'menu_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      final box = Hive.box('userBox');
      bool isLogin = box.get('isLogin', defaultValue: false);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => isLogin ? const MenuPage() : LoginPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade200,
      body: Center(
        child: Text(
          "Cafe Radit ☕",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}
