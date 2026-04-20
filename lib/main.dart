import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diet Plan',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Diet Plan',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 12,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 6, 255, 222),
        ),
        body: ListView(
          children: [
            MyListItem(
                foodname: 'Egg',
                imageurl: 'assets/images/egg.jpg',
                price: 10),
            MyListItem(
                foodname: 'Cereal',
                imageurl: 'assets/images/cereal.jpeg',
                price: 100),
            MyListItem(
                foodname: 'Apple',
                imageurl: 'assets/images/apple.jpg',
                price: 30),
            MyListItem(
                foodname: 'Banana',
                imageurl: 'assets/images/banana.jpeg',
                price: 15),
            MyListItem(
                foodname: 'Milk',
                imageurl: 'assets/images/milk.jpg',
                price: 50),
            MyListItem(
                foodname: 'Salad',
                imageurl: 'assets/images/salad.jpg',
                price: 80),
            MyListItem(
                foodname: 'Chicken',
                imageurl: 'assets/images/chicken.jpg',
                price: 150),
            MyListItem(
                foodname: 'Rice',
                imageurl: 'assets/images/rice.jpg',
                price: 60),
          ],
        ),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String foodname, imageurl;
  final double price;

  MyListItem({
    super.key,
    required this.foodname,
    required this.imageurl,
    required this.price,
  });

  final inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 200,
            height: 200,
            child: Image.asset(
              imageurl,
              width: 160,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                foodname,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20),
              Text(
                inrFormat.format(price),
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                child: Text("Buy Now"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
