import 'package:flutter/material.dart';

class Coffee {
  final int id;
  final String name;
  final String type;
  final double price;
  final double rating;
  final int ratingCount;
  final AssetImage image;

  Coffee({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.image,
  });
}

List<Coffee> coffees = [
  Coffee(
    id: 1,
    name: "Cappuccino",
    type: "with Oat Milk",
    price: 4.20,
    rating: 4.2,
    ratingCount: 5753,
    image: const AssetImage("assets/images/p1.jpeg"),
  ),
  Coffee(
    id: 2,
    name: "Espresso",
    type: "with Chocolate",
    price: 5.10,
    rating: 4.5,
    ratingCount: 3343,
    image: const AssetImage("assets/images/p2.jpeg"),
  ),
  Coffee(
    id: 3,
    name: "Red Eye",
    type: "with White Milk",
    price: 2.86,
    rating: 4.1,
    ratingCount: 4653,
    image: const AssetImage("assets/images/p3.jpeg"),
  ),
  Coffee(
    id: 4,
    name: "Black Eye",
    type: "with Oat Milk",
    price: 7.56,
    rating: 4.0,
    ratingCount: 1490,
    image: const AssetImage("assets/images/p4.jpeg"),
  ),
  Coffee(
    id: 5,
    name: "Americano",
    type: "with Chocolate",
    price: 1.14,
    rating: 2.2,
    ratingCount: 4353,
    image: const AssetImage("assets/images/p6.jpeg"),
  ),
  Coffee(
    id: 6,
    name: "Long Black",
    type: "with White Milk",
    price: 6.72,
    rating: 3.2,
    ratingCount: 6333,
    image: const AssetImage("assets/images/s2.jpeg"),
  ),
];
