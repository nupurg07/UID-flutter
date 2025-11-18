// Experiment 8: Animations
// 8a: Add animations to UI elements using Flutter's animation framework
// 8b: Experiment with different types of animations (fade, slide, etc.)

import 'package:flutter/material.dart';

class Experiment8Animations extends StatefulWidget {
  const Experiment8Animations({super.key});

  @override
  State<Experiment8Animations> createState() => _Experiment8AnimationsState();
}

class _Experiment8AnimationsState extends State<Experiment8Animations>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _rotationController;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  
  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    
    // Fade Animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );
    _fadeController.forward();
    
    // Slide Animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));
    _slideController.forward();
    
    // Scale Animation
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    _scaleController.forward();
    
    // Rotation Animation
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );
    _rotationController.repeat();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
      if (_isVisible) {
        _fadeController.forward();
      } else {
        _fadeController.reverse();
      }
    });
  }

  void _restartAnimations() {
    _slideController.reset();
    _slideController.forward();
    _scaleController.reset();
    _scaleController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 8: Animations'),
        backgroundColor: Colors.deepOrange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fade Animation
            const Text(
              '1. Fade Animation',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: double.infinity,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'Fade In Animation',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _toggleVisibility,
              child: Text(_isVisible ? 'Fade Out' : 'Fade In'),
            ),
            const SizedBox(height: 30),
            
            // Slide Animation
            const Text(
              '2. Slide Animation',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SlideTransition(
              position: _slideAnimation,
              child: Container(
                width: double.infinity,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.green.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    'Slide In Animation',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Scale Animation
            const Text(
              '3. Scale Animation',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.purple.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.star, size: 60, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Rotation Animation
            const Text(
              '4. Rotation Animation',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            RotationTransition(
              turns: _rotationAnimation,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.red.shade200,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.refresh, size: 50, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Animated Container
            const Text(
              '5. Animated Container',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            AnimatedContainerExample(),
            const SizedBox(height: 20),
            
            // Animated CrossFade
            const Text(
              '6. Animated CrossFade',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            AnimatedCrossFadeExample(),
            const SizedBox(height: 20),
            
            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _restartAnimations,
                  child: const Text('Restart Animations'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_rotationController.isAnimating) {
                      _rotationController.stop();
                    } else {
                      _rotationController.repeat();
                    }
                    setState(() {});
                  },
                  child: Text(_rotationController.isAnimating
                      ? 'Stop Rotation'
                      : 'Start Rotation'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Animated Container Example
class AnimatedContainerExample extends StatefulWidget {
  const AnimatedContainerExample({super.key});

  @override
  State<AnimatedContainerExample> createState() => _AnimatedContainerExampleState();
}

class _AnimatedContainerExampleState extends State<AnimatedContainerExample> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: _isExpanded ? 300 : 150,
        height: _isExpanded ? 150 : 100,
        decoration: BoxDecoration(
          color: _isExpanded ? Colors.orange.shade300 : Colors.orange.shade200,
          borderRadius: BorderRadius.circular(_isExpanded ? 20 : 10),
        ),
        child: Center(
          child: Text(
            _isExpanded ? 'Expanded' : 'Tap to Expand',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

// Animated CrossFade Example
class AnimatedCrossFadeExample extends StatefulWidget {
  const AnimatedCrossFadeExample({super.key});

  @override
  State<AnimatedCrossFadeExample> createState() => _AnimatedCrossFadeExampleState();
}

class _AnimatedCrossFadeExampleState extends State<AnimatedCrossFadeExample> {
  bool _showFirst = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 500),
          firstChild: Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.cyan.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'First Widget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          secondChild: Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.indigo.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'Second Widget',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          crossFadeState:
              _showFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _showFirst = !_showFirst;
            });
          },
          child: const Text('Toggle CrossFade'),
        ),
      ],
    );
  }
}

