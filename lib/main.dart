import "package:flutter/material.dart";
import 'package:my_app/product.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});
  List categories = [
    {"name": "Phones", "icon": Icons.phone_android},
    {"name": "Laptops", "icon": Icons.laptop},
    {"name": "Accessories", "icon": Icons.radio},
    {"name": "Headphones", "icon": Icons.headphones},
    {"name": "Laptops", "icon": Icons.laptop},
    {"name": "Phones", "icon": Icons.phone_android},
    {"name": "Accessories", "icon": Icons.radio},
  ];
  List products = [
    {"name": "Product 1", "price": "\$99.99", "image": "images/image3.png"},
    {"name": "Product 2", "price": "\$149.99", "image": "images/image2.png"},
    {"name": "Product 3", "price": "\$199.99", "image": "images/image1.png"},
    {"name": "Product 4", "price": "\$249.99", "image": "images/image2.png"},
  ];

  Widget headerTitle(String title) {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 14),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 14),
        ],
      ),
    );
  }

  Widget iconLabel({required IconData icon, required String title}) {
    return Container(
      margin: EdgeInsets.only(right: 8),

      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 197, 197, 197),
              borderRadius: BorderRadius.circular(120),
            ),
            child: Icon(icon, size: 30, color: Colors.black),
          ),
          SizedBox(height: 8),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        iconSize: 40,
        selectedIconTheme: IconThemeData(
          color: const Color.fromARGB(255, 255, 158, 30),
        ),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "."),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_accessibility),
            label: ".",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.shop), label: "."),
        ],
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(17),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          fillColor: Colors.grey[200],
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          hintText: "Search...",
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.list, size: 50),
                    ),
                  ],
                ),
                headerTitle("Categories"),
                Container(
                  height: 100, // width: double.infinity,
                  child: ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (c, i) {
                      return iconLabel(
                        icon: categories[i]["icon"],
                        title: categories[i]["name"],
                      );
                    },
                    scrollDirection: Axis.horizontal,
                  ),
                ),
                headerTitle("Best Selling"),
                Container(
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 200,
                    ),
                    itemCount: products.length,
                    itemBuilder: (c, i) {
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (c) => Product(data: products[i]),
                            ),
                          );
                        },
                        child: Card(
                          child: Container(
                            padding: EdgeInsets.only(bottom: 2),
                            child: Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Image.asset(
                                    products[i]["image"],
                                    fit: BoxFit.fill,
                                    height: 100,
                                  ),
                                ),
                                SizedBox(height: 14),
                                Text(
                                  products[i]["name"],
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  products[i]["price"],
                                  style: TextStyle(color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
