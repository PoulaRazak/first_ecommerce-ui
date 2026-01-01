import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/resources/app_colors.dart';
import '../../core/resources/app_images.dart';

class DealsItems extends StatelessWidget {
  const DealsItems({super.key, required this.dealImage, required this.dealTitle, required this.dealPrice, required this.dealCount});

  final String dealImage;
  final String dealTitle;
  final String dealPrice;
  final String dealCount;

  @override
  Widget build(BuildContext context) {
    return   Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        width: 150,
        height: 190,
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  spreadRadius: 1
              )
            ],
            borderRadius: BorderRadius.circular(20),
            color: Colors.white
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(dealImage,
                  ),
                ),
              ),
              Text(dealTitle,
                style: GoogleFonts.aBeeZee(
                    color: AppColor.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700
                ),
              ),
              Text(dealCount,
                style: GoogleFonts.aBeeZee(
                    color: Colors.grey.shade600,
                    fontSize: 12
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(dealPrice,
                    style: GoogleFonts.aBeeZee(
                        color: AppColor.myColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w700
                    ),
                  ),
                  CircleAvatar(radius: 20,
                    backgroundColor: Color(0xff3AA14C),
                    child: Icon(Icons.add,color: Colors.white,),)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
