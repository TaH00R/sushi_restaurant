import 'package:flutter/material.dart';
import 'package:sushi_restaurant/models/food.dart';

class Shop extends ChangeNotifier{

final List<Food> _menuItems = [
  Food(name: "Futomaki", price: "5.99", imagePath: "assets/images/futomaki.png", rating: "4.5", description: "Thick sushi rolls filled with a colorful mix of fresh vegetables, rice, and seafood, wrapped in crisp seaweed for a satisfying bite."),
  Food(name: "Onigiri", price: "3.99", imagePath: "assets/images/onigiri.png", rating: "4.0", description: "Traditional Japanese rice balls, often filled with savory ingredients like pickled plum, salmon, or tuna mayo, and wrapped in a sheet of nori seaweed."),
  Food(name: "Salmon Eggs", price: "6.99", imagePath: "assets/images/salmon_eggs.png", rating: "4.8", description: "Delicate salmon roe, known as ikura, served atop a bed of sushi rice or as a garnish, bursting with a rich, briny flavor and a delightful pop in every bite."),
  Food(name: "Tuna", price: "7.99", imagePath: "assets/images/tuna.png", rating: "4.6", description: "Fresh slices of premium tuna, perfect for sashimi or sushi, known for its vibrant color and melt-in-your-mouth texture that sushi enthusiasts adore."),
];
 List <Food> _cart = [];

List <Food> get menuItems => _menuItems;
List <Food> get cart => _cart;

void addToCart(Food foodItem, int quantity){
  for(int i = 0; i < quantity; i++){
    _cart.add(foodItem);
    notifyListeners();
  }
}

void removeFromCart(Food food){
  _cart.remove(food);
  notifyListeners();
}

String _query = '';

void updateQuery(String newQuery){
  _query = newQuery.trim();
  notifyListeners();
}

List<Food> get filteredMenuItems{
  if(_query.isEmpty){
    return _menuItems;
  } else {
    return _menuItems.where((item) => item.name.toLowerCase().contains(_query.toLowerCase())).toList();
  }
}

}
