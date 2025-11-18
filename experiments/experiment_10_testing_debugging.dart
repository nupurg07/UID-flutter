// Experiment 10: Testing and Debugging
// 10a: Write unit tests for UI components
// 10b: Use Flutter's debugging tools to identify and fix issues

import 'package:flutter/material.dart';

class Experiment10TestingDebugging extends StatefulWidget {
  const Experiment10TestingDebugging({super.key});

  @override
  State<Experiment10TestingDebugging> createState() => _Experiment10TestingDebuggingState();
}

class _Experiment10TestingDebuggingState extends State<Experiment10TestingDebugging> {
  int _counter = 0;
  String _debugInfo = '';

  void _incrementCounter() {
    setState(() {
      _counter++;
      _updateDebugInfo();
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
      _updateDebugInfo();
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      _updateDebugInfo();
    });
  }

  void _updateDebugInfo() {
    _debugInfo = 'Counter value: $_counter\n'
        'Last updated: ${DateTime.now().toString().substring(11, 19)}';
  }

  @override
  void initState() {
    super.initState();
    _updateDebugInfo();
  }

  @override
  Widget build(BuildContext context) {
    // Debug print statement
    debugPrint('Building Experiment10TestingDebugging - Counter: $_counter');
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 10: Testing & Debugging'),
        backgroundColor: Colors.cyan,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Counter Widget (Testable Component)
            const Text(
              '1. Testable Counter Widget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.cyan.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.cyan.shade300),
              ),
              child: Column(
                children: [
                  Text(
                    'Counter',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$_counter',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.cyan,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: _decrementCounter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade300,
                        ),
                        child: const Icon(Icons.remove),
                      ),
                      ElevatedButton(
                        onPressed: _resetCounter,
                        child: const Text('Reset'),
                      ),
                      ElevatedButton(
                        onPressed: _incrementCounter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade300,
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Debug Information
            const Text(
              '2. Debug Information',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                _debugInfo,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Debugging Tools Information
            const Text(
              '3. Flutter Debugging Tools',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildDebugToolCard(
              'Debug Console',
              'Check the debug console for print statements and errors',
              Icons.terminal,
            ),
            _buildDebugToolCard(
              'Flutter Inspector',
              'Use Flutter Inspector to inspect widget tree and properties',
              Icons.inspect,
            ),
            _buildDebugToolCard(
              'Hot Reload',
              'Press r in terminal or use hot reload button for quick updates',
              Icons.refresh,
            ),
            _buildDebugToolCard(
              'Hot Restart',
              'Press R in terminal or use hot restart for full app restart',
              Icons.restart_alt,
            ),
            const SizedBox(height: 20),
            
            // Testing Information
            const Text(
              '4. Unit Testing',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Test files are located in the test/ directory.',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Run tests using: flutter test',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Example test cases:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('• Counter increment test'),
                  Text('• Counter decrement test'),
                  Text('• Counter reset test'),
                  Text('• Widget rendering test'),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Debug print
          debugPrint('Floating action button pressed');
          _incrementCounter();
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDebugToolCard(String title, String description, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.cyan),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
      ),
    );
  }
}

