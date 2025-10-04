import 'package:flutter/material.dart';
import 'package:flutter_world_1/controllers/color_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controller for color
  final ColorController _controller = ColorController();

  // Method calls when user taps the text
  void _handleTextTap() {
    // Call controller to change color
    _controller.changeColor();

    // Set a new state
    setState(() {});
  }

  // Method calls when user taps the reset button
  void _handleReset() {
    // Call controller to reset state
    _controller.reset();

    // Rebuilt widget
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var width = size.width;
    var height = size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello Flutter App"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // To set your whole app in center
      body: Center(
        // Container to add padding,margin,decoration
        child: Container(
          // Add padding inside the container
          padding: EdgeInsets.all(20),
          // Add decorative styling
          decoration: BoxDecoration(
            color: Colors.grey.shade100, // Light grey background
            borderRadius: BorderRadius.circular(12), // Make edges rounded
            border: Border.all(color: Colors.blue, width: 2), // Blue border

            boxShadow: [
              // Add shadow for 3D effects
              BoxShadow(
                color: Colors.black38,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),

          // Column arranges widgets vertically
          child: Column(
            mainAxisSize: MainAxisSize
                .min, // Contain only the minimum space that is needed
            children: [
              // Gesture detector makes your widget tappable
              GestureDetector(
                onTap: _handleTextTap,
                child: Text(
                  "Flutter World",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold, // Make yourn text bold
                    color: _controller
                        .state
                        .textColor, // Use color from controller
                  ),
                ),
              ),
              SizedBox(height: height * 0.04),
              // Display tap count information
              Text(
                "Tapped: ${_controller.state.tapCount} times",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ), // Show tap count from controller

              SizedBox(height: height * 0.04),

              ElevatedButton(
                onPressed: _handleReset, // Call reset method when tapped
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Button color
                  foregroundColor: Colors.white, // Text color
                ),
                child: const Text("Reset Colors"), // Button text
              ),
            ],
          ),
        ),
      ),

      // Floating Action Button - That surfaces over content
      floatingActionButton: FloatingActionButton(
        onPressed: _handleTextTap,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.color_lens, color: Colors.white),
      ),
    );
  }
}
