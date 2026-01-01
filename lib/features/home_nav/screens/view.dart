import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testfluter/core/resources/app_colors.dart';
import 'package:testfluter/features/home_nav/screens/profile/profile_page.dart';

import 'carts/view.dart';
import 'categories/categories_page.dart';
import 'home/view.dart';
import 'orders/view.dart';




class ViewScreens extends StatefulWidget {
  const ViewScreens({super.key});

  @override
  State<ViewScreens> createState() => _ViewScreensState();
}

class _ViewScreensState extends State<ViewScreens> {
  int currentIndex=0;

  List<Widget> screens=[
    MainPage(),
    CategoriesPage(),
    CartPage(),
    OrderPage(),
    ProfilePage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar:  Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(25),topRight: Radius.circular(25)),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.30),
                blurRadius: 10,
                spreadRadius: 1,
                offset: Offset(0, 2),
              ),
            ],
          ),

          child:  BottomNavigationBar(
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedItemColor:AppColor.myColor ,
            unselectedItemColor:AppColor.textColor,

            currentIndex:currentIndex ,

            onTap: (int index) {
              setState(() {
                currentIndex=index;
              });
            },

            items: [
              BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/Vector.svg",
                  colorFilter: ColorFilter.mode(currentIndex==0?AppColor.myColor:AppColor.textColor,BlendMode.srcIn),
                  ),label: "Home"),
              BottomNavigationBarItem(
                  icon:SvgPicture.asset("assets/icons/search.svg",
                  colorFilter: ColorFilter.mode(currentIndex==1?AppColor.myColor:AppColor.textColor, BlendMode.srcIn),
                  ),label: "Explore"),
              BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/cart.svg",
                  colorFilter: ColorFilter.mode(currentIndex==2?AppColor.myColor:AppColor.textColor, BlendMode.srcIn),
                  ),label: "Cart"),
              BottomNavigationBarItem(
                  icon: Icon( Icons.playlist_add_check_circle_rounded,),label: "orders"),
              BottomNavigationBarItem(
                  icon:SvgPicture.asset("assets/icons/person.svg",
                  colorFilter: ColorFilter.mode(currentIndex==4?AppColor.myColor:AppColor.textColor, BlendMode.srcIn),
                  ),label: "ِAccount"),
            ],
          ),
        ),
            body: screens[currentIndex],
    );
  }
}
