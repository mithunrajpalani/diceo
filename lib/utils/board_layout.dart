import 'package:flutter/material.dart';

class BoardLayout {
  static const int totalBoxes = 100;
  static const int boxesPerRow = 10;
  
  /// Calculate the position offset for a given box number in a serpentine layout
  static Offset getBoxPosition(int boxNumber, Size boardSize) {
    if (boxNumber < 1 || boxNumber > totalBoxes) {
      return Offset.zero;
    }
    
    final boxIndex = boxNumber - 1; // Convert to 0-indexed
    final row = boxIndex ~/ boxesPerRow;
    final rowFromBottom = (boxesPerRow - 1) - row;
    final col = boxIndex % boxesPerRow;
    
    // Serpentine pattern: rows from bottom (0, 2, 4...) go left-to-right
    // Wait, the original was top-down? Usually Ludo is bottom-up.
    // Let's stick to the previous code's top-down serpentine for consistency if that's what was requested.
    // Actually, row 0 is top, col 0 is left.
    final actualCol = row % 2 == 0 ? col : (boxesPerRow - 1 - col);
    
    final boxWidth = boardSize.width / boxesPerRow;
    final boxHeight = boardSize.height / boxesPerRow;
    
    // Calculate center position of the box
    final x = actualCol * boxWidth + boxWidth / 2;
    final y = row * boxHeight + boxHeight / 2;
    
    return Offset(x, y);
  }
  
  /// Get box size based on board dimensions
  static Size getBoxSize(Size boardSize) {
    final boxWidth = boardSize.width / boxesPerRow;
    final boxHeight = boardSize.height / boxesPerRow;
    return Size(boxWidth * 0.85, boxHeight * 0.85); // 85% to add spacing
  }
  
  /// Get the rect for a specific box
  static Rect getBoxRect(int boxNumber, Size boardSize) {
    final position = getBoxPosition(boxNumber, boardSize);
    final size = getBoxSize(boardSize);
    
    return Rect.fromCenter(
      center: position,
      width: size.width,
      height: size.height,
    );
  }
}
