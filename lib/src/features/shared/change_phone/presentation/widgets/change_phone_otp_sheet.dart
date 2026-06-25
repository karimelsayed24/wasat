import 'dart:async';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';

class ChangePhoneOtpSheet extends StatefulWidget {
  const ChangePhoneOtpSheet({
    super.key,
    required this.subtitle,
    required this.onConfirm,
  });

  final String subtitle;

  /// Called with the entered code. Return `true` to close the sheet
  /// (verification succeeded), `false` to keep it open.
  final Future<bool> Function(String code) onConfirm;

  static Future<void> show(
    BuildContext context, {
    required String subtitle,
    required Future<bool> Function(String code) onConfirm,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ChangePhoneOtpSheet(
          subtitle: subtitle,
          onConfirm: onConfirm,
        ),
      ),
    );
  }

  @override
  State<ChangePhoneOtpSheet> createState() => _ChangePhoneOtpSheetState();
}

class _ChangePhoneOtpSheetState extends State<ChangePhoneOtpSheet> {
  final _controller = TextEditingController();
  int _seconds = 152;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_seconds <= 0) {
        t.cancel();
        return;
      }
      setState(() => _seconds--);
    });
  }

  void _resend() {
    if (_seconds > 0) return;
    setState(() => _seconds = 152);
    _start();
  }

  String get _formatted {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final canResend = _seconds == 0;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 20.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            18.szH,
            Center(
              child: Text(
                LocaleKeys.authOtpTitle,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            10.szH,
            Center(
              child: Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            22.szH,
            Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Pinput(
                  length: 6,
                  controller: _controller,
                  defaultPinTheme: PinTheme(
                    width: 42.r,
                    height: 44.r,
                    textStyle: context.textStyle.s14.medium.setMainTextColor,
                    decoration: BoxDecoration(
                      color: AppColors.neutral50,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
            ),
            18.szH,
            Center(
              child: Text(
                _formatted,
                style: context.textStyle.s14.bold.copyWith(
                  color: const Color(0xFFE3BE43),
                ),
              ),
            ),
            12.szH,
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: canResend ? _resend : null,
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${LocaleKeys.authOtpDidNotReceive} ',
                      style: context.textStyle.s12.medium.copyWith(
                        color: AppColors.greyDarkActive,
                      ),
                    ),
                    TextSpan(
                      text: LocaleKeys.authOtpResend,
                      style: context.textStyle.s12.bold.copyWith(
                        decoration: TextDecoration.underline,
                        color: canResend ? AppColors.primary : AppColors.neutral400,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
            22.szH,
            LoadingButton(
              title: LocaleKeys.authConfirmButton,
              color: AppColors.main,
              borderRadius: 8.r,
              height: 46.h,
              onTap: () async {
                final success = await widget.onConfirm(_controller.text.trim());
                if (success && mounted) Go.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
