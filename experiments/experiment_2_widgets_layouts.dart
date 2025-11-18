// Experiment 2: Flutter Widgets and Layout Structures
// 2a: Explore various Flutter widgets (Text, Image, Container, etc.)
// 2b: Implement different layout structures using Row, Column, and Stack widgets

import 'package:flutter/material.dart';

class Experiment2WidgetsLayouts extends StatelessWidget {
  const Experiment2WidgetsLayouts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 2: Widgets & Layouts'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text Widget
            const Text(
              '1. Text Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'This is a simple text widget',
              style: TextStyle(fontSize: 16),
            ),
            const Text(
              'Styled Text',
              style: TextStyle(
                fontSize: 20,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
            const SizedBox(height: 20),
            
            // Container Widget
            const Text(
              '2. Container Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 100,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: const Center(
                child: Text(
                  'Container with styling',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            
            // Image Widget (using network image)
            const Text(
              '3. Image Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Icon(Icons.image, size: 80, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 20),
            
            // Row Widget
            const Text(
              '4. Row Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  color: Colors.red,
                  child: const Icon(Icons.home, color: Colors.white),
                ),
                Container(
                  width: 80,
                  height: 80,
                  color: Colors.green,
                  child: const Icon(Icons.favorite, color: Colors.white),
                ),
                Container(
                  width: 80,
                  height: 80,
                  color: Colors.blue,
                  child: const Icon(Icons.settings, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Column Widget
            const Text(
              '5. Column Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple.shade100,
                  child: const Center(child: Text('Item 1')),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple.shade200,
                  child: const Center(child: Text('Item 2')),
                ),
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.purple.shade300,
                  child: const Center(child: Text('Item 3')),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Stack Widget
            const Text(
              '6. Stack Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade200,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade400,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade600,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.star, color: Colors.white, size: 50),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Combined Layout: Row and Column
            const Text(
              '7. Combined Layout (Row + Column)',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        color: Colors.teal.shade300,
                        child: const Center(child: Text('Left Top')),
                      ),
                      Container(
                        height: 80,
                        color: Colors.teal.shade500,
                        child: const Center(child: Text('Left Bottom')),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        color: Colors.cyan.shade300,
                        child: const Center(child: Text('Right Top')),
                      ),
                      Container(
                        height: 80,
                        color: Colors.cyan.shade500,
                        child: const Center(child: Text('Right Bottom')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

