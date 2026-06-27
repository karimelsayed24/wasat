part of '../imports/view_imports.dart';

/// Provider home section: incoming NEW order requests to quote. Tapping one
/// opens its details (where the provider sends a milestone price offer).
class _HomeProviderRequestsSection extends StatelessWidget {
  const _HomeProviderRequestsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(title: LocaleKeys.homeNewRequests),
          14.szH,
          ValueListenableBuilder<List<BookingEntity>>(
            valueListenable: OrdersStore.instance.orders,
            builder: (context, orders, _) {
              final requests = orders
                  .where((o) => o.status == BookingStatus.pending)
                  .toList();
              if (requests.isEmpty) {
                return const _NoRequests();
              }
              return Column(
                children: [
                  for (var i = 0; i < requests.length; i++) ...[
                    _RequestCard(order: requests[i]),
                    if (i != requests.length - 1) 12.szH,
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.order});

  final BookingEntity order;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Go.to(BookingDetailsScreen(booking: order)),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(AppPadding.pW16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppCircular.r16),
          border: Border.all(color: AppColors.border),
          boxShadow: [AppColors.containerShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    borderRadius: BorderRadius.circular(AppCircular.r20),
                  ),
                  child: Text(
                    LocaleKeys.myBookingsTabNew,
                    style: context.textStyle.s11.medium.copyWith(
                      color: AppColors.primary700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  order.date,
                  style: context.textStyle.s11.regular.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ],
            ),
            12.szH,
            Text(
              order.serviceTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.s15.bold.setMainTextColor,
            ),
            6.szH,
            Text(
              order.serviceDescription,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.neutral600,
                height: 1.5,
              ),
            ),
            14.szH,
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 10.h),
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.circular(AppCircular.r12),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.local_offer_rounded,
                    size: 16.r,
                    color: AppColors.white,
                  ),
                  6.szW,
                  Text(
                    LocaleKeys.offerCreateTitle,
                    style: context.textStyle.s13.bold.setWhiteColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoRequests extends StatelessWidget {
  const _NoRequests();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 30.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(
            Icons.inbox_rounded,
            size: 36.r,
            color: AppColors.neutral400,
          ),
          10.szH,
          Text(
            LocaleKeys.homeNoNewRequests,
            style: context.textStyle.s13.regular.copyWith(
              color: AppColors.neutral600,
            ),
          ),
        ],
      ),
    );
  }
}
