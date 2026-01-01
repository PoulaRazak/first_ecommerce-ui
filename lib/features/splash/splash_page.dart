import 'package:flutter/material.dart';

import '../welcome/welcoming_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key, });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();

    Future.delayed(Duration(seconds:3)).then((value) {
      if(mounted) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder:
            (context) => WelcomingPage(),));
      }},);
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/Images/splash.png")
        ],
      ) ,
    );
  }
}
