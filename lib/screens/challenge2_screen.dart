// Import Flutter material package for UI components
import 'package:flutter/material.dart';

// Stateless widget for Challenge 2 screen - handles drag and drop functionality
class Challenge2Screen extends StatelessWidget {
  // Constructor with optional key
  const Challenge2Screen({super.key});

  // List of colors used for both draggables and drop targets
  static const List<Color> colors = [Colors.red, Colors.blue, Colors.green];

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic structure for the screen
    return Scaffold(
      // AppBar displays the screen title at the top
      appBar: AppBar(title: const Text('Challenge 2')),
      // Body contains the main content
      body: Column(
        // Center the content vertically on the screen
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Row for the draggable colored circles
          Row(
            // Spread the circles evenly across the row
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: colors
                .map(
                  (color) => Draggable<Color>(
                    // Pass the color data when dragging
                    data: color,
                    // Show a semi-transparent version while dragging
                    feedback: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(
                          (color.toARGB32() >> 16) & 0xFF,
                          (color.toARGB32() >> 8) & 0xFF,
                          color.toARGB32() & 0xFF,
                          0.5,
                        ),
                      ),
                    ),
                    // The original circle that can be dragged
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          // Add space between the draggable row and drop targets
          const SizedBox(height: 50),
          // Row for the drop target containers
          Row(
            // Spread the targets evenly across the row
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: colors
                .map(
                  (targetColor) => DragTarget<Color>(
                    // Handle when a color is dropped on this target
                    onAcceptWithDetails: (details) {
                      // Check if the dropped color matches the target color
                      final droppedColor = details.data;
                      String message = droppedColor == targetColor
                          ? 'Correct!'
                          : 'Wrong match, try again';
                      // Show a SnackBar with feedback message
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(message)));
                    },
                    // Build the appearance of the drop target
                    builder: (context, candidateData, rejectedData) =>
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            // Semi-transparent background color
                            color: Color.fromRGBO(
                              (targetColor.toARGB32() >> 16) & 0xFF,
                              (targetColor.toARGB32() >> 8) & 0xFF,
                              targetColor.toARGB32() & 0xFF,
                              0.3,
                            ),
                            // Border with the target color
                            border: Border.all(color: targetColor, width: 2),
                          ),
                        ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
