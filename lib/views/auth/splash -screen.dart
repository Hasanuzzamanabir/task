import 'dart:async';

import 'package:calmira_health/views/auth/login_view.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds:2),(){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen(),));});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xFFE5F6FF) ,
      body: Center(child:
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [  Image.asset('assets/icons/L.png'),
        Text('Medicare',style: TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.w600,
          color: Color(0xFF0D63D7),
        ),
      )],
          )
    ),
    );
  }
}
