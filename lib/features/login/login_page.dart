import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_field.dart';
import 'package:testfluter/features/signup/signup_page.dart';

import '../home_nav/screens/view.dart';
import '../widgets/custom_password_field.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key, });

  @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: SizedBox.shrink(),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text("Sign In",
        style: GoogleFonts.aBeeZee(
          fontWeight: FontWeight.w400,
          color: myColor
        ),
        ),
      ),
      body:
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset("assets/Images/login.png",
              height: 278,
                width: 278,
              ),
              SizedBox(height: 12),
              Text("Enter your Email and\npassword to access your account",
              style: GoogleFonts.aBeeZee(
                  color: textColor
              ),),
              SizedBox(height: 12),
              AppField(hintText: 'Email',
                endIcon: SizedBox(height: 0,),),
              SizedBox(height: 12),
              CustomPassowrd(hintText: 'Password',),
              SizedBox(height: 12),
              Text("Forget Password",
                textAlign: TextAlign.end,
                style: GoogleFonts.aBeeZee(
                    color: Color(0xffFF5E00),
                ),),
              SizedBox(height: 29),
              ElevatedButton(onPressed: (){
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) {
                  return ViewScreens();
                },));
              },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(double.infinity , 50),
                    backgroundColor: Color(0xffFF5E00)
                  ),
                  child: Text("Sign in",
                    style: GoogleFonts.aBeeZee(
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  )),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have account?",
                    // textAlign: TextAlign.center,
                    style: GoogleFonts.aBeeZee(
                      color: Color(0xff6D3805),
                    ),),
                  SizedBox(width:4),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SignupPage();
                    },));
                  },
                  child: Text("Sign Up",
                    style: GoogleFonts.aBeeZee(
                      color: Color(0xffFF5E00),
                    ),
                  ),
                )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
