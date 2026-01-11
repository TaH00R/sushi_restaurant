import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/models/food.dart';
import 'package:sushi_restaurant/models/menu_items.dart';
import 'package:sushi_restaurant/themes/colors.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    
    void removeFromCart(Food food, BuildContext context){
       final shop = context.read<Shop>();
       shop.removeFromCart(food);
    }
    
    return Consumer<Shop>(
      builder: (context, value, child) =>Scaffold(
        appBar: AppBar(
          title: Text('MY CART', style: GoogleFonts.merriweather(
            color: Colors.white
          ),),
          leading: BackButton(color: Colors.white,),
          centerTitle: true,
          backgroundColor: backgroundColor,),
      
          body: ListView.builder(
            itemCount: value.cart.length,
            itemBuilder: (context,index){
            final Food food = value.cart[index];

            final String foodName = food.name;
            final String foodPrice = food.price;

            return Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black),
                    color: Colors.brown[50]
                  ),
                  child: ListTile(
                    leading: Image.asset(food.imagePath, width: 50, height: 50,),
                    title: Text(foodName),
                    subtitle: Text("\$$foodPrice"),
                  
                    trailing: IconButton(onPressed: () => removeFromCart(food, context)
                    , icon: Icon(Icons.delete, color: Colors.red,)),
                  ),
                ),
              ],
            );
          }),
      ),
    );
  }
}