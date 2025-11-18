// Experiment 5: State Management
// 5a: Learn about stateful and stateless widgets
// 5b: Implement state management using setState and Provider

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider Model for State Management
class CounterModel extends ChangeNotifier {
  int _count = 0;
  
  int get count => _count;
  
  void increment() {
    _count++;
    notifyListeners();
  }
  
  void decrement() {
    _count--;
    notifyListeners();
  }
  
  void reset() {
    _count = 0;
    notifyListeners();
  }
}

// Main Screen
class Experiment5StateManagement extends StatelessWidget {
  const Experiment5StateManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 5: State Management'),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stateless Widget Example
            const Text(
              '1. Stateless Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const StatelessExample(),
            const SizedBox(height: 30),
            
            // Stateful Widget with setState
            const Text(
              '2. Stateful Widget with setState',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const StatefulExample(),
            const SizedBox(height: 30),
            
            // Provider State Management
            const Text(
              '3. Provider State Management',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Consumer<CounterModel>(
              builder: (context, counter, child) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Count: ${counter.count}',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () => counter.decrement(),
                            child: const Icon(Icons.remove),
                          ),
                          ElevatedButton(
                            onPressed: () => counter.reset(),
                            child: const Text('Reset'),
                          ),
                          ElevatedButton(
                            onPressed: () => counter.increment(),
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Stateless Widget Example
class StatelessExample extends StatelessWidget {
  const StatelessExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Column(
        children: [
          Text(
            'This is a Stateless Widget',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Stateless widgets are immutable and cannot change their state.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Stateful Widget Example with setState
class StatefulExample extends StatefulWidget {
  const StatefulExample({super.key});

  @override
  State<StatefulExample> createState() => _StatefulExampleState();
}

class _StatefulExampleState extends State<StatefulExample> {
  int _counter = 0;
  String _message = 'No button pressed yet';

  void _updateCounter(int value) {
    setState(() {
      _counter = value;
      _message = 'Button pressed! Counter: $_counter';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            'Counter: $_counter',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _message,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => _updateCounter(_counter - 1),
                child: const Icon(Icons.remove),
              ),
              ElevatedButton(
                onPressed: () => _updateCounter(0),
                child: const Text('Reset'),
              ),
              ElevatedButton(
                onPressed: () => _updateCounter(_counter + 1),
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'This uses setState() to update the UI',
            style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }
}

