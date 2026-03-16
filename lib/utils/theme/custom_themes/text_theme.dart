import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:innolab_app/utils/constant/colors.dart';

class ATextTheme {
  ATextTheme._();

  static TextTheme lightTxtTheme = TextTheme(
  
    headlineLarge: GoogleFonts.orbitron( fontSize: 32, fontWeight: FontWeight.bold, color: AColors.black),
    headlineMedium: GoogleFonts.orbitron( fontSize: 24, fontWeight: FontWeight.w600, color: AColors.black),
    headlineSmall: GoogleFonts.orbitron( fontSize: 18, fontWeight: FontWeight.w600, color: AColors.black),

    titleLarge: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w600, color: AColors.black ),
    titleMedium: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w500, color: AColors.black ),
    titleSmall: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w400, color: AColors.black ),

    bodyLarge: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.w500, color: AColors.black, ),
    bodyMedium: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.normal,color: AColors.black, ),
    bodySmall: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.w500,color: AColors.darkerGrey, ),

    labelLarge: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.normal, color: AColors.black ),
    labelMedium: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.normal, color: AColors.darkerGrey ),
  );


  static TextTheme darkTxtTheme = TextTheme(
     
    headlineLarge: GoogleFonts.orbitron( fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
    headlineMedium: GoogleFonts.orbitron( fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
    headlineSmall: GoogleFonts.orbitron( fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),

    titleLarge: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w600, color: AColors.white ),
    titleMedium: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w500, color: AColors.white ),
    titleSmall: GoogleFonts.exo2( fontSize: 16, fontWeight: FontWeight.w400, color: AColors.white ),

    bodyLarge: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white, ),
    bodyMedium: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.normal,color: Colors.white, ),
    bodySmall: GoogleFonts.exo2( fontSize: 14, fontWeight: FontWeight.w500,color: Colors.white54, ),

    labelLarge: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.white ),
    labelMedium: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.normal, color: Colors.white54 ),
  );
}