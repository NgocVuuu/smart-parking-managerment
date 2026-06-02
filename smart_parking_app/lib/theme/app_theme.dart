import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Bảng màu lấy cảm hứng từ ảnh thiết kế (Deep Purple / Indigo / Glassmorphism)
  static const Color background = Color(0xFF1B1B3A); // Nền tím đen sâu
  static const Color cardColor = Color(0xFF2E2A5D); // Màu card tím sẫm
  static const Color cardColorLight = Color(0xFF3E397A); // Màu nền input
  static const Color accent1 = Color(0xFF8B5CF6); // Tím sáng (Violet)
  static const Color accent2 = Color(0xFFD946EF); // Hồng tím (Fuchsia)
  static const Color textMain = Color(0xFFFFFFFF); // Trắng tinh
  static const Color textMuted = Color(0xFFA5A3D0); // Tím nhạt
  
  // Status Colors (Vẫn giữ cho KPI xe cộ, nhưng làm dịu đi để hợp với nền tím)
  static const Color okColor = Color(0xFF34D399); // Xanh ngọc
  static const Color warnColor = Color(0xFFFBBF24); // Vàng
  static const Color badColor = Color(0xFFFB7185); // Đỏ hồng

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: accent1,
      colorScheme: const ColorScheme.dark(
        primary: accent1,
        secondary: accent2,
        surface: cardColor,
        background: background,
        error: badColor,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.poppins(color: textMain, fontWeight: FontWeight.w700),
        displayMedium: GoogleFonts.poppins(color: textMain, fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.poppins(color: textMain),
        bodyMedium: GoogleFonts.poppins(color: textMuted),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textMain),
        titleTextStyle: TextStyle(color: textMain, fontSize: 20, fontWeight: FontWeight.w600),
      ),
      cardTheme: const CardThemeData(
        color: cardColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)), // Bo góc tròn hơn giống ảnh
        ),
        elevation: 12,
        shadowColor: Colors.black45,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColorLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: accent1, width: 2),
        ),
        labelStyle: const TextStyle(color: textMuted),
        hintStyle: const TextStyle(color: textMuted),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent1,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
          elevation: 8,
          shadowColor: accent1.withOpacity(0.5),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent1,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 10,
      ),
    );
  }
}
