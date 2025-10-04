import 'package:flutter/material.dart';
import 'package:flutter_world_1/models/app_state.dart';

// Controller class - handles business logic and state changes
// This separates logic form UI(MVC Pattern)
class ColorController {
  // Current state of the app
  AppState _state = AppState();

  // Getter to access current state
  AppState get state => _state;

  // List of colors to cycle through when tapping
  final List<Color> _colors = [
    Colors.black,
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Colors.purple,
  ];

  // Method to change color when tapping
  void changeColor() {
    // Get current color index
    int currentIndex = _colors.indexOf(_state.textColor);

    // Calculate next index (Start loop if it ends)
    int nextIndex = (currentIndex + 1) % _colors.length;

    // Update state with new text color and increment text count
    _state = _state.copyWith(
      textColor: _colors[nextIndex],
      tapCount: _state.tapCount + 1,
    );
  }

  // Method to reset to initialize state
  void reset() {
    _state = AppState(); // Reset to default values
  }
}
