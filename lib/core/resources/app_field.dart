import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';


class AppField extends StatelessWidget {
  const AppField({
    super.key, required this.hintText, required this.endIcon, this.obsecureText=false,

  });
final String hintText;
final Widget endIcon;
final bool obsecureText;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecureText,
      decoration:InputDecoration(
        fillColor: Color(0xffF3F3F3),
          contentPadding: EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 10
          ),
          hintText: hintText,
          hintStyle: GoogleFonts.aBeeZee(
            color: Color(0xffAC8E71),
          ),
          filled: true,
          suffixIcon:endIcon,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent)
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColor.myColor)
          )
      ) ,
    );
  }
}