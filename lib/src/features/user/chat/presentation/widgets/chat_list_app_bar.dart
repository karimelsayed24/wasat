part of '../imports/view_imports.dart';

class _ChatListAppBar extends StatelessWidget {
  const _ChatListAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 14.h, 24.w, 0),
      child: Row(
        children: [
          // bell with badge — start side (right in RTL)
         GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Go.back(),
            child: SizedBox(
              width: 24.r,
              height: 24.r,
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 18.r,
                color: const Color(0xFF141414),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                LocaleKeys.chatListTitle,
                style: context.textStyle.s14.bold.copyWith(
                  color: const Color(0xFF263E73),
                ),
              ),
            ),
          ),
         GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Go.to(const NotificationsScreen()),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topRight,
              children: [
  Container(
            width: 32.r,
            height: 35.r,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FC).withValues(alpha: 0.6),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child:
                                Icon(
                  Icons.notifications_outlined,
                  size: 18.r,
                  color: AppColors.primary,
                ),
            ),
                PositionedDirectional(
                  
                  top: -2.r,
                  end: -2.r,
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: 14.r,
                      minHeight: 14.r,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 4.r),
                    decoration: const BoxDecoration(
                      // color: Color( 0xFFE74C3C),
                           color: Color(0xff80A8ED),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '4',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: const Color(0xFFF6F4EE),
                        fontSize: 9.sp,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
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
