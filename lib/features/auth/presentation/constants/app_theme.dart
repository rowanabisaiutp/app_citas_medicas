// theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  // Colores principales
  static const Color primaryColor = Color.fromARGB(255, 139, 139, 139);
  static const Color secondaryColor = Color(0xFF3A0CA3);
  static const Color accentColor = Color(0xFF7209B7);
  static const Color lightColor = Color.fromARGB(255, 0, 128, 255);
  static const Color darkColor = Color(0xFF212529);
  static const Color errorColor = Color(0xFFE63946);
  static const Color successColor = Color(0xFF2A9D8F);
  static const Color greyColor = Color(0xFF6C757D);
  
  // Colores para gradiente de fondo
  static const Color skyBlue = Color.fromARGB(255, 0, 183, 255);
  static const Color lightSkyBlue = Color.fromARGB(255, 255, 255, 255);
  static const Color white = Color(0xFFFFFFFF);
  
  // Colores de botones
  static const Color buttonPrimaryColor = Color(0xFF4361EE);
  static const Color buttonSecondaryColor = Color(0xFF6C757D);
  static const Color buttonTextColor = Color(0xFFFFFFFF);
  static const Color buttonDisabledColor = Color(0xFFE9ECEF);
  static const Color buttonDisabledTextColor = Color(0xFF6C757D);
  static const Color buttonHoverColor = Color(0xFF3A56D4);
  static const Color buttonPressedColor = Color(0xFF2E4BC6);
  
  // Tamaños de texto
  static const double titleSize = 28.0;
  static const double subtitleSize = 18.0;
  static const double bodySize = 16.0;
  static const double captionSize = 14.0;
  static const double buttonTextSize = 16.0;
  
  // Tamaños de botones
  static const double buttonHeight = 48.0;
  static const double buttonMinWidth = 120.0;
  static const double buttonPaddingVertical = 16.0;
  static const double buttonPaddingHorizontal = 24.0;
  
  // Espaciado
  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;
  static const double xlSpacing = 32.0;
  
  // Bordes
  static const double borderRadius = 12.0;
  static const double borderWidth = 1.5;
  
  // Bordes de botones
  static const double buttonBorderRadius = 12.0;
  static const double buttonBorderWidth = 1.5;
  
  // Sombras
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 8.0,
    offset: Offset(0, 2),
  );
  
  // TextStyles
  static TextStyle titleText = TextStyle(
    fontSize: titleSize,
    fontWeight: FontWeight.bold,
    color: darkColor,
  );
  
  static TextStyle subtitleText = TextStyle(
    fontSize: subtitleSize,
    color: greyColor,
  );
  
  static TextStyle bodyText = TextStyle(
    fontSize: bodySize,
    color: darkColor,
  );
  
  static TextStyle captionText = TextStyle(
    fontSize: captionSize,
    color: greyColor,
  );
  
  static TextStyle buttonText = TextStyle(
    fontSize: buttonTextSize,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  
  static TextStyle linkText = TextStyle(
    fontSize: bodySize,
    color: primaryColor,
    fontWeight: FontWeight.bold,
  );
  
  // InputDecoration
  static InputDecoration textInputDecoration(String label, IconData prefixIcon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: darkColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: primaryColor, width: borderWidth),
      ),
      prefixIcon: Icon(prefixIcon, color: primaryColor),
    );
  }
  
  // ButtonStyle
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonPrimaryColor,
    foregroundColor: buttonTextColor,
    minimumSize: const Size(buttonMinWidth, buttonHeight),
    padding: const EdgeInsets.symmetric(
      vertical: buttonPaddingVertical,
      horizontal: buttonPaddingHorizontal,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(buttonBorderRadius),
    ),
    elevation: 0,
  );
  
  // ButtonStyle secundario
  static ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonSecondaryColor,
    foregroundColor: buttonTextColor,
    minimumSize: const Size(buttonMinWidth, buttonHeight),
    padding: const EdgeInsets.symmetric(
      vertical: buttonPaddingVertical,
      horizontal: buttonPaddingHorizontal,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(buttonBorderRadius),
    ),
    elevation: 0,
  );
  
  // ButtonStyle deshabilitado
  static ButtonStyle disabledButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: buttonDisabledColor,
    foregroundColor: buttonDisabledTextColor,
    minimumSize: const Size(buttonMinWidth, buttonHeight),
    padding: const EdgeInsets.symmetric(
      vertical: buttonPaddingVertical,
      horizontal: buttonPaddingHorizontal,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(buttonBorderRadius),
    ),
    elevation: 0,
  );
  
  // Gradiente de fondo para login
  static const LinearGradient loginBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      white,
      lightSkyBlue,
      skyBlue,
    ],
    stops: [0.0, 0.5, 1.0],
  );
}