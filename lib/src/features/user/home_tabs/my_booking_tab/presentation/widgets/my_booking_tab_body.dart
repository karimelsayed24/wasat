part of '../imports/view_imports.dart';

class _MyBookingTabBody extends StatefulWidget {
  const _MyBookingTabBody();

  @override
  State<_MyBookingTabBody> createState() => _MyBookingTabBodyState();
}

class _MyBookingTabBodyState extends State<_MyBookingTabBody> {
  int _selectedTab = 0;
  int _completedSubtab = 0;

  static const int _completedTabIndex = 3;

  static const List<BookingStatus?> _tabFilters = [
    BookingStatus.pending,
    BookingStatus.approvedPendingPayment,
    BookingStatus.current,
    BookingStatus.completed,
  ];

  @override
  Widget build(BuildContext context) {
    final all = BookingEntity.mockData;
    final filter = _tabFilters[_selectedTab];
    final filtered = _selectedTab == _completedTabIndex
        ? all.where((b) =>
            b.status ==
            (_completedSubtab == 0
                ? BookingStatus.cancelled
                : BookingStatus.completed)).toList()
        : all.where((b) => b.status == filter).toList();

    return Stack(
      children: [
        Column(
          children: [
            _MyBookingHeader(
              onFilterTap: () => FilterBottomSheet.show(context),
            ),
            18.szH,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _MyBookingTabChips(
                selected: _selectedTab,
                onSelected: (i) => setState(() => _selectedTab = i),
              ),
            ),
            if (_selectedTab == _completedTabIndex) ...[
              14.szH,
              _MyBookingCompletedSubtabs(
                selected: _completedSubtab,
                onSelected: (i) => setState(() => _completedSubtab = i),
              ),
            ],
            16.szH,
            Expanded(
              child: filtered.isEmpty
                  ? const _EmptyBookings()
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 100.h),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => 12.szH,
                      itemBuilder: (_, i) =>
                          _MyBookingCard(booking: filtered[i]),
                    ),
            ),
          ],
        ),
       
      ],
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  const _EmptyBookings();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80.r,
            height: 80.r,
            decoration: const BoxDecoration(
              color: AppColors.primary50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.event_busy_outlined,
              size: 40.r,
              color: AppColors.primary,
            ),
          ),
          18.szH,
          Text(
            LocaleKeys.myBookingEmptyTitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s14.bold.setMainTextColor,
          ),
          8.szH,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Text(
              LocaleKeys.myBookingEmptyDesc,
              textAlign: TextAlign.center,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.greyDarkActive,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
