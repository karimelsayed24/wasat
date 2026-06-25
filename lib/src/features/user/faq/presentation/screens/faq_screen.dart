import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';

class _FaqEntity {
  final int number;
  final String userName;
  final String date;
  final String time;
  final String question;
  final int repliesCount;

  const _FaqEntity({
    required this.number,
    required this.userName,
    required this.date,
    required this.time,
    required this.question,
    required this.repliesCount,
  });
}

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    final items = [
      _FaqEntity(
        number: 1,
        userName: LocaleKeys.faqUserAhmedSample,
        date: LocaleKeys.faqDateSample,
        time: '10:30 ${LocaleKeys.timePeriodAm}',
        question: LocaleKeys.faqQuestionSample,
        repliesCount: 3,
      ),
    ];
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  12.szH,
                  Row(
                    children: [
                      const Spacer(),
                      Column(
                        children: [
                          Text(
                            LocaleKeys.faqScreenTitle,
                            style:
                                context.textStyle.s14.bold.setPrimaryColor,
                          ),
                          4.szH,
                          Text(
                            LocaleKeys.faqSubtitle,
                            style: context.textStyle.s11.regular.copyWith(
                              color: AppColors.greyDarkActive,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => Go.back(),
                        behavior: HitTestBehavior.opaque,
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 18.r,
                          color: AppColors.main,
                        ),
                      ),
                    ],
                  ),
                  18.szH,
                  Expanded(
                    child: ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) => 10.szH,
                      itemBuilder: (_, i) => _FaqCard(item: items[i]),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20.h,
              left: 18.w,
              child: GestureDetector(
                onTap: () {},
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Icon(
                    Icons.add,
                    size: 22.r,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqCard extends StatelessWidget {
  const _FaqCard({required this.item});
  final _FaqEntity item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey1, width: 0.6),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.time,
                          style: context.textStyle.s10.regular.copyWith(
                            color: AppColors.greyDarkActive,
                          ),
                        ),
                        4.szW,
                        Icon(
                          Icons.access_time,
                          size: 12.r,
                          color: AppColors.greyDarkActive,
                        ),
                        6.szW,
                        Text(
                          item.date,
                          style: context.textStyle.s10.regular.copyWith(
                            color: AppColors.greyDarkActive,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      '${item.number}- ${item.userName}',
                      style: context.textStyle.s12.bold.setMainTextColor,
                    ),
                    6.szW,
                    Container(
                      width: 24.r,
                      height: 24.r,
                      decoration: BoxDecoration(
                        color: AppColors.primary50,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(
                        Icons.person_outline,
                        size: 14.r,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                10.szH,
                Text(
                  item.question,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s11.regular.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(8.r),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 18.r,
                  color: AppColors.primary,
                ),
                const Spacer(),
                Text(
                  '${item.repliesCount} ${LocaleKeys.faqRepliesCount}',
                  style: context.textStyle.s12.medium.setPrimaryColor,
                ),
                6.szW,
                Icon(
                  Icons.chat_bubble_outline,
                  size: 14.r,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
