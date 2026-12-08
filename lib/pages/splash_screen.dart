import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            color: Colors.black,
            height: 200,
            width: 200,
            child: Image.asset('assets/images/logo.png'),
          ),
        ],
      ),
    );
  }
}
