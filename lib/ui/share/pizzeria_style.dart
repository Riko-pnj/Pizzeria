import 'package:flutter/material.dart';

class PizzeriaStyle {
  static const Color primaryColor = Color(0xFFD32F2F);
  static const Color primaryDark = Color(0xFFB71C1C);
  static const Color primaryLight = Color(0xFFFF6659);
  static const Color accentColor = Color(0xFFFFA000);
  static const Color backgroundColor = Color(0xFFFAF7F2);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF2D2D2D);
  static const Color textLight = Color(0xFF757575);
  static const Color success = Color(0xFF4CAF50);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient menuGradientPizza = LinearGradient(
    colors: [Color(0xFFD32F2F), Color(0xFFB71C1C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient menuGradientEntree = LinearGradient(
    colors: [Color(0xFFFF8F00), Color(0xFFFF6F00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient menuGradientBoisson = LinearGradient(
    colors: [Color(0xFF1976D2), Color(0xFF0D47A1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient menuGradientDessert = LinearGradient(
    colors: [Color(0xFF388E3C), Color(0xFF1B5E20)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const String fontFamily = 'Roboto';

  static const TextStyle baseTextStyle = TextStyle(
    fontFamily: fontFamily,
    color: textDark,
  );

  static TextStyle appTitleStyle = baseTextStyle.copyWith(
    fontSize: 24.0,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.5,
  );

  static TextStyle headerTextStyle = baseTextStyle.copyWith(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
  );

  static TextStyle subHeaderTextStyle = baseTextStyle.copyWith(
    fontSize: 14.0,
    color: textLight,
  );

  static TextStyle regularTextStyle = baseTextStyle.copyWith(
    fontSize: 14.0,
  );

  static TextStyle priceTextStyle = baseTextStyle.copyWith(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static TextStyle pageTitleTextStyle = baseTextStyle.copyWith(
    fontSize: 28.0,
    fontWeight: FontWeight.w800,
  );

  static TextStyle priceTotalTextStyle = baseTextStyle.copyWith(
    fontSize: 22.0,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static TextStyle totalTextStyle = baseTextStyle.copyWith(
    fontWeight: FontWeight.bold,
    fontSize: 18.0,
  );

  static TextStyle errorTextStyle = baseTextStyle.copyWith(
    fontSize: 16.0,
    color: primaryColor,
  );

  static TextStyle menuTitleStyle = baseTextStyle.copyWith(
    fontSize: 26.0,
    fontWeight: FontWeight.w800,
    color: Colors.white,
    letterSpacing: 0.8,
    shadows: [
      Shadow(
        offset: const Offset(0, 2),
        blurRadius: 6,
        color: Colors.black.withOpacity(0.3),
      ),
    ],
  );

  static BoxDecoration cardDecoration = BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.circular(20.0),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 20,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration menuCardDecoration(LinearGradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(24.0),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 15,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    elevation: 0,
  );

  static ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: primaryColor,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: primaryColor, width: 2),
    ),
    elevation: 0,
  );
}
