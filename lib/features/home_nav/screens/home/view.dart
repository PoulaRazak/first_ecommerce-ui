import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';
import 'package:testfluter/core/resources/app_images.dart';

import '../../../widgets/category_item.dart';
import '../../../widgets/deals_items.dart';
import '../categories/categories_page.dart';



class MainPage extends StatelessWidget {
  MainPage({super.key});
  List<String> prices = [r"$ 4,99", r"$ 5,99", r"$ 4,72", r"$ 5,99"];
  List<String> titles = [
    "Red Apple",
    "Original Banana",
    "Red Apple",
    "Original Banana",
  ];
  List<String> counts = [
    r"1kg,priceg",
    r"2kg,priceg",
    r"3kg,priceg",
    r"4kg,priceg",
  ];
  List<String> images = [
    AppImages.AppleImage,
    AppImages.BananaImage,
    AppImages.AppleImage,
    AppImages.BananaImage,
  ];

  List<int> colors = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffDAF2FC];
  List<String> categories = [
    AppImages.EnabImage,
    AppImages.AmmarImage,
    AppImages.MeatImage,
    AppImages.MilkImage,
  ];
  List<String> names = ["Fruits", "vegtables", "Meat", "Milk"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset("assets/Images/complimentary-dish 1.png"),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
            child:   Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    "Categories",
                    style: GoogleFonts.aBeeZee(
                      color: AppColor.textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder:
                          (context) => CategoriesPage(showBackBtn: true),));
                    },
                    child: Text("See All",
                    style: GoogleFonts.aBeeZee(
                      color: AppColor.myColor,
                      fontSize: 14,
                    ),
                    ),
                  )
                ],
              )
              
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: names.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return CategoryItem(
                    categoryItem: names[index],
                    categoryImage: categories[index],
                    categoryColor: colors[index],
                  );
                },
              ),
            ),
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child:   Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular deals",
                      style: GoogleFonts.aBeeZee(
                        color: AppColor.textColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                      ),
                    ),
                    Text("See All",
                      style: GoogleFonts.aBeeZee(
                        color: AppColor.myColor,
                        fontSize: 14,
                      ),
                    )
                  ],
                )

            ),
            SizedBox(
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: titles.length,
                itemBuilder: (context, index) {
                  return DealsItems(
                    dealImage: images[index],
                    dealTitle: titles[index],
                    dealPrice: prices[index],
                    dealCount: counts[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
