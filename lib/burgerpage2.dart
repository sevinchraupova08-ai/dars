import 'package:flutter/material.dart';

class Burgerpage2 extends StatefulWidget {
  const Burgerpage2({super.key});

  @override
  State<Burgerpage2> createState() => _Burgerpage2State();
}

class _Burgerpage2State extends State<Burgerpage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(),
              const SizedBox(height: 16),
              buildSearchBar(),
              const SizedBox(height: 16),
              buildFilters(),
              const SizedBox(height: 24),
              buildTrendingRestaurants(),
              const SizedBox(height: 24),
              buildCuisinesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  // 🔝 Header
  Widget buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Explore\nDiscovery Mode",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage("assets/avatar.png"),
        ),
      ],
    );
  }

  // 🔍 Search
  Widget buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search cuisines, dishes...",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // 🏷 Filters
  Widget buildFilters() {
    return Row(
      children: [
        filterChip("Fast Delivery"),
        const SizedBox(width: 8),
        filterChip("Rating 4.5+"),
        const SizedBox(width: 8),
        filterChip("Free Delivery"),
      ],
    );
  }

  Widget filterChip(String text) {
    return Chip(label: Text(text), backgroundColor: Colors.grey.shade100);
  }

  
  Widget buildTrendingRestaurants() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Trending Restaurants",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text("View Stats", style: TextStyle(color: Colors.orange)),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 220,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              buildRestaurantCard(
                image: "assets/restaurant.jpg",
                name: "Luminary Asian Fusion",
                rating: "4.9",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildRestaurantCard({
    required String image,
    required String name,
    required String rating,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              image,
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text("⭐ $rating   •   15-25 min"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  
  Widget buildCuisinesGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Cuisines",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            buildCuisineItem("Health Bowls", "assets/food1.jpg"),
            buildCuisineItem("Traditional Pan", "assets/food2.jpg"),
            buildCuisineItem("Indian Spice", "assets/food3.jpg"),
            buildCuisineItem("Mediterranean", "assets/food4.jpg"),
          ],
        ),
      ],
    );
  }

  Widget buildCuisineItem(String title, String image) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(image, fit: BoxFit.cover),
          Container(
            alignment: Alignment.bottomLeft,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ⬇ Bottom nav
  Widget buildBottomNav() {
    return BottomNavigationBar(
      selectedItemColor: Colors.orange,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
