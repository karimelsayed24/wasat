part of '../../imports/view_imports.dart';

class _ComplainCardWidget extends StatelessWidget {
  const _ComplainCardWidget({required this.item});

  final ComplainEntity item;

  @override
  Widget build(BuildContext context) {
    final isProcessed = item.status == ComplainStatus.processed;
    final statusLabel = isProcessed
        ? LocaleKeys.complaintsProcessed
        : LocaleKeys.complaintsNew;

    return Container(
      padding: EdgeInsets.all(AppPadding.pW16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r16),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.number,
                  textAlign: TextAlign.start,
                  style: context.textStyle.s12.medium.copyWith(
                    color: AppColors.secondary800,
                  ),
                ),
                8.szH,
                Text(
                  item.description,
                  textAlign: TextAlign.start,
                  style: context.textStyle.s12.medium.copyWith(
                    color: AppColors.greyDarkActive,
                  ),
                ),
                8.szH,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AppAssets.svg.appSvg.calendar.svg(),
                    7.szW,
                    Text(
                      item.date,
                      style: context.textStyle.s12.regular.copyWith(
                        color: AppColors.greyDarkActive,
                      ),
                    ),
                  ],
                ),
                if (item.adminReply != null) ...[
                  8.szH,
                  RichText(
                    textAlign: TextAlign.start,
                    text: TextSpan(
                      style: context.textStyle.s14.medium.copyWith(
                        color: AppColors.greyDarkActive,
                      ),
                      children: [
                        TextSpan(
                          text: '${LocaleKeys.complaintsAdminResponse} : ',
                          style: context.textStyle.s14.medium.copyWith(
                            color: AppColors.primary600,
                          ),
                        ),
                        TextSpan(
                          text: item.adminReply,
                          style: context.textStyle.s12.regular.copyWith(
                            color: AppColors.greyDarkActive,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          8.szW,
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.pW10,
              vertical: AppPadding.pH4,
            ),
            decoration: BoxDecoration(
              color: isProcessed
                  ? AppColors.primary50
                  : AppColors.warning.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppCircular.r20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7.r,
                  height: 7.r,
                  decoration: BoxDecoration(
                    color: isProcessed ? AppColors.primary600 : AppColors.warning,
                    shape: BoxShape.circle,
                  ),
                ),
                6.szW,
                Text(
                  statusLabel,
                  style: context.textStyle.s12.medium.copyWith(
                    color: isProcessed
                        ? AppColors.secondary600
                        : AppColors.warning,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
