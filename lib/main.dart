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
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // ====== Top Buttons A B C ======
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildTopButton("A", Colors.red),
                        _buildTopButton("B", Colors.orange),
                        _buildTopButton("C", Colors.yellow),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // ======= Fancy Section with background =======
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade50, // بنفسجي فاتح جداً
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Fancy Section",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),

                          const SizedBox(height: 20),

                          _buildFancyGrid(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ======= Info Cards =======
                    const Text(
                      "Info Cards",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(child: _infoCard("23", "Active", Colors.teal)),
                        SizedBox(width: 10),
                        Expanded(
                            child: _infoCard("15", "Pending", Colors.orange)),
                        SizedBox(width: 10),
                        Expanded(
                            child: _infoCard("7", "Completed", Colors.green)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ====== Widget for A B C buttons ======
  Widget _buildTopButton(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
            color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ====== Fancy Grid (1–6) ======
  Widget _buildFancyGrid() {
    List<String> numbers = ["1", "2", "3", "4", "5", "6"];
    List<Color> colors = [
      Colors.deepPurple,
      Colors.purple,
      Colors.deepPurpleAccent,
      Colors.purpleAccent,
      Colors.purple.shade300,
      Colors.pinkAccent,
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _fancyBox(numbers[0], colors[0]),
            _fancyBox(numbers[1], colors[1]),
            _fancyBox(numbers[2], colors[2]),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _fancyBox(numbers[3], colors[3]),
            _fancyBox(numbers[4], colors[4]),
            _fancyBox(numbers[5], colors[5]),
          ],
        )
      ],
    );
  }

  // ====== Box for the grid ======
  Widget _fancyBox(String text, Color color) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style:
        const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ====== Info Card ======
  Widget _infoCard(String number, String title, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      width: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: color),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(fontSize: 16, color: color),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}