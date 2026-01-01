import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';
import 'package:testfluter/core/resources/app_images.dart';
class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key, required this.categoryItem, required this.categoryImage, required this.categoryColor,
  });
 final String categoryItem;
 final String categoryImage;
 final int categoryColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CircleAvatar(
            backgroundColor: Color(categoryColor),
            radius: 50,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Image.asset(categoryImage,
                width: 69,
                height: 86,
              ),
            ),
          ),
          Text(categoryItem,
          style: GoogleFonts.aBeeZee(
            color: AppColor.textColor
          ),
          )      ],
      ),
    );
  }
}
