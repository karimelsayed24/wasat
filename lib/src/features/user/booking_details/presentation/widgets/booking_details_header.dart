part of '../imports/view_imports.dart';

/// Service header card (white card recipe): thumbnail/avatar + service title,
/// provider row, description and a status chip — matches "متابعة الطلب".
class _OrderServiceHeader extends StatelessWidget {
  const _OrderServiceHeader({required this.booking});

  final BookingEntity booking;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppCircular.r16),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  booking.serviceTitle,
                  style: context.textStyle.s18.bold.setMainTextColor,
                ),
              ),
              12.szW,
              _OrderStatusChip(status: booking.status),
            ],
          ),
          12.szH,
          _OrderProviderRow(
            providerName: booking.providerName,
            thumbnail: booking.thumbnail,
          ),
          14.szH,
          Text(
            booking.serviceDescription,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.neutral600,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

/// Status chip — soft tint background, accent text, fully rounded.
class _OrderStatusChip extends StatelessWidget {
  const _OrderStatusChip({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: status.softColor,
        borderRadius: BorderRadius.circular(AppCircular.r20),
      ),
      child: Text(
        status.labelKey.tr(),
        style: context.textStyle.s11.semiBold.copyWith(
          color: status.accentColor,
        ),
      ),
    );
  }
}

/// Small avatar (thumbnail or initial) + provider name row.
class _OrderProviderRow extends StatelessWidget {
  const _OrderProviderRow({required this.providerName, this.thumbnail});

  final String providerName;
  final String? thumbnail;

  String get _initial =>
      providerName.trim().isEmpty ? '?' : providerName.trim().characters.first;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipOval(
          child: SizedBox(
            width: 30.r,
            height: 30.r,
            child: thumbnail != null
                ? CachedImage(
                    url: thumbnail!,
                    fit: BoxFit.cover,
                    width: 30.r,
                    height: 30.r,
                    onTap: () {},
                  )
                : ColoredBox(
                    color: AppColors.primary50,
                    child: Center(
                      child: Text(
                        _initial,
                        style: context.textStyle.s12.bold.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
        8.szW,
        Text(
          providerName,
          style: context.textStyle.s13.medium.copyWith(
            color: AppColors.neutral800,
          ),
        ),
      ],
    );
  }
}
