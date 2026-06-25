part of '../imports/view_imports.dart';

class _PresenterTabsBar extends StatelessWidget {
  const _PresenterTabsBar({
    required this.selectedIndex,
    required this.onChanged,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tabs = PresenterCategoryTab.tabs;
    return SizedBox(
      height: 32.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        separatorBuilder: (_, _) => 8.szW,
        itemBuilder: (_, i) {
          final isActive = i == selectedIndex;
          return GestureDetector(
            onTap: () => onChanged(i),
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary50 : Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                tabs[i].title,
                style: context.textStyle.s12.medium.copyWith(
                  color: isActive
                      ? AppColors.primary
                      : AppColors.greyDarkActive,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
