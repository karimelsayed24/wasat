part of '../imports/view_imports.dart';

class _ChatProductBubble extends StatelessWidget {
  const _ChatProductBubble({
    required this.name,
    required this.description,
    required this.price,
    required this.time,
  });

  final String name;
  final String description;
  final String price;
  final String time;

  static const Color _bg = Color(0xFF0E1726);
  static const Color _nameColor = Color(0xFFF7F7F7);
  static const Color _descColor = Color(0xFFF2F2F3);
  static const Color _timeColor = Color(0xFF0E251E);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 241.w,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
                bottomLeft: Radius.circular(16.r),
                bottomRight: Radius.circular(4.r),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                    Icons.fastfood_rounded,
                    size: 28.r,
                    color: const Color(0xFF777777),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        textAlign: TextAlign.right,
                        style: context.textStyle.s12.medium.copyWith(
                          color: _nameColor,
                          height: 15 / 12,
                        ),
                      ),
                      SizedBox(height: 11.h),
                      Text(
                        description,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: _descColor,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            price,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w500,
                              color: _descColor,
                              height: 1,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Icon(
                            Icons.currency_exchange_rounded,
                            size: 14.r,
                            color: _descColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            time,
            style: TextStyle(fontSize: 10.sp, color: _timeColor),
          ),
        ],
      ),
    );
  }
}
