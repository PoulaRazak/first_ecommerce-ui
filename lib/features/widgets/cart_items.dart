import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/resources/app_colors.dart';
import 'counter.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key,
    required this.itemName,
    required this.itemPrice,
    required this.itemImage,});

  final String itemName;
  final String itemPrice;
  final String itemImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Image.asset(itemImage,
            width: 64,
            height: 64,
          ),
          title: Text(itemName,
            style: GoogleFonts.aBeeZee(
                color: AppColor.textColor,
                fontSize: 18,
                fontWeight: FontWeight.w700
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Counter(),
                SizedBox(width: 55),
                Text(itemPrice,
                  style: GoogleFonts.aBeeZee(
                    color: AppColor.textColor,
                    fontSize: 18,
                  ),
                ),
                SizedBox(width: 4),
                Text(r"kg",
                  style: GoogleFonts.aBeeZee(
                    color: AppColor.textColor,
                    fontSize: 12,
                  ),
                )
              ],
            ),
          ),
        ),
        Divider(color: Colors.grey.shade200,),
      ],
    );
  }
}


