import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/features/signup/signup_page.dart';

import '../login/login_page.dart';

class WelcomingPage extends StatelessWidget {
  const WelcomingPage({super.key, });

  @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 88, left: 23,right: 23 ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset("assets/Images/Illustration.png",
            width: 298,
              height: 355,
            ),
            SizedBox(height: 10),
            Text("Welcome to our app",
            style: GoogleFonts.aBeeZee(
              color: textColor,
              fontSize: 20
            ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text("Shop online and get groceries\ndelivered from stores to your home\n in as fast as 1 hour .",
              style: GoogleFonts.aBeeZee(
                  color: textColor,
                  fontSize: 16
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height:30 ),
            ElevatedButton(
                onPressed: ()
                {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                    return SignupPage();
                  },));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: myColor,
                  fixedSize: Size(double.infinity,50 )
                )
                ,child: Text("Sign up",
                style: GoogleFonts.aBeeZee(
                  color: Colors.white
                ),
                )),
            SizedBox(height: 10),

            ElevatedButton(onPressed: ()
            {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
               return LoginPage();
              },));
            },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                    fixedSize: Size(double.infinity, 50),
                    side: BorderSide(
                    color: myColor
                  )
                ),
                child: Text("Sign in",
                style: GoogleFonts.aBeeZee(
                  color: myColor
                ),
                ))
          ],
        ),
      ),
    );
  }
}
