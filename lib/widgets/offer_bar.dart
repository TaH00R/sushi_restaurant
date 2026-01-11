import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_restaurant/themes/colors.dart';
import 'package:sushi_restaurant/widgets/button_icon.dart';

class OfferBar extends StatelessWidget {
  const OfferBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20)
      ),
      padding: EdgeInsets.all(25),
      margin: EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Text("Get 32% Promo", style: GoogleFonts.dmSerifDisplay(
                color: Colors.white,
                fontSize: 24
              ),
              ),
              SizedBox(height: 25,),
              ButtonIcon(text: "REDEEM", onPressed: (){})
            ],
          ),
          SizedBox(width: 20,),
          Image.asset('assets/images/sushi.png', height: 100,)
        ],
      ),
    );
  }
}