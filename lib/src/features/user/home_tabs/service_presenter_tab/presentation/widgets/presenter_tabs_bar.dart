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
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: tabs.length,
        separatorBuilder: (_, _) => 8.szW,
        itemBuilder: (_, i) => _PresenterTabChip(
          title: tabs[i].title,
          isActive: i == selectedIndex,
          onTap: () => onChanged(i),
        ),
      ),
    );
  }
}

class _PresenterTabChip extends StatelessWidget {
  const _PresenterTabChip({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  final String title;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r20),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.border,
          ),
          boxShadow: isActive ? [AppColors.containerShadow] : null,
        ),
        child: Text(
          title,
          style: context.textStyle.s12.medium.copyWith(
            color: isActive ? AppColors.white : AppColors.neutral600,
          ),
        ),
      ),
    );
  }
}
