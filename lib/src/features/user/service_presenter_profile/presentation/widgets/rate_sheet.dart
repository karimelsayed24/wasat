import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../home_tabs/service_presenter_tab/entity/presenter_entity.dart';

class RateSheet extends StatefulWidget {
  const RateSheet({super.key, required this.presenter});

  final PresenterEntity presenter;

  static Future<void> show(
    BuildContext context, {
    required PresenterEntity presenter,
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
        child: RateSheet(presenter: presenter),
      ),
    );
  }

  @override
  State<RateSheet> createState() => _RateSheetState();
}

class _RateSheetState extends State<RateSheet> {
  int _rating = 4;
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    Go.back();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 18.h),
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
            16.szH,
            Center(
              child: Text(
                LocaleKeys.rateSheetTitle,
                style: context.textStyle.s14.bold.setPrimaryColor,
              ),
            ),
            12.szH,
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.r),
                child: Container(
                  width: 48.r,
                  height: 36.r,
                  color: AppColors.grey1,
                  child: widget.presenter.imageUrl == null
                      ? Icon(
                          Icons.storefront,
                          size: 22.r,
                          color: AppColors.neutral400,
                        )
                      : Image.network(
                          widget.presenter.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.storefront,
                            size: 22.r,
                            color: AppColors.neutral400,
                          ),
                        ),
                ),
              ),
            ),
            8.szH,
            Center(
              child: Text(
                widget.presenter.name,
                style: context.textStyle.s12.medium.setMainTextColor,
              ),
            ),
            8.szH,
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (i) {
                  final filled = i < _rating;
                  return GestureDetector(
                    onTap: () => setState(() => _rating = i + 1),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: Icon(
                        filled ? Icons.star : Icons.star_border,
                        size: 22.r,
                        color: const Color(0xFFFFA800),
                      ),
                    ),
                  );
                }),
              ),
            ),
            18.szH,
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                LocaleKeys.rateSheetLabel,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            8.szH,
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.grey1, width: 0.8),
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: _controller,
                maxLines: 4,
                textAlign: TextAlign.right,
                style: context.textStyle.s12.regular,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: LocaleKeys.rateSheetHint,
                  hintStyle: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ),
            ),
            18.szH,
            GestureDetector(
              onTap: _submit,
              behavior: HitTestBehavior.opaque,
              child: Container(
                height: 46.h,
                decoration: BoxDecoration(
                  color: AppColors.main,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.sendButton,
                  style: context.textStyle.s14.bold.setWhiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
