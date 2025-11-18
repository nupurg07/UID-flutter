// Experiment 3: Responsive UI Design
// 3a: Design a responsive UI that adapts to different screen sizes
// 3b: Implement media queries and breakpoints for responsiveness

import 'package:flutter/material.dart';

class Experiment3ResponsiveUI extends StatelessWidget {
  const Experiment3ResponsiveUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Experiment 3: Responsive UI'),
        backgroundColor: Colors.green,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Media Query to get screen size
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          final isTablet = screenWidth > 600;
          final isDesktop = screenWidth > 1200;
          
          return SingleChildScrollView(
            padding: EdgeInsets.all(isDesktop ? 24.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Screen Information
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Screen Information',
                        style: TextStyle(
                          fontSize: isTablet ? 24 : 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Width: ${screenWidth.toStringAsFixed(0)} px'),
                      Text('Height: ${screenHeight.toStringAsFixed(0)} px'),
                      Text('Device Type: ${isDesktop ? 'Desktop' : isTablet ? 'Tablet' : 'Mobile'}'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                
                // Responsive Grid
                Text(
                  'Responsive Grid Layout',
                  style: TextStyle(
                    fontSize: isTablet ? 24 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                _buildResponsiveGrid(isTablet, isDesktop),
                const SizedBox(height: 20),
                
                // Responsive Cards
                Text(
                  'Responsive Cards',
                  style: TextStyle(
                    fontSize: isTablet ? 24 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                _buildResponsiveCards(isTablet, isDesktop),
                const SizedBox(height: 20),
                
                // Responsive Text
                Text(
                  'Responsive Text Sizing',
                  style: TextStyle(
                    fontSize: isTablet ? 24 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'This text adapts to screen size',
                  style: TextStyle(
                    fontSize: isDesktop ? 24 : isTablet ? 20 : 16,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Breakpoint-based Layout
                Text(
                  'Breakpoint-based Layout',
                  style: TextStyle(
                    fontSize: isTablet ? 24 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                _buildBreakpointLayout(isTablet, isDesktop),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildResponsiveGrid(bool isTablet, bool isDesktop) {
    int crossAxisCount = isDesktop ? 4 : isTablet ? 3 : 2;
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.0,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.primaries[index % Colors.primaries.length].shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              'Item ${index + 1}',
              style: TextStyle(
                fontSize: isDesktop ? 18 : 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildResponsiveCards(bool isTablet, bool isDesktop) {
    if (isDesktop || isTablet) {
      return Row(
        children: [
          Expanded(
            child: _buildCard('Card 1', Colors.red.shade200),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildCard('Card 2', Colors.blue.shade200),
          ),
          if (isDesktop) ...[
            const SizedBox(width: 10),
            Expanded(
              child: _buildCard('Card 3', Colors.green.shade200),
            ),
          ],
        ],
      );
    } else {
      return Column(
        children: [
          _buildCard('Card 1', Colors.red.shade200),
          const SizedBox(height: 10),
          _buildCard('Card 2', Colors.blue.shade200),
        ],
      );
    }
  }
  
  Widget _buildCard(String title, Color color) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
  
  Widget _buildBreakpointLayout(bool isTablet, bool isDesktop) {
    return Container(
      padding: EdgeInsets.all(isDesktop ? 24 : isTablet ? 16 : 12),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.purple.shade300, width: 2),
      ),
      child: Column(
        children: [
          Text(
            'Breakpoint Information',
            style: TextStyle(
              fontSize: isDesktop ? 22 : isTablet ? 20 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            isDesktop
                ? 'Desktop Layout (>1200px)'
                : isTablet
                    ? 'Tablet Layout (600px - 1200px)'
                    : 'Mobile Layout (<600px)',
            style: TextStyle(fontSize: isDesktop ? 18 : 16),
          ),
        ],
      ),
    );
  }
}

