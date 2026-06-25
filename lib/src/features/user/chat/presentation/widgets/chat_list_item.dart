part of '../imports/view_imports.dart';

class _ChatListItem extends StatelessWidget {
  const _ChatListItem({
    required this.name,
    required this.orderNumber,
    required this.time,
    this.onTap,
  });

  final String name;
  final String orderNumber;
  final String time;
  final VoidCallback? onTap;

  static const Color _cardBg = Color(0x73F2F2F3);
  static const Color _borderColor = Color(0xFFEEEEEE);
  static const Color _nameColor = Color(0xFF464646);
  static const Color _orderColor = Color(0xFF78839C);
  static const Color _timeColor = Color(0xFF777777);
  static const Color _chatIconBg = Color(0xFFE8F0FC);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: _cardBg,
          border: Border.all(color: _borderColor, width: 0.4),
          borderRadius: BorderRadius.circular(8.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
        child: Row(
          children: [
              Container(
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(5.r),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.person_rounded,
                color: const Color(0xFF777777),
                size: 32.r,
              ),
            ),
            SizedBox(width: 8.w),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: context.textStyle.s14.medium.copyWith(
                    color: _nameColor,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  orderNumber,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: _orderColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 7.h),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      size: 13.r,
                      color: _timeColor,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      time,
                      style: context.textStyle.s12.medium.copyWith(
                        color: _timeColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
                     const Spacer(),

             Container(
              width: 35.r,
              height: 35.r,
              decoration: const BoxDecoration(
                color: _chatIconBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: AppAssets.svg.appSvg.message.svg(
                width: 18.r,
                height: 18.r,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
