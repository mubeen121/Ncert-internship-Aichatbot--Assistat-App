import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized color palette and theme data for the app.
///
/// The design deliberately sticks to ONLY two hues — Red and Black —
/// (plus white/grey for text legibility) so the UI stays sharp,
/// consistent, and "formal" instead of looking like a rainbow demo app.
class AppColors {
  // Core palette
  static const Color pureBlack = Color(0xFF0A0A0A);
  static const Color richBlack = Color(0xFF141414);
  static const Color charcoal = Color(0xFF1F1F1F);
  static const Color deepRed = Color(0xFF8B0000);
  static const Color crimson = Color(0xFFD32F2F);
  static const Color brightRed = Color(0xFFE53935);
  static const Color softWhite = Color(0xFFF5F5F5);
  static const Color mutedGrey = Color(0xFFB0B0B0);

  // Background gradient (black -> deep red -> black), used behind the whole app
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [pureBlack, richBlack, Color(0xFF1A0000), pureBlack],
    stops: [0.0, 0.35, 0.7, 1.0],
  );

  // App bar gradient
  static const LinearGradient appBarGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [pureBlack, deepRed],
  );

  // User bubble gradient (red)
  static const LinearGradient userBubbleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [crimson, deepRed],
  );

  // Bot bubble gradient (dark charcoal/black)
  static const LinearGradient botBubbleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [charcoal, Color(0xFF2A2A2A)],
  );

  // Send button gradient
  static const LinearGradient sendButtonGradient = LinearGradient(
    colors: [brightRed, deepRed],
  );
}

class AppTheme {
  static ThemeData get themeData {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.pureBlack,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.crimson,
        secondary: AppColors.deepRed,
        surface: AppColors.richBlack,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: AppColors.softWhite,
        displayColor: AppColors.softWhite,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.charcoal,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(28),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: AppColors.mutedGrey),
      ),
    );
  }
}
