import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/inner_app_bar.dart';
import '../../../home/entity/home_params.dart';
import '../widgets/booking_success_sheet.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key, required this.presenterName});

  final String presenterName;

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  int _selectedDate = 0;
  int _selectedTime = 0;
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final dates = <_DateOption>[
      _DateOption(
        weekday: LocaleKeys.weekdaySundayShort,
        day: '21',
        month: LocaleKeys.monthDecemberShort,
      ),
      _DateOption(
        weekday: LocaleKeys.weekdayWednesdayShort,
        day: '24',
        month: LocaleKeys.monthDecemberShort,
      ),
      _DateOption(
        weekday: LocaleKeys.weekdayTuesdayShort,
        day: '23',
        month: LocaleKeys.monthDecemberShort,
      ),
    ];
    final times = <String>[
      '09:00 ${LocaleKeys.timePeriodAm}',
      '02:00 ${LocaleKeys.timePeriodAm}',
      '01:00 ${LocaleKeys.timePeriodAm}',
      '10:00 ${LocaleKeys.timePeriodAm}',
      '10:00 ${LocaleKeys.timePeriodAm}',
      '10:00 ${LocaleKeys.timePeriodAm}',
      '11:00 ${LocaleKeys.timePeriodAm}',
      '11:00 ${LocaleKeys.timePeriodAm}',
      '11:00 ${LocaleKeys.timePeriodAm}',
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              12.szH,
              InnerAppBar(
                title: LocaleKeys.appointmentTitle,
                showSearch: true,
              ),
              16.szH,
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SectionHeader(
                        icon: Icons.calendar_today_outlined,
                        title: LocaleKeys.appointmentChooseSuitableDate,
                      ),
                      12.szH,
                      Row(
                        children: [
                          for (var i = 0; i < dates.length; i++) ...[
                            if (i > 0) 10.szW,
                            Expanded(
                              child: _DateCard(
                                option: dates[i],
                                selected: i == _selectedDate,
                                onTap: () =>
                                    setState(() => _selectedDate = i),
                              ),
                            ),
                          ],
                        ],
                      ),
                      18.szH,
                      _SectionHeader(
                        icon: Icons.access_time,
                        title: LocaleKeys.appointmentAvailableTimes,
                      ),
                      12.szH,
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: times.length,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 10.h,
                          crossAxisSpacing: 10.w,
                          childAspectRatio: 2.4,
                        ),
                        itemBuilder: (_, i) => _TimeChip(
                          label: times[i],
                          selected: i == _selectedTime,
                          onTap: () => setState(() => _selectedTime = i),
                        ),
                      ),
                      18.szH,
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          LocaleKeys.appointmentNotesLabel,
                          style: context.textStyle.s13.medium.setMainTextColor,
                        ),
                      ),
                      8.szH,
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.neutral50,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        child: TextField(
                          controller: _notesController,
                          maxLines: 3,
                          textAlign: TextAlign.right,
                          style: context.textStyle.s12.regular,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            hintText:
                                LocaleKeys.appointmentNotesOptionalHint,
                            hintStyle: context.textStyle.s12.regular.copyWith(
                              color: AppColors.neutral400,
                            ),
                          ),
                        ),
                      ),
                      14.szH,
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary50,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          children: [
                              Icon(
                              Icons.info_outline,
                              size: 16.r,
                              color: AppColors.primary,
                            ),
                             6.szW,
                            Expanded(
                              child: Text(
                                LocaleKeys.appointmentCancelPolicy,
                                textAlign: TextAlign.right,
                                style: context.textStyle.s11.regular.copyWith(
                                  color: AppColors.primary700,
                                ),
                              ),
                            ),
                           
                          
                          ],
                        ),
                      ),
                      18.szH,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 18.h),
                child: GestureDetector(
                  onTap: () async {
                    await BookingSuccessSheet.show(context);
                    if (!context.mounted) return;
                    Go.backToInitial();
                    HomeParams.instance.updateNavValue(0);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: AppColors.main,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      LocaleKeys.appointmentConfirmBooking,
                      style: context.textStyle.s14.bold.setWhiteColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateOption {
  final String weekday;
  final String day;
  final String month;
  const _DateOption({
    required this.weekday,
    required this.day,
    required this.month,
  });
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.icon, required this.title});
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16.r, color: AppColors.primary),
        6.szW,
        // const Spacer(),
        Text(
          title,
          style: context.textStyle.s13.medium.setPrimaryColor,
        ),
      ],
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });
  final _DateOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 78.h,
        decoration: BoxDecoration(
          color: selected ? AppColors.white : AppColors.neutral50,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.grey1,
            width: selected ? 1.4 : 0.8,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              option.weekday,
              style: context.textStyle.s11.medium.copyWith(
                color: selected ? AppColors.primary : AppColors.greyDarkActive,
              ),
            ),
            6.szH,
            Text(
              '${option.day} ${option.month}',
              style: context.textStyle.s12.bold.copyWith(
                color: selected ? AppColors.main : AppColors.greyDarkActive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? AppColors.primary50 : AppColors.white,
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.grey1,
            width: selected ? 1.2 : 0.8,
          ),
          borderRadius: BorderRadius.circular(6.r),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: context.textStyle.s11.medium.copyWith(
            color: selected ? AppColors.primary : AppColors.greyDarkActive,
          ),
        ),
      ),
    );
  }
}
