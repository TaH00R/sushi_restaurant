import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_restaurant/themes/colors.dart';
import 'package:sushi_restaurant/widgets/button_icon.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('SUSHI MAN',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 28,
                color: Colors.white
              )),
              const SizedBox(height: 25,),
              Padding(
                padding: const EdgeInsets.all(50),
                child: Image.asset("assets/images/nigiri.png"),
              ),
                 const SizedBox(height: 25,),
                 Text('THE TASTE OF JAPANESE FOOD',
                 style: GoogleFonts.dmSerifDisplay(
                  fontSize: 50, color: Colors.white
                 ),),
                 const SizedBox(height: 10,),
                 Text('Feel the taste of the most popular Japanese food anytime and anywhere!',
                 style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[200],
                 ),),
                 const SizedBox(height: 15,),
                 ButtonIcon(
                   text: 'GET STARTED',
                   onPressed: () => Navigator.pushNamed(context, '/menupage'),
                 )
            ],
          ),
        ),
      )
    );
  }
}