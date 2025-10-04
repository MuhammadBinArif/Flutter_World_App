import 'package:flutter/material.dart';

// Model class to hold your application state
// In flutter we create models to represent data
class AppState {
  final Color textColor; // Current color of the text
  final int tapCount; // How many times user has tapped

  // Constructor with default values
  AppState({
    this.textColor = Colors.black, // Start with black color
    this.tapCount = 0, // Start with zero count
  });

  // Method to create a new color
  // We return new instances instead of modifying existing ones (immutable)
  AppState copyWith({Color? textColor, int? tapCount}) {
    return AppState(
      textColor:
          textColor ??
          this.textColor, // Use new color if provided,else use current color
      tapCount:
          tapCount ??
          this.tapCount, // Use new tapCount if provided,else use current tapCount
    );
  }
}
