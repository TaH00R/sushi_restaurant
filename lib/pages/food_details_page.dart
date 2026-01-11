import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/models/food.dart';
import 'package:sushi_restaurant/models/menu_items.dart';
import 'package:sushi_restaurant/themes/colors.dart';
import 'package:sushi_restaurant/widgets/button_icon.dart';

class FoodDetailsPage extends StatefulWidget {
  final Food food;
  const FoodDetailsPage({super.key, required this.food});

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {

  int quantityCount = 0;

  void decrementQuantity(){
    setState(() {
      if(quantityCount > 0){
        quantityCount--;
      }
    });
  }

  void incrementQuantity(){
    setState(() {
      quantityCount++;
    });}

    void addToCart(){
      if(quantityCount>0){
        final shop = context.read<Shop>();
        shop.addToCart(widget.food, quantityCount);

        showDialog(context: context, 
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: const Text("Successfully Added to Cart!"),
          actions: [
            IconButton(onPressed: (){
              Navigator.pop(context);
              Navigator.pop(context);
            }, icon: Icon(Icons.done))
          ],
        ) );
      }
    }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(widget.food.name),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(child: ListView(
            children: [
              Image.asset(widget.food.imagePath, height: 200,),
              const SizedBox(height: 25,),
                
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal : 8.0),
                    child: Icon(Icons.star, color: Colors.yellow[700], size: 20,),
                  ),
                  const SizedBox(height: 5),
                  Text(widget.food.rating, style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 18, color: Colors.grey[700]
                  ),),
                ],
              ),
              const SizedBox(height: 15,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal : 8.0),
                child: Text(widget.food.name,
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 28
                ),),
              ),
              const SizedBox(height: 25,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal : 8.0),
                child: Text("Description", style: GoogleFonts.inter(
                  fontSize: 20, fontWeight: FontWeight.bold),),
              ),
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal : 8.0),
                child: Text(widget.food.description, style: GoogleFonts.inter(
                  fontSize: 16, color: Colors.grey[600]
                ),),
              ),
              const SizedBox(height: 25,),
            ],
          )),
      
          Container(
            color: backgroundColor,
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  Row(children: [
                    Text("\$${widget.food.price}", style: GoogleFonts.dmSerifDisplay(
                      fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white
                    ),),
                    const Spacer(),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: decrementQuantity, 
                      icon: Icon(Icons.remove_circle_outline, color: Colors.white, size: 30,)),
                      const SizedBox(width: 10,),
                      Text(quantityCount.toString(), style: GoogleFonts.inter(
                        fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold
                      ),),
                      const SizedBox(width: 10,),
                      IconButton(onPressed: incrementQuantity, 
                      icon: Icon(Icons.add_circle_outline, color: Colors.white, size: 30,)),
                    ],
                  )
                  ],),
                  const SizedBox(height: 15),
                  ButtonIcon(text: "Add to Cart", onPressed: addToCart)
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}