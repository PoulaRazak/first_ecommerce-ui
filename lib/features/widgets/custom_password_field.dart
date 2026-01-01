import 'package:flutter/material.dart';
import 'package:testfluter/core/resources/app_colors.dart';
import 'package:testfluter/core/resources/app_field.dart';

class CustomPassowrd extends StatefulWidget {
  const CustomPassowrd({super.key, required this.hintText});
  final String hintText;

  @override
  State<CustomPassowrd> createState() => _CustomPassowrdState();
}

class _CustomPassowrdState extends State<CustomPassowrd> {
  bool isHiden =true;


  @override
  Widget build(BuildContext context) {
    return AppField(hintText: widget.hintText,
      obsecureText: isHiden,
      endIcon: GestureDetector(
        onTap: () {
          setState(() {
            isHiden =! isHiden;
          });
        },
        child: isHiden?
        Icon(Icons.visibility_off,
        color: AppColor.myColor,
        )
            :Icon(Icons.remove_red_eye,
        color: AppColor.myColor,
        )
        ,
      ),
    );


  }
}
