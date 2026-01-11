import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/models/food.dart';
import 'package:sushi_restaurant/models/menu_items.dart';
import 'package:sushi_restaurant/pages/food_details_page.dart';
import 'package:sushi_restaurant/widgets/food_tile.dart';
import 'package:sushi_restaurant/widgets/offer_bar.dart';
import 'package:sushi_restaurant/widgets/popular_now.dart';
import 'package:sushi_restaurant/widgets/search_field.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  void navigateToFoodDetails(
      BuildContext context, Food food) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailsPage(
          food: food,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<Shop>();
    final foodMenu = shop.filteredMenuItems;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        actions: [
          IconButton(onPressed: (){
            Navigator.pushNamed(context, '/cartpage');
          }, icon: Icon(Icons.shopping_cart, color: Colors.black,))
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Icon(Icons.menu, color: Colors.grey[900]),
        title: Text(
          'T O K Y O',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: Colors.grey[900],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OfferBar(),
          const SizedBox(height: 25),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: SearchField(),
          ),

          const SizedBox(height: 25),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              "Food Menu",
              style: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: foodMenu.length,
              itemBuilder: (context, index) {
                return FoodTile(
                  food: foodMenu[index],
                  onTap: () =>
                      navigateToFoodDetails(context, foodMenu[index]),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              "Popular Now",
              style: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),

          const SizedBox(height: 5),

          PopularNow(),
        ],
      ),
    );
  }
}
