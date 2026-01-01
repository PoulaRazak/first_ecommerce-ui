import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({super.key, required this.orderNumber, required this.orderDate, required this.orderPrice, required this.isGreen, required this.orderStatus});
  final String orderNumber;
  final String orderDate;
  final String orderPrice;
  final bool isGreen;
  final String orderStatus;

  @override
  Widget build(BuildContext context) {
    return   Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Color(0xffF37A20),
            radius: 24,
            child: Image.asset("assets/Images/shopping_basket_24px.png",
              width: 24,
              height: 24,
            ),
          ) ,
          title: Text("Order$orderNumber",
            style: GoogleFonts.aBeeZee(
              color:AppColor.myColor ,
                fontWeight: FontWeight.w700,
                fontSize: 18
            ),
          ),
          trailing: Text(orderPrice,
            style: GoogleFonts.aBeeZee(
                color: Color(0xffF37A20),
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
          subtitle: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(orderStatus,
                style: GoogleFonts.aBeeZee(
                  color: isGreen?Colors.green:Colors.red,
                  fontSize: 10,
                ),),
              Text(orderDate,
                style: GoogleFonts.aBeeZee(
                  color: Colors.grey,
                  fontSize: 10,
                ),
              )
            ],),
        ),
        Divider(color: Colors.grey.shade200,)
      ],
    );
  }
}
