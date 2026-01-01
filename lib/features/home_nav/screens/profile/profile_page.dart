import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/resources/app-switcher.dart';
import '../../../login/login_page.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key,});

  @override
  Widget build(BuildContext context) {
    final myColor=Color(0xffFF5E00);
    final textColor=Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: SizedBox.shrink(),
        title: Text("Profile",
        style: GoogleFonts.aBeeZee(
          color: myColor,
          fontWeight: FontWeight.w700
        ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top:35, right: 8, left: 8, bottom:8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.person,color: textColor,),
                SizedBox(width: 8),
                Text("Edit Profile",
                style: GoogleFonts.aBeeZee(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 15
                ),
                ),
                Spacer(flex: 1,),
                Icon(Icons.keyboard_arrow_right_sharp,color: textColor,)
              ],
            ),
            SizedBox(height: 33),
            Row(
              children: [
                Icon(Icons.key,color: textColor),
                SizedBox(width: 8),
                Text("Change Password",
                  style: GoogleFonts.aBeeZee(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 15
                  ),
                ),
                Spacer(flex: 1,),
                Icon(Icons.keyboard_arrow_right_sharp,color: textColor,)
              ],
            ),
            SizedBox(height: 33),
            Row(
              children: [
                Icon(Icons.credit_card,color: textColor),
                SizedBox(width: 8),
                Text("My Cards",
                  style: GoogleFonts.aBeeZee(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 15
                  ),
                ),
                Spacer(flex: 1,),
                Icon(Icons.keyboard_arrow_right_sharp,color: textColor,)
              ],
            ),
            SizedBox(height: 32),
            Text("App Settings",
            style: GoogleFonts.aBeeZee(
              color: myColor,
              fontWeight: FontWeight.w700,
              fontSize: 20
            ),
            ),
            SizedBox(height: 32),
            Row(
              children: [
                Icon(Icons.doorbell_rounded,color: textColor),
                SizedBox(width: 8),
                Text("Notifications",
                  style: GoogleFonts.aBeeZee(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18
                  ),
                ),
                Spacer(flex: 1,),
                Switcher()
              ],
            ),
            SizedBox(height: 32),
            Row(
              children: [
                Icon(Icons.g_translate,color: textColor),
                SizedBox(width: 8),
                Text("Language",
                  style: GoogleFonts.aBeeZee(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18
                  ),
                ),
                Spacer(flex: 1,),
                Text("English",
                style: GoogleFonts.aBeeZee(
                  color: textColor,
                ),
                ),
                SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_right_sharp,color: textColor,)
              ],
            ),
            SizedBox(height: 32),
            Row(
              children: [
                Icon(Icons.login_outlined,color: textColor, ),
                SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return LoginPage();
                    },));
                  },
                  child: Text("Logout",
                    style: GoogleFonts.aBeeZee(
                        color: textColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 18
                    ),
                  ),
                )
              ],
            ),



          ],
        ),
      ),
    );
  }
}

