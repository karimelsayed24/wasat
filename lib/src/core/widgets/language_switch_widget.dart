import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../cubits/change_language_cubit.dart';
import '../../../models/change_language_params.dart';
import '../../config/language/languages.dart';
import '../helpers/helpers.dart';
import '../shared/cubits/user_cubit/user_cubit.dart';

class LanguageSwitchWidget extends StatelessWidget {
  const LanguageSwitchWidget({super.key});

  static const Color _trackColor = Color(0xFFEEEEEE);
  static const String _arFlag = 'assets/svg/app_svg/ar_flag.png';
  static const String _enFlag = 'assets/svg/app_svg/en_flag.png';

  /// Notify the backend of the preferred locale (authenticated users only).
  Future<void> _syncLocaleToBackend(Languages lang) async {
    if (!UserCubit.instance.isUserLoggedIn) return;
    final cubit = ChangeLanguageCubit();
    await cubit.changeLanguage(
      ChangeLanguageParams(
        device_id: await Helpers.getFcmToken(),
        device_type: Helpers.getDeviceType(),
        mac_address: '',
        preferred_locale: lang.languageCode,
      ),
    );
    await cubit.close();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Languages.currentLanguage == Languages.arabic;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        final newLang = isArabic ? Languages.english : Languages.arabic;
        Languages.setLocaleWithContext(context, newLang);
        _syncLocaleToBackend(newLang);
      },
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Container(
          width: 44.w,
          height: 24.h,
          padding: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: _trackColor,
            borderRadius: BorderRadius.circular(40.r),
          ),
          child: AnimatedAlign(
            alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: Container(
              width: 18.r,
              height: 18.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  isArabic ? _arFlag : _enFlag,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
