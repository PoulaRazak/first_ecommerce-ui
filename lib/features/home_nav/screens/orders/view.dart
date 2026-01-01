import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/features/widgets/order_items.dart';

class OrderPage extends StatefulWidget {
   OrderPage({super.key, });

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  List<String> prices=[r"$900",r"$450",r"$281"];

  List<String> orderNumber=[r"#345",r"#346",r"#347"];

  List<bool> isGreen=[true,false,true];

  List<String> date=["1Jun" , "2Jun" , "3Jun"];

  List<String> status=[r"in Roud","delivered","Pinned"];

   @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
              dividerColor: Colors.grey.shade300,
              indicatorColor: myColor,
              indicatorWeight: 4,
              indicatorSize: TabBarIndicatorSize.label,
              labelStyle: GoogleFonts.aBeeZee(
                  color: myColor,
                  fontSize: 16
              ),
              unselectedLabelStyle: GoogleFonts.aBeeZee(
                  color: textColor,
                  fontSize: 16
              ),
              tabs:[
                Tab(text:"Ongoing"),
                Tab(text:"History"),
              ]),
          leading: SizedBox.shrink(),
          centerTitle: true,
          title: Text("Orders",
            style: GoogleFonts.aBeeZee(
                color: myColor,
                fontWeight: FontWeight.w700,
                fontSize: 24
            ),
          ),
        ),
        body:
        TabBarView(
            children: [
          ListView.builder(
            itemCount: 3,
              itemBuilder:(context, index){
                return OrderItem(
                    orderNumber: orderNumber[index],
                    orderDate: date[index],
                    orderPrice: prices[index],
                    isGreen: isGreen[index],
                    orderStatus: status[index]);
              }),
          ListView.builder(
            itemCount: 3,
              itemBuilder:(context, index){
                return OrderItem(
                    orderNumber: orderNumber[index],
                    orderDate: date[index],
                    orderPrice: prices[index],
                    isGreen: isGreen[index],
                    orderStatus: status[index]);
              }),


        ]),


      ),
    );
  }
}
