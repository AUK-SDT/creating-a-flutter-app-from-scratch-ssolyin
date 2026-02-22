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
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD35400)),
        useMaterial3: true,
      ),
      home: const RecipePage(),
    );
  }
}

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Full Stack Grill'),
        backgroundColor: const Color(0xFFD35400),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // REQUIREMENT: Image.asset with styling
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/food.jpg', // Ensure this file exists!
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                        color: Colors.grey[300],
                        child: const Center(child: Text("Food Image Here"))
                    ),
                  ),
                ),
                // PRACTICE: Container styling (Price Tag)
                Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2,2))
                      ]
                  ),
                  child: const Text(
                    "\$12.99",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ],
            ),

            // PRACTICE: Padding for content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // REQUIREMENT: Custom Font for Title
                  const Text(
                    'The Caramelized Double Stack',
                    style: TextStyle(
                      fontFamily: 'MenuFont', // Your custom font
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "A towering masterpiece featuring two juicy beef patties smothered in melted cheddar. Topped with a generous heap of sweet caramelized onions, crunchy pickles, and roasted red peppers, all held together by a toasted sesame brioche bun and our creamy signature sauce.",
                    style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.deepOrange,
                        child: Icon(Icons.restaurant_menu, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Chef Mario", style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("25 mins • Easy", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  const Divider(),
                  const SizedBox(height: 10),

                  const Text(
                    "Ingredients",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: const [
                      IngredientChip(label: "Double Beef 🥩"),
                      IngredientChip(label: "Cheddar Cheese 🧀"),
                      IngredientChip(label: "Caramelized Onions 🧅"),
                      IngredientChip(label: "Pickles 🥒"),
                      IngredientChip(label: "Brioche Bun 🍞"),
                      IngredientChip(label: "Secret Sauce 🌶️"),
                    ],
                  ),

                  const SizedBox(height: 30),
                  // Wrap in SizedBox to force the width and height
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Order added to cart! 🍔"),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // Rounded corners
                        ),
                      ),
                      child: const Text(
                        "Order Now",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Widget to clean up the code
class IngredientChip extends StatelessWidget {
  final String label;
  const IngredientChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.deepOrange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepOrange.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(color: Colors.deepOrange.shade800, fontWeight: FontWeight.w500),
      ),
    );
  }
}