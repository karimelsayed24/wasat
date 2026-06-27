part of '../imports/view_imports.dart';

/// Pill segmented control used to switch the login method (phone / email).
class _AuthSegmented extends StatelessWidget {
  const _AuthSegmented({
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.r),
      decoration: BoxDecoration(
        color: AppColors.greyLightActive,
        borderRadius: BorderRadius.circular(AppCircular.r12),
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final isOn = i == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 42.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isOn ? AppColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppCircular.r10),
                  boxShadow: isOn ? [AppColors.containerShadow] : null,
                ),
                child: Text(
                  labels[i],
                  style: context.textStyle.s14.medium.copyWith(
                    color: isOn ? AppColors.primary : AppColors.greyDark,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
