import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:testfluter/core/resources/app_colors.dart';
import 'package:testfluter/features/widgets/cart_items.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key, });


  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  List<String> items=["Red Apple","Avocado Bowl","Salmon"];
  List<String> prices=[r"$4.99",r"$24",r"$50"];
  List<String> images=[
   "assets/Images/purepng 1.png",
   "assets/Images/Avocado-PNG-Clipart 1.png",
   "assets/Images/585d3c30cb11b227491c335d 1.png",
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        centerTitle: true,
        title: Text("Cart",
        style: GoogleFonts.aBeeZee(
          color:AppColor.myColor ,
          fontWeight: FontWeight.w700,
          fontSize: 24

        ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
            children:[
              Expanded(
                child: ListView.builder(
                    itemCount: items.length,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemBuilder:(context,index){
                      return Dismissible(
                        key: ValueKey(items[index]),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.only(right: 20),
                          color: Colors.red,
                          child:
                          Icon(Icons.delete_rounded,
                          color: Colors.white,
                            size: 25,
                          ),
                        ),
                        onDismissed: (dismissDirection) {
                          setState(() {
                            items.removeAt(index);
                            prices.removeAt(index);
                            images.removeAt(index);

                          });

                        },
                        child: CartItems(
                          itemName: items[index],
                          itemPrice: prices[index],
                          itemImage: images[index]
                        ),
                      );

                    } ),
              ),
              ElevatedButton(onPressed: (){},
                  style:ElevatedButton.styleFrom(
                    backgroundColor: AppColor.myColor,
                  ),

                  child: Text("CheckOut",
              style: GoogleFonts.aBeeZee(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18
              ),
              ))
        ],),
      ),


    );
  }
}
