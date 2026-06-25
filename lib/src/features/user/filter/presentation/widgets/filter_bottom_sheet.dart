import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  static Future<String?> show(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final Set<String> _selected = {'closest'};

  void _toggle(String id) {
    setState(() {
      if (_selected.contains(id)) {
        _selected.remove(id);
      } else {
        _selected.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final options = [
      _FilterOption('closest', LocaleKeys.filterOptionClosest),
      _FilterOption('high', LocaleKeys.filterOptionHighestPrice),
      _FilterOption('low', LocaleKeys.filterOptionLowestPrice),
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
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
              LocaleKeys.filterSheetTitle,
              style: context.textStyle.s14.bold.setMainTextColor,
            ),
          ),
          6.szH,
          Center(
            child: Text(
              LocaleKeys.filterSheetSubtitle,
              textAlign: TextAlign.center,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.greyDarkActive,
              ),
            ),
          ),
          18.szH,
          for (final opt in options)
            _OptionRow(
              option: opt,
              selected: _selected.contains(opt.id),
              onTap: () => _toggle(opt.id),
            ),
        ],
      ),
    );
  }
}

class _FilterOption {
  final String id;
  final String label;
  const _FilterOption(this.id, this.label);
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final _FilterOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            Container(
              width: 18.r,
              height: 18.r,
              decoration: BoxDecoration(
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.grey2,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(4.r),
                color: selected ? AppColors.primary : Colors.transparent,
              ),
              child: selected
                  ? Icon(Icons.check, size: 12.r, color: AppColors.white)
                  : null,
            ),
            const Spacer(),
            Text(
              option.label,
              style: context.textStyle.s13.medium.setMainTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
