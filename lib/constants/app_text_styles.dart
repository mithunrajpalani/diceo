import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Title Styles
  static TextStyle get title => GoogleFonts.poppins(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.pepsiBlue,
  );
  
  static TextStyle get subtitle => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.pepsiBlue,
  );
  
  // Button Styles
  static TextStyle get button => GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  
  static TextStyle get buttonLarge => GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  
  // Game Info Styles
  static TextStyle get gameInfo => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
  );
  
  static TextStyle get playerName => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );
  
  // Box Number Styles
  static TextStyle get boxNumber => GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );
  
  // Task Popup Styles
  static TextStyle get taskTitle => GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
  
  static TextStyle get taskDescription => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.black54,
  );
  
  // Win Screen Style
  static TextStyle get winText => GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}
