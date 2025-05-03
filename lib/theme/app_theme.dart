import 'package:flutter/material.dart';

class AppTheme {
  // Nova paleta de cores (com base na imagem fornecida)
  static const Color scaffoldBg = Color(0xFF192230); // fundo geral
  static const Color primary    = Color(0xFFFDCF00); // destaque (amarelo)
  static const Color secondary  = Color(0xFFF6A403); // ações secundárias (laranja)
  static const Color surface    = Color(0xFF2C2F38); // cards, appBar etc.
  static const Color surfaceVariant = Color(0xFF3D474C); // variação para cards secundários
  static const Color textPrimary = Color(0xFFE2E2E2); // texto principal
  static const Color textSecondary = Color(0xFFCCCCCC); // texto mais fraco

  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: scaffoldBg,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      elevation: 0,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: surfaceVariant,
      selectedColor: secondary,
      disabledColor: surface,
      labelStyle: const TextStyle(color: textPrimary),
      secondaryLabelStyle: const TextStyle(color: textPrimary),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
      brightness: Brightness.dark,
    ),

    textTheme: const TextTheme(
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: textSecondary,
      ),
    ),

    useMaterial3: true,
  );
}
