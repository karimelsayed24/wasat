part of '../imports/view_imports.dart';

class _ChatInputBar extends StatelessWidget {
  const _ChatInputBar();

  static const Color _bg = Color(0xFF0E1726);
  static const Color _hintColor = Color(0xFFEEEEEE);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      margin: EdgeInsets.fromLTRB(25.w, 0, 25.w, 14.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(45.r),
      ),
      child: Row(
        children: [
          Transform.rotate(
            angle: 3.14159,
            child: Icon(
              Icons.send_rounded,
              color: AppColors.white,
              size: 18.r,
            ),
          ),
          Expanded(
            child: TextField(
              textAlign: TextAlign.right,
              style: TextStyle(
                color: _hintColor,
                fontSize: 12.sp,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                hintText: LocaleKeys.chatInputPlaceholder,
                hintStyle: TextStyle(
                  color: _hintColor,
                  fontSize: 12.sp,
                  height: 15 / 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
