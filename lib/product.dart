import 'package:flutter/material.dart';

class Product extends StatefulWidget {
  final data;
  const Product({super.key, required this.data});

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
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
      endDrawer: Drawer(),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.store, size: 30),
            SizedBox(width: 3),
            Text("Ecommerce"),
            SizedBox(width: 5),
            Text(
              "Hgagy",
              style: TextStyle(color: const Color.fromARGB(255, 255, 116, 24)),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: ListView(
        children: [
          Image.asset(widget.data["image"]),
          Container(
            margin: EdgeInsets.all(17),
            alignment: Alignment.center,
            child: Text(
              widget.data["name"],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 17),
            alignment: Alignment.center,
            child: Text(
              "description product loem ipsum dolor sitc.",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 17),
            alignment: Alignment.center,
            child: Text(
              widget.data["price"],
              style: TextStyle(
                fontSize: 16,
                color: const Color.fromARGB(255, 255, 87, 36),
              ),
            ),
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Color:",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              Container(
                margin: EdgeInsets.only(right: 8, left: 11),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 194, 194, 194),
                  borderRadius: BorderRadius.circular(120),
                  border: Border.all(
                    color: const Color.fromARGB(255, 255, 144, 52),
                    width: 1,
                  ),
                ),
              ),
              Text("Grey"),
              Container(
                margin: EdgeInsets.only(right: 8, left: 14),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  borderRadius: BorderRadius.circular(120),
                ),
              ),
              Text("Black"),
            ],
          ),
          SizedBox(height: 12),
          Align(
            alignment: Alignment.center,
            child: Text(
              "Size:    45  46  47  48",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 40),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Add To Cart", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
