part of '../imports/view_imports.dart';

class _MyBookingTabBody extends StatefulWidget {
  const _MyBookingTabBody();

  @override
  State<_MyBookingTabBody> createState() => _MyBookingTabBodyState();
}

class _MyBookingTabBodyState extends State<_MyBookingTabBody> {
  /// Currently selected status filter (null = show all orders).
  BookingStatus? _filter;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _MyBookingHeader(),
        16.szH,
        _MyBookingTabChips(
          onChanged: (status) => setState(() => _filter = status),
        ),
        16.szH,
        Expanded(
          child: ValueListenableBuilder<List<BookingEntity>>(
            valueListenable: OrdersStore.instance.orders,
            builder: (context, all, _) {
              final filtered = _filter == null
                  ? all
                  : all.where((b) => b.status == _filter).toList();
              if (filtered.isEmpty) return const _EmptyBookings();
              return ListView.separated(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 100.h),
                itemCount: filtered.length,
                separatorBuilder: (_, _) => 12.szH,
                itemBuilder: (_, i) => _MyBookingCard(booking: filtered[i]),
              );
            },
          ),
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
            width: 96.r,
            height: 96.r,
            decoration: BoxDecoration(
              color: AppColors.primary50,
              borderRadius: BorderRadius.circular(AppCircular.r20 + 4),
            ),
            child: Center(
              child: Container(
                width: 64.r,
                height: 64.r,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.event_busy_rounded,
                    size: 32.r,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          20.szH,
          Text(
            LocaleKeys.myBookingEmptyTitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s16.bold.setMainTextColor,
          ),
          8.szH,
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 40.w),
            child: Text(
              LocaleKeys.myBookingEmptyDesc,
              textAlign: TextAlign.center,
              style: context.textStyle.s13.regular.copyWith(
                color: AppColors.neutral600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
