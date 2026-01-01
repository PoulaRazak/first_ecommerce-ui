import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';

import '../../../../core/resources/app_images.dart';
import '../../../widgets/category_item.dart';


class CategoriesPage extends StatelessWidget {
 const  CategoriesPage({super.key, this.showBackBtn=false, });
 final bool showBackBtn;

  @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: showBackBtn?BackButton(color: AppColor.myColor,):SizedBox.shrink(),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text("Categories",
        style: GoogleFonts.aBeeZee(
          color: myColor,
          fontWeight: FontWeight.w700,
          fontSize: 24
        ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10
                  ),
                  filled: true,
                  hintText: "Search",
                  hintStyle: GoogleFonts.aBeeZee(
                    color: Color(0xffAC8E71),
                  ),
                  prefixIcon: Icon(Icons.search,color: Color(0xffAC8E71),),
                enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
            ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: textColor)
              )
                )
              ),
              SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(top: 6),

              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xffFBC1BD),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Image.asset("assets/Images/fish.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFFE299),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Image.asset("assets/Images/Shrimp.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffD3E5C4),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Image.asset("assets/Images/Vector.png",
                        width: 43,
                        height: 67,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 40,top: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Fish",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("See Food",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Juice",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xffDAF2FC),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Image.asset("assets/Images/milk.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFFDEF6),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Image.asset("assets/Images/ice.png",
                        width: 43,
                        height: 67,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFECA97),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Image.asset("assets/Images/Group 7085.png",
                        width: 60,
                        height: 59,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 25,top: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(r"Egg & Milk",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Ice Cream",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Cake",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xffEDD0FF),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Image.asset("assets/Images/enab.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFFD9BA),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Image.asset("assets/Images/amaar.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFACCCC),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Image.asset("assets/Images/meat.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 40,top: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Fruits",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Vegtables",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Meat",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundColor: Color(0xffFBC1BD),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Image.asset("assets/Images/fish.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffFFE299),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Image.asset("assets/Images/Shrimp.png",
                        width: 69,
                        height: 86,
                      ),
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xffD3E5C4),
                    radius: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Image.asset("assets/Images/Vector.png",
                        width: 43,
                        height: 67,
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(right: 43, left: 42,top: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Fish",
                    style: GoogleFonts.aBeeZee(
                      color: textColor,
                    ),
                    ),
                    Text("Sea Food",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    ),
                    Text("Juice",
                      style: GoogleFonts.aBeeZee(
                        color: textColor,
                      ),
                    )
                  ],
                ),
              ),


            ],

          ),
        ),
      ),
    );
  }
}

