part of 'config_imports.dart';

class AppColors {
  // ── Wasat brand identity (signature red + ink) ──
  static const Color main = Color(0xFF16161B); // ink — headings & dark surfaces
  static const Color primary = Color(0xFFE2342E); // brand red
  static const Color secondary = Color(0xFFC81E3A); // deep red
  static const Color third = Color(0xFF991228); // darker red
  static const Color forth = Color(0xFFFF6258); // bright red
  static const Color hintText = Color(0xFF9A9AA3);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color buttonColor = Color(0xFFE2342E);
  static const Color buttonText = Color(0xFFF7F7F8);

  static const Color scaffoldBackground = Color(0xFFF5F5F6);
  static const Color border = Color(0xFFE7E7EB);
  static const Color activeBorder = Color(0xFFE2342E);
  static const Color error = Color(0xFFDC2626);

  static const Color grey1 = Color(0xFFE7E7EB);
  static const Color grey2 = Color(0xFFC7C7CF);

  static const Color primary50 = Color(0xFFFCE8E7);
  static const Color primary100 = Color(0xFFFAD2CF);
  static const Color primary200 = Color(0xFFF3A8A3);
  static const Color primary300 = Color(0xFFEC7B73);
  static const Color primary400 = Color(0xFFE85049);
  static const Color primary500 = Color(0xFFE2342E);
  static const Color primary600 = Color(0xFFCB2422);
  static const Color primary700 = Color(0xFFA81C24);
  static const Color primary800 = Color(0xFF7E151B);
  static const Color primary900 = Color(0xFF5A0F13);

  static const Color secondary50 = Color(0xFFFBE6EA);
  static const Color secondary300 = Color(0xFFE08A99);
  static const Color secondary400 = Color(0xFFD55C72);
  static const Color secondary600 = Color(0xFFC81E3A);
  static const Color secondary700 = Color(0xFFA8172F);
  static const Color secondary800 = Color(0xFF991228);

  static const Color neutral50 = Color(0xFFF5F5F6);
  static const Color neutral100 = Color(0xFFE7E7EB);
  static const Color neutral400 = Color(0xFF9A9AA3);
  static const Color neutral600 = Color(0xFF5B5B64);
  static const Color neutral700 = Color(0xFF3D3D45);
  static const Color neutral800 = Color(0xFF26262C);
  static const Color neutral900 = Color(0xFF16161B);

  static const Color greyLight = Color(0xFFFAFAFB);
  static const Color greyLightHover = Color(0xFFF5F5F6);
  static const Color greyLightActive = Color(0xFFEDEDEF);
  static const Color greyNormal = Color(0xFFC7C7CF);
  static const Color greyDark = Color(0xFF9A9AA3);
  static const Color greyDarkHover = Color(0xFF74747D);
  static const Color greyDarkActive = Color(0xFF5B5B64);
  static const Color greyDarker = Color(0xFF44444C);

  static const Color success = Color(0xFF1E9E63);
  static const Color warning = Color(0xFFD2922A);
  static const Color errorHover = Color(0xFFC81E3A);
  static const Color errorBackground = Color(0xFFFCE8E7);

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFF16161B), Color(0xFFCB2422), Color(0xFFE2342E)],
    stops: [0.0, 0.55, 1.0],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
  );
  static const LinearGradient disableGradient = LinearGradient(
    colors: [grey1, grey2],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  // Immersive hero gradient used on splash / onboarding / login.
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFFFF6258), Color(0xFFE2342E), Color(0xFF16161B)],
    stops: [0.0, 0.4, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static BoxShadow containerShadow = BoxShadow(
    color: const Color(0xFF16161B).withValues(alpha: 0.06),
    offset: const Offset(0, 8),
    blurRadius: 24.0,
    spreadRadius: 0.0,
  );
}

extension ColorExtension on Color {
  bool get isDark => computeLuminance() < 0.5;
}

class AppColorsWithDarkMode {
  static const Color main = Color(0xFF16161B);
  static const Color primary = Color(0xFFE2342E);
  static const Color secondary = Color(0xFFC81E3A);
  static const Color third = Color(0xFF991228);
  static const Color forth = Color(0xFFFF6258);
  static const Color hintText = Color(0xFF9A9AA3);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color buttonColor = Color(0xFFE2342E);
  static const Color buttonText = Color(0xFFF7F7F8);

  static const Color scaffoldBackground = Color(0xFFF5F5F6);
  static const Color border = Color(0xFFE7E7EB);
  static const Color activeBorder = Color(0xFFE2342E);
  static const Color error = Color(0xFFDC2626);

  static const Color grey1 = Color(0xFFE7E7EB);
  static const Color grey2 = Color(0xFFC7C7CF);

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFFE2342E), Color(0xFFFF6258)],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );
  static const LinearGradient disableGradient = LinearGradient(
    colors: [grey1, grey2],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static BoxShadow containerShadow = BoxShadow(
    color: const Color(0xFF16161B).withValues(alpha: 0.06),
    offset: const Offset(0, 8),
    blurRadius: 24.0,
    spreadRadius: 0.0,
  );
}
