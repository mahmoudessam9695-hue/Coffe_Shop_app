import 'package:coffe_shop/res/resorces_list.dart';
import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: coffees.length,
        itemBuilder: (_, i) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              coffees[i].name,
              style: TextStyle(color: Colors.white.withOpacity(.4)),
            ),
          );
        },
      ),
    );
  }
}
