import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PopularNow extends StatelessWidget {
  const PopularNow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius:  BorderRadius.circular(20)
      ),
      margin: const EdgeInsets.only(left: 25, right: 25, bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset("assets/images/salmon_eggs.png", height: 60,),
          const SizedBox(width: 15,),
          Column(
            children: [
            Text("Salmon Eggs", style: GoogleFonts.dmSerifDisplay(
              fontWeight: FontWeight.bold, fontSize: 20,
            ),),
            const SizedBox(height: 5,),
            Text("\$6.99", style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[700]
            ),
          ),
            ]),
            ],
          ),
          Icon(Icons.favorite, color: Colors.red[400],)
        ],
      ),
    );
  }
}