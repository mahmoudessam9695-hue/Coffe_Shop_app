import 'package:coffe_shop/res/resorces_list.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  final Coffee coffee;

  const DetailsPage({super.key, required this.coffee});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  String size = "S";

  // ✅ تحويل السعر مرة واحدة فقط
  double get basePrice => widget.coffee.price;
  // ✅ حساب السعر النهائي
  double get finalPrice {
    switch (size) {
      case "M":
        return basePrice + 1.5;
      case "L":
        return basePrice + 2.5;
      default:
        return basePrice;
    }
  }

  void orderNow() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Order placed for ${widget.coffee.name} ☕"),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget sizeButton(String label) {
    final isSelected = size == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          size = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.white.withOpacity(.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(label, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Image(image: widget.coffee.image, fit: BoxFit.cover),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.coffee.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.coffee.type,
                    style: TextStyle(color: Colors.white.withOpacity(.6)),
                  ),

                  const SizedBox(height: 20),

                  // SIZE BUTTONS
                  Row(
                    children: [
                      sizeButton("S"),
                      sizeButton("M"),
                      sizeButton("L"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // PRICE + BUTTON
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${finalPrice.toStringAsFixed(2)}",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      ElevatedButton(
                        onPressed: orderNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                        ),
                        child: const Text("Buy Now"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
