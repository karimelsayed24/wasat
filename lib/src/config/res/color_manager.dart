part of 'config_imports.dart';

class AppColors {
  // ── Wasat brand identity (emerald / teal) ──
  static const Color main = Color(0xFF0E1726); // ink — dark surfaces & headings
  static const Color primary = Color(0xFF0FA37F); // brand green
  static const Color secondary = Color(0xFF0E5A47); // deep teal
  static const Color third = Color(0xFF103A2F); // darker teal
  static const Color forth = Color(0xFF13B98C); // bright brand
  static const Color hintText = Color(0xFF6B7787);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color buttonColor = Color(0xFF0FA37F);
  static const Color buttonText = Color(0xFFF7F7F8);

  static const Color scaffoldBackground = Color(0xFFF5F7F8);
  static const Color border = Color(0xFFECEFF2);
  static const Color activeBorder = Color(0xFF0FA37F);
  static const Color error = Color(0xFFEF4444);

  static const Color grey1 = Color(0xFFE5E7EA);
  static const Color grey2 = Color(0xFFC5CAD0);

  static const Color primary50 = Color(0xFFE6F7F0);
  static const Color primary100 = Color(0xFFC7EFE0);
  static const Color primary200 = Color(0xFF93E0C4);
  static const Color primary300 = Color(0xFF5FD0A8);
  static const Color primary400 = Color(0xFF2DB98C);
  static const Color primary500 = Color(0xFF0FA37F);
  static const Color primary600 = Color(0xFF0B8E6E);
  static const Color primary700 = Color(0xFF0B7E62);
  static const Color primary800 = Color(0xFF0A6450);
  static const Color primary900 = Color(0xFF073B30);

  static const Color secondary50 = Color(0xFFE9F2EF);
  static const Color secondary300 = Color(0xFF7FB6A6);
  static const Color secondary400 = Color(0xFF4E9684);
  static const Color secondary600 = Color(0xFF1F6E5A);
  static const Color secondary700 = Color(0xFF155443);
  static const Color secondary800 = Color(0xFF103A2F);

  static const Color neutral50 = Color(0xFFF2F4F6);
  static const Color neutral100 = Color(0xFFE5E8EC);
  static const Color neutral400 = Color(0xFF98A0AB);
  static const Color neutral600 = Color(0xFF6B7787);
  static const Color neutral700 = Color(0xFF4B5563);
  static const Color neutral800 = Color(0xFF2A3340);
  static const Color neutral900 = Color(0xFF0E1726);

  static const Color greyLight = Color(0xFFF9FAFB);
  static const Color greyLightHover = Color(0xFFF4F6F7);
  static const Color greyLightActive = Color(0xFFEDEFF2);
  static const Color greyNormal = Color(0xFFC5CAD0);
  static const Color greyDark = Color(0xFF959BA3);
  static const Color greyDarkHover = Color(0xFF777E87);
  static const Color greyDarkActive = Color(0xFF5A616B);
  static const Color greyDarker = Color(0xFF464C54);

  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF6A623);
  static const Color errorHover = Color(0xFFDC2626);
  static const Color errorBackground = Color(0xFFFDE2E1);

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFF0B7E62), Color(0xFF13B98C)],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );
  static const LinearGradient disableGradient = LinearGradient(
    colors: [grey1, grey2],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static BoxShadow containerShadow = BoxShadow(
    color: const Color(0xFF0E1726).withValues(alpha: 0.06),
    offset: const Offset(0, 8),
    blurRadius: 24.0,
    spreadRadius: 0.0,
  );
}

extension ColorExtension on Color {
  bool get isDark => computeLuminance() < 0.5;
}

class AppColorsWithDarkMode {
  static const Color main = Color(0xFF0E1726);
  static const Color primary = Color(0xFF0FA37F);
  static const Color secondary = Color(0xFF0E5A47);
  static const Color third = Color(0xFF103A2F);
  static const Color forth = Color(0xFF13B98C);
  static const Color hintText = Color(0xFF6B7787);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color buttonColor = Color(0xFF0FA37F);
  static const Color buttonText = Color(0xFFF7F7F8);

  static const Color scaffoldBackground = Color(0xFFF5F7F8);
  static const Color border = Color(0xFFECEFF2);
  static const Color activeBorder = Color(0xFF0FA37F);
  static const Color error = Color(0xFFEF4444);

  static const Color grey1 = Color(0xFFE5E7EA);
  static const Color grey2 = Color(0xFFC5CAD0);

  static const LinearGradient gradient = LinearGradient(
    colors: [Color(0xFF0B7E62), Color(0xFF13B98C)],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );
  static const LinearGradient disableGradient = LinearGradient(
    colors: [grey1, grey2],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static BoxShadow containerShadow = BoxShadow(
    color: const Color(0xFF0E1726).withValues(alpha: 0.06),
    offset: const Offset(0, 8),
    blurRadius: 24.0,
    spreadRadius: 0.0,
  );
}
