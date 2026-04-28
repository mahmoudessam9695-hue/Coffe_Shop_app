import 'package:coffe_shop/model/model_coffee.dart';
import 'package:flutter/material.dart';
// 👈 الأفضل تفصل الـ model في ملف لوحده

final List<Coffee> coffees = [
  Coffee(
    name: "Cappuccino",
    type: "with Oat Milk",
    price: 4.20,
    rating: 4.2,
    ratingCount: "(5.753)",
    image: const AssetImage("assets/images/s2.jpeg"),
  ),
  Coffee(
    name: "Espresso",
    type: "with Chocolate",
    price: 5.10,
    rating: 4.5,
    ratingCount: "(3.343)",
    image: const AssetImage("assets/images/s4.jpeg"),
  ),
];
