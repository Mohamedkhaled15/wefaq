import 'package:wesall_app/core/ui/flutter_material.dart';

/// Wefaq (وفاق) brand palette, lifted from the Figma UI kit.
///
/// The design is built on a warm cream canvas, plum ink surfaces and a peach
/// accent. Legacy screens read the same values through `MyTheme`, so there is a
/// single source of truth while the Redux tree is migrated.
abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFF5B2A5E);
  static const Color primaryLight = Color(0xFF7B4A7E);

  /// Plum lifted for dark surfaces. `primaryLight` is a *fill* tone and only
  /// reaches ~2.4:1 against `darkBackground`; text, icons and filled actions
  /// need this lighter tint to stay legible.
  static const Color primaryOnDark = Color(0xFFD3ADDA);
  static const Color accent = Color(0xFFD98A6C);
  static const Color premium = Color(0xFFE3A857);

  // Semantic
  static const Color success = Color(0xFF2E9E6B);
  static const Color error = Color(0xFFD14343);
  static const Color warning = Color(0xFFE3A857);
  static const Color info = Color(0xFF4285F4);

  // Light surfaces
  static const Color lightBackground = Color(0xFFFBF7F4);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1E4F0);
  static const Color lightBorder = Color(0xFFEADBC8);
  static const Color lightTextPrimary = Color(0xFF231A24);
  static const Color lightTextSecondary = Color(0xFF6E6170);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF171018);
  static const Color darkSurface = Color(0xFF211A22);
  static const Color darkSurfaceVariant = Color(0xFF2C232D);
  static const Color darkBorder = Color(0xFF3B303C);
  static const Color darkTextPrimary = Color(0xFFF8F3F0);
  static const Color darkTextSecondary = Color(0xFFC9BFC7);

  // Neutrals kept for legacy widgets
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color solitude = Color(0xFFF1E4F0);
  static const Color zircon = Color(0xFFEADBC8);
  static const Color lightGrey = Color(0xFFD6CDD4);
  static const Color gullGrey = Color(0xFFA99CA9);
  static const Color stormGrey = Color(0xFF6E6170);
  static const Color arsenic = Color(0xFF231A24);

  // Figma brand palette (Wefaq UI kit)
  static const Color brandPlum = Color(0xFF5B2A5E);
  static const Color brandPeach = Color(0xFFD98A6C);
  static const Color brandCream = Color(0xFFFBF7F4);
  static const Color brandLavender = Color(0xFFF1E4F0);
  static const Color brandSand = Color(0xFFEADBC8);
  static const Color brandInk = Color(0xFF231A24);

  // Figma surfaces and hairlines
  static const Color hairline = Color(0xFFF0E6DF);
  static const Color tile = Color(0xFFF7F1EA);
  static const Color goldInk = Color(0xFF94661F);
  static const Color peachTint = Color(0xFFFBE9E1);
  static const Color plumTint = Color(0xFFF3E7F2);

  // Brand gradient
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );

  /// Deep plum gradient used by premium membership banners.
  static const LinearGradient plumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6B3468), primary],
  );

  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x1F5B2A5E), Color(0x00FFFFFF)],
  );
}
