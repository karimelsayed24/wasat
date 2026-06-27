part of '../imports/view_imports.dart';

/// Horizontally scrollable filter bar built from [OrderTab.all].
/// Holds the selected index and reports changes via [onChanged].
class _MyBookingTabChips extends StatefulWidget {
  const _MyBookingTabChips({required this.onChanged});

  /// Called with the tab's [BookingStatus] filter (null = "all").
  final ValueChanged<BookingStatus?> onChanged;

  @override
  State<_MyBookingTabChips> createState() => _MyBookingTabChipsState();
}

class _MyBookingTabChipsState extends State<_MyBookingTabChips> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tabs = OrderTab.all;
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => 8.szW,
        itemBuilder: (_, i) => _FilterPill(
          label: tabs[i].labelKey,
          selected: i == _selectedIndex,
          onTap: () {
            if (i == _selectedIndex) return;
            setState(() => _selectedIndex = i);
            widget.onChanged(tabs[i].status);
          },
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 18.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r20),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ]
              : null,
        ),
        child: Text(
          label.tr(),
          style: context.textStyle.s13.medium.copyWith(
            color: selected ? AppColors.white : AppColors.neutral600,
          ),
        ),
      ),
    );
  }
}
