part of '../imports/view_imports.dart';

class _ChatAppBar extends StatelessWidget {
  const _ChatAppBar();

  static const Color _nameColor = Color(0xFF0E1726);
  static const Color _activeColor = Color(0xFF14AE5C);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(28.w, 14.h, 28.w, 0),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Go.back(),
            child: SizedBox(
              width: 24.r,
              height: 24.r,
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18.r,
                color: const Color(0xFF141414),
              ),
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LocaleKeys.chatSampleName,
                style: context.textStyle.s14.medium.copyWith(
                  color: _nameColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                LocaleKeys.chatActiveNow,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: _activeColor,
                ),
              ),
            ],
          ),
          SizedBox(width: 12.w),
          Container(
            width: 41.r,
            height: 41.r,
            decoration: const BoxDecoration(
              color: Color(0xFFD9D9D9),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.person_rounded,
              color: const Color(0xFF777777),
              size: 24.r,
            ),
          ),
        ],
      ),
    );
  }
}
