import 'package:flutter/material.dart';

class AppColors {
  // Pepsi Brand Colors
  static const Color pepsiBlue = Color(0xFF004B93);
  static const Color pepsiRed = Color(0xFFE32934);
  static const Color pepsiWhite = Color(0xFFFFFFFF);
  static const Color pepsiLightBlue = Color(0xFF0066CC);
  static const Color pepsiDarkBlue = Color(0xFF003366);
  
  // Player Colors
  static const Color player1Color = Color(0xFFE32934); // Pepsi Red
  static const Color player2Color = Color(0xFF004B93); // Pepsi Blue
  static const Color player3Color = Color(0xFF4CAF50); // Green
  static const Color player4Color = Color(0xFFFFC107); // Amber
  static const Color player5Color = Color(0xFF9C27B0); // Purple
  static const Color player6Color = Color(0xFF00BCD4); // Cyan
  
  // Student Theme Colors
  static const Color notebookYellow = Color(0xFFFFF9C4);
  static const Color notebookLine = Color(0xFFE1F5FE);
  
  // UI Colors
  static const Color backgroundColor = notebookYellow;
  static const Color boxBorder = Color(0xFFE0E0E0);
  static const Color boxBackground = Colors.white;
  static const Color taskBoxBackground = Color(0xFFF0F7FF);
  static const Color highlightColor = pepsiBlue;
  
  // Gradient Colors
  static const LinearGradient pepsiGradient = LinearGradient(
    colors: [pepsiBlue, pepsiLightBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient redGradient = LinearGradient(
    colors: [pepsiRed, Color(0xFFFF6B6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
