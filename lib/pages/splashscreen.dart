import 'dart:async';

import 'package:dars_7_info/pages/home_page.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), () {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomePage()), (Route<dynamic> route) => false, );
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Image.asset("assets/image.png", fit: BoxFit.cover, width: double.infinity, height: double.infinity,),
    );
  }
}