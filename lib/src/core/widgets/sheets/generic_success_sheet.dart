import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/res/config_imports.dart';
import '../../extensions/context_extension.dart';
import '../../extensions/text_style_extensions.dart';
import '../../extensions/widgets/sized_box_helper.dart';

class GenericSuccessSheet extends StatelessWidget {
  const GenericSuccessSheet({
    super.key,
    required this.title,
    this.description,
  });

  final String title;
  final String? description;

  static const String _gifPath = 'assets/svg/app_svg/correct.gif';

  static Future<void> show(
    BuildContext context, {
    required String title,
    String? description,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => GenericSuccessSheet(
        title: title,
        description: description,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 34.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28.r),
          topRight: Radius.circular(28.r),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 60.h,
              child: Image.asset(_gifPath, fit: BoxFit.contain),
            ),
            18.szH,
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyle.s14.bold.copyWith(
                color: AppColors.secondary700,
              ),
            ),
            if (description != null) ...[
              16.szH,
              Text(
                description!,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkHover,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
