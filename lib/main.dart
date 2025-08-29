import 'package:flutter/material.dart';

void main() {
  runApp(const MyShopApp());
}

class MyShopApp extends StatelessWidget {
  const MyShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ShopHomePage(),
    );
  }
}

class ShopHomePage extends StatefulWidget {
  const ShopHomePage({super.key});

  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextField(
          decoration: InputDecoration(
            hintText: "Search for products",
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
          ),
        ),
        actions: [
          Icon(Icons.shopping_cart, color: Colors.black),
          SizedBox(width: 10),
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                alignment: Alignment.centerLeft,
                width: 320,
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      "A Summer Surprise",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    Text(
                      "Cashback 20%",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                )),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CategoryItem(Icons.flash_on, "Flash"),
                CategoryItem(Icons.receipt, "Bill"),
                CategoryItem(Icons.videogame_asset, "Games"),
                CategoryItem(Icons.card_giftcard, "Daily"),
                CategoryItem(Icons.more_horiz, "More"),
              ],
            ),
            SizedBox(height: 20),
            sectionHeader("Special for you"),
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      children: [
                        specialCard("SmartPhone", "18 Brands",
                            "Assets/image/ImageBanner (1).png"),
                        specialCard("Fashion", "24 Brands",
                            "Assets/image/ImageBanner(2).png"),
                        specialCard("SmartPhone", "18 Brands",
                            "Assets/image/ImageBanner(2).png"),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            SizedBox(height: 20),
            sectionHeader("Popular Products"),
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                ProductCard(
                  "Assets/image/ImageBanner(3).png",
                  "Game Controller",
                  "80.0",
                ),
                ProductCard(
                  "Assets/image/ImageBanner (4).png",
                  "Shorts",
                  "50.0",
                ),
              ],
            )
          ],
        ),
      ),

      // 🔹 Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

@override
Widget CategoryItem(IconData icon, String label) {
  return Column(children: [
    Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: Color(0xfff7d9b3), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: Colors.orange, size: 30),
    ),
    SizedBox(height: 4),
    Text(label, style: const TextStyle(fontSize: 12)),
  ]);
}

Widget specialCard(String title, String code, String image) {
  return Container(
    width: 200,
    margin: EdgeInsets.only(right: 10),
    child: Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            image,
            width: 200,
            height: 140,
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: 200,
            height: 140,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withOpacity(0.5), Colors.transparent],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 100,
          left: 10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 3),
              Text(
                code,
                style: TextStyle(
                  color: Colors.white70,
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

@override
Widget ProductCard(String image, String name, String salary) {
  return Container(
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset("$image",
                fit: BoxFit.cover, width: double.infinity),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            "$name",
            textAlign: TextAlign.left,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$salary",
                style: TextStyle(fontSize: 17, color: Colors.orange)),
            Icon(
              Icons.favorite_border,
              color: Colors.red,
              size: 17,
            )
          ],
        )
      ],
    ),
  );
}

Widget sectionHeader(String title) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("$title",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text("See More", style: TextStyle(color: Colors.orange)),
      ],
    ),
  );
}
