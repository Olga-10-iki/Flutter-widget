import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quick Brew',
      home: const CoffeeOrderPage(),
    );
  }
}

class CoffeeOrderPage extends StatefulWidget {
  const CoffeeOrderPage({super.key});

  @override
  State<CoffeeOrderPage> createState() => _CoffeeOrderPageState();
}

class _CoffeeOrderPageState extends State<CoffeeOrderPage> {
  String? selectedDrink;

  final List<String> drinks = [
    'Coffee',
    'Tea',
    'Juice',
    'Water',
    'Hot Chocolate',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Brew'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose Your Drink',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedDrink,
              hint: const Text('Select a drink'),
              items: drinks.map((drink) {
                return DropdownMenuItem<String>(
                  value: drink,
                  child: Text(drink),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedDrink = value;
                });
              },
            ),
            const SizedBox(height: 30),
            Text(
              selectedDrink == null
                  ? 'No drink selected'
                  : 'Selected Drink: $selectedDrink',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}