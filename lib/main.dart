import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../experiments/experiment_2_widgets_layouts.dart';
import '../experiments/experiment_3_responsive_ui.dart';
import '../experiments/experiment_4_navigation.dart';
import '../experiments/experiment_5_state_management.dart';
import '../experiments/experiment_6_custom_widgets_theming.dart';
import '../experiments/experiment_7_forms_validation.dart';
import '../experiments/experiment_8_animations.dart';
import '../experiments/experiment_9_rest_api.dart';
import '../experiments/experiment_10_testing_debugging.dart';
import '../experiments/experiment_5_state_management.dart' as exp5;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => exp5.CounterModel(),
      child: MaterialApp(
        title: 'UID Flutter Experiments',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
        routes: {
          '/screen2': (context) => const ScreenTwo(),
          '/screen3': (context) => const ScreenThree(),
        },
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('UID Flutter Laboratory Experiments'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Select an Experiment:',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildExperimentCard(
            context,
            'Experiment 1b',
            'Dart Language Basics',
            'Simple Dart program to understand language basics',
            Colors.blue,
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('See experiments/experiment_1b_dart_basics.dart file. Run with: dart experiments/experiment_1b_dart_basics.dart'),
                  duration: Duration(seconds: 4),
                ),
              );
            },
          ),
          _buildExperimentCard(
            context,
            'Experiment 2',
            'Widgets & Layouts',
            'Explore Flutter widgets and layout structures',
            Colors.green,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment2WidgetsLayouts(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 3',
            'Responsive UI',
            'Design responsive UI with media queries',
            Colors.orange,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment3ResponsiveUI(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 4',
            'Navigation',
            'Navigation with Navigator and named routes',
            Colors.purple,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment4Navigation(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 5',
            'State Management',
            'Stateful/stateless widgets and Provider',
            Colors.indigo,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment5StateManagement(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 6',
            'Custom Widgets & Theming',
            'Create custom widgets and apply themes',
            Colors.teal,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment6CustomWidgetsTheming(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 7',
            'Forms & Validation',
            'Design forms with validation',
            Colors.cyan,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment7FormsValidation(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 8',
            'Animations',
            'Add animations to UI elements',
            Colors.deepOrange,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment8Animations(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 9',
            'REST API',
            'Fetch and display data from REST API',
            Colors.brown,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment9RestAPI(),
              ),
            ),
          ),
          _buildExperimentCard(
            context,
            'Experiment 10',
            'Testing & Debugging',
            'Unit tests and debugging tools',
            Colors.pink,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Experiment10TestingDebugging(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperimentCard(
    BuildContext context,
    String number,
    String title,
    String description,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    number.split(' ')[1],
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

