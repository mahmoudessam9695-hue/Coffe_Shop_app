import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(String)? onChanged;

  const SearchBarWidget({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        onChanged: onChanged,
        cursorColor: Colors.white70, // لون المؤشر
        style: const TextStyle(
          color: Colors.white70, // لون الكلام اللي بتكتبه
        ),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.coffee, color: Colors.white.withOpacity(.3)),
          hintText: "Find Your Coffee...",
          hintStyle: TextStyle(color: Colors.white.withOpacity(.3)),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
