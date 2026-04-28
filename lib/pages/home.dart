import 'package:coffe_shop/activities/details.dart';
import 'package:coffe_shop/res/resorces_list.dart';
import 'package:coffe_shop/widget/category_list.dart';
import 'package:coffe_shop/widget/coffee_card.dart';
import 'package:coffe_shop/widget/search_bar.dart';
import 'package:coffe_shop/widget/bottom_navigation.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  List<Coffee> filteredCoffees = coffees;

  void filterCoffee(String query) {
    setState(() {
      filteredCoffees = coffees.where((c) {
        final q = query.toLowerCase();
        return c.name.toLowerCase().contains(q) ||
            c.type.toLowerCase().contains(q);
      }).toList();
    });
  }

  void changeTab(int index) {
    setState(() {
      currentIndex = index;

      // reset filter عند الرجوع للهوم
      if (index == 0) {
        filteredCoffees = coffees;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      bottomNavigationBar: BottomNavigation(
        currentIndex: currentIndex,
        onTap: changeTab,
      ),

      body: IndexedStack(
        index: currentIndex,
        children: [
          _homeBody(),
          shopPage(),
          favoritesPage(),
          notificationsPage(),
        ],
      ),
    );
  }

  // ================= HOME =================
  Widget _homeBody() {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),

              const SizedBox(height: 20),

              const Text(
                "Find the best",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "Coffee for you",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 20),

              SearchBarWidget(onChanged: filterCoffee),

              const SizedBox(height: 20),

              const CategoryList(),

              const SizedBox(height: 20),

              _coffeeList(),

              const SizedBox(height: 20),

              const Text(
                "Special for you",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              specialCard(coffees.first),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Icon(Icons.coffee, color: Colors.orange, size: 30),
        Icon(Icons.menu, color: Colors.white),
      ],
    );
  }

  // ================= COFFEE LIST =================
  Widget _coffeeList() {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filteredCoffees.length,
        itemBuilder: (context, i) {
          final coffee = filteredCoffees[i];

          return CoffeeCard(
            coffee: coffee,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailsPage(coffee: coffee)),
              );
            },
          );
        },
      ),
    );
  }

  // ================= TABS =================
  Widget shopPage() => const Center(
    child: Text("Shop 🛒", style: TextStyle(color: Colors.white)),
  );

  Widget favoritesPage() => const Center(
    child: Text("Favorites ❤️", style: TextStyle(color: Colors.white)),
  );

  Widget notificationsPage() => const Center(
    child: Text("Notifications 🔔", style: TextStyle(color: Colors.white)),
  );

  // ================= SPECIAL CARD =================
  Widget specialCard(Coffee coffee) {
    return Container(
      height: 130,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.1),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image(
              image: coffee.image,
              width: 100,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Special for you",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  coffee.name,
                  style: TextStyle(
                    color: Colors.white.withOpacity(.6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
