import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Kamalingo Admin Panel Theme
/// Following Material Design 3 with Kamalingo brand colors

class AppTheme {
  // Color Palette - Kamalingo Bear Colors
  static const Color primaryOrange = Color(0xFFF59E0B);      // Mane Middle - Boutons, accents importants
  static const Color secondaryOrange = Color(0xFFFBBF24);    // Main Face - Highlights, actions secondaires
  static const Color accentOrange = Color(0xFFD97706);       // Mane Outer - Focus, icônes
  static const Color backgroundLight = Color(0xFFFDE68A);   // Snout - Background
  static const Color surfaceColor = Color(0xFFFCD34D);      // Inner Ear - Fond alternatif / Surfaces
  static const Color textDark = Color(0xFF92400E);          // Details - Texte foncé

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primaryOrange,
      primary: primaryOrange,
      secondary: secondaryOrange,
      tertiary: accentOrange,
      surface: surfaceColor,
      background: backgroundLight,
      onPrimary: Colors.white,
      onSecondary: textDark,
      onSurface: textDark,
      onBackground: textDark,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      
      // Typography - Inter font
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(fontWeight: FontWeight.bold),
        displayMedium: GoogleFonts.inter(fontWeight: FontWeight.bold),
        displaySmall: GoogleFonts.inter(fontWeight: FontWeight.bold),
        headlineLarge: GoogleFonts.inter(fontWeight: FontWeight.bold),
        headlineMedium: GoogleFonts.inter(fontWeight: FontWeight.bold),
        headlineSmall: GoogleFonts.inter(fontWeight: FontWeight.bold),
        titleLarge: GoogleFonts.inter(fontWeight: FontWeight.bold),
        titleMedium: GoogleFonts.inter(fontWeight: FontWeight.bold),
        titleSmall: GoogleFonts.inter(fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.inter(fontWeight: FontWeight.normal),
        bodyMedium: GoogleFonts.inter(fontWeight: FontWeight.normal),
        bodySmall: GoogleFonts.inter(fontWeight: FontWeight.normal),
      ),
      
      // Card Theme
      cardTheme: CardTheme(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(8),
      ),
      
      // Button Themes
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryOrange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryOrange,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: const BorderSide(color: primaryOrange, width: 1.5),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryOrange,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      
      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryOrange, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      
      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
      ),
      
      // Navigation Rail Theme
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: Colors.white,
        selectedIconTheme: const IconThemeData(color: primaryOrange),
        selectedLabelTextStyle: GoogleFonts.inter(
          color: primaryOrange,
          fontWeight: FontWeight.w600,
        ),
        unselectedIconTheme: IconThemeData(color: Colors.grey.shade600),
        unselectedLabelTextStyle: GoogleFonts.inter(
          color: Colors.grey.shade600,
        ),
      ),
      
      // Scaffold Background
      scaffoldBackgroundColor: backgroundLight,
    );
  }
}

