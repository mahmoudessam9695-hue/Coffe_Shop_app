import 'package:flutter/material.dart';

class Coffee {
  final String name;
  final String type;
  final double price;
  final double rating;
  final String ratingCount;
  final AssetImage image;

  const Coffee({
    required this.name,
    required this.type,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.image,
  });
}
