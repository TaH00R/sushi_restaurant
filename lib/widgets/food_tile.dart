import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_restaurant/models/food.dart';

class FoodTile extends StatefulWidget {
  final Food food;
  final VoidCallback? onTap;
  const FoodTile({super.key, required this.food, this.onTap});

  @override
  State<FoodTile> createState() => _FoodTileState();
}

class _FoodTileState extends State<FoodTile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 25),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(widget.food.imagePath, height: 140,),
            Text(widget.food.name, style: GoogleFonts.dmSerifDisplay(fontWeight: FontWeight.bold, fontSize: 20),),
            SizedBox(
              width:160,
              child: Row(
                children: [
                Text('\$${widget.food.price}', style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[700]
                ),),
                const Spacer(),
                Icon(Icons.star, color: Colors.yellow[700], size: 16,),
                Text(widget.food.rating, style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey[700]
                ),),
              ],),
            )
          ],
        ),
      ),
    );
  }
}