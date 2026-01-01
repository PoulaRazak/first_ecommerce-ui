import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/resources/app_colors.dart';

class Counter extends StatefulWidget {
  const Counter({
    super.key,
  });


  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
   int counter=0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:BoxDecoration(
          color:Colors.grey.shade200,
          borderRadius: BorderRadius.all(Radius.circular(14))
      ) ,
      child: Row(
        spacing: 14,
        children: [
          Padding(
            padding: const EdgeInsets.all(2),
            child:GestureDetector(
              onTap: () {
                setState(() {
                  if (counter==0){
                    return;
                  }
                  counter--;

                });
              },
              child: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.white,
              child:
               Text("-",style: GoogleFonts.aBeeZee(
                    fontSize: 19,
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w900
                ),
                ),
              ),
            ),
          ),
          Text("$counter",
            style: GoogleFonts.aBeeZee(
                color: AppColor.textColor,
                fontSize: 16
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(2),
            child: GestureDetector(
             onTap: () {
           setState(() {
            counter++;
             });
               },
              child:CircleAvatar(
              radius: 14,
              backgroundColor: Colors.white,
              child:
               Text(r"+",
                  style: GoogleFonts.aBeeZee(
                      fontSize: 19,
                      color: AppColor.textColor,
                      fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}