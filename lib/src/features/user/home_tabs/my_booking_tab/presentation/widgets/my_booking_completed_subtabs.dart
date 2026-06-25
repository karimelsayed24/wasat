part of '../imports/view_imports.dart';

class _MyBookingCompletedSubtabs extends StatelessWidget {
  const _MyBookingCompletedSubtabs({
    required this.selected,
    required this.onSelected,
  });

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          const Spacer(),
          _SubtabText(
            label: LocaleKeys.myBookingsSubtabCancelled,
            selected: selected == 0,
            onTap: () => onSelected(0),
          ),
          20.szW,
          _SubtabText(
            label: LocaleKeys.myBookingsSubtabCompleted,
            selected: selected == 1,
            onTap: () => onSelected(1),
          ),
        ],
      ),
    );
  }
}

class _SubtabText extends StatelessWidget {
  const _SubtabText({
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
      child: Text(
        label,
        style: context.textStyle.s12.medium.copyWith(
          color: selected ? AppColors.primary700 : const Color(0xFF78839C),
          decoration: selected ? TextDecoration.underline : null,
          decorationColor: AppColors.primary700,
        ),
      ),
    );
  }
}
