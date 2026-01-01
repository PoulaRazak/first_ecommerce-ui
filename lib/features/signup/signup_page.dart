import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/resources/app_field.dart';
import '../home_nav/screens/view.dart';
import '../widgets/custom_password_field.dart';


class SignupPage extends StatelessWidget {
  const SignupPage({super.key, });

  @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop(context);
          },
          child: Icon(Icons.arrow_back_ios,
          color: myColor,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text("Sign up",
          style: GoogleFonts.aBeeZee(
              fontSize: 20,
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
            crossAxisAlignment:CrossAxisAlignment.stretch ,
            children: [
              Image.asset("assets/Images/login.png",
              width:250,
                height:250,
              ),
          Text("Please enter your information to\ncreate an account.",
            style: GoogleFonts.aBeeZee(
              color: textColor,
            ),
          ),
              SizedBox(height: 17),
              AppField(hintText: 'Name', endIcon: SizedBox(height: 1,),),
              SizedBox(height: 12),
              AppField(hintText: 'Email', endIcon: SizedBox(height: 1,),),
              SizedBox(height: 12),
              CustomPassowrd(hintText: "Password",),
              SizedBox(height: 12),
              CustomPassowrd(hintText: "Confirm Password",),
              SizedBox(height: 29),
              ElevatedButton(
                onPressed:(){
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) {
                    return ViewScreens();
                  },));
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(double.infinity, 50),
                backgroundColor: myColor,

              ),child: Text("Sign up",
                style: GoogleFonts.aBeeZee(
                  color: Colors.white,
                    fontWeight: FontWeight.bold
                ),
                ),),

            ],
          ),
        ),
      )
      ,
    );
  }
}


