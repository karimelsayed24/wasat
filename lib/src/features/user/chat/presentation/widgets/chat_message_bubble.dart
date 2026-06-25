part of '../imports/view_imports.dart';

class _ChatMessageBubble extends StatelessWidget {
  const _ChatMessageBubble({
    required this.text,
    required this.time,
  });

  final String text;
  final String time;
  static const bool isOutgoing = false;

  static const Color _outgoingBg = Color(0xFF0FA37F);
  static const Color _outgoingText = Color(0xFFF7F7F7);
  static const Color _incomingBg = Color(0xFFECF0F9);
  static const Color _incomingText = Color(0xFF0E1726);
  static const Color _timeColor = Color(0xFF0E251E);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isOutgoing
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Column(
        crossAxisAlignment: isOutgoing
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: 241.w),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            decoration: BoxDecoration(
              color: isOutgoing ? _outgoingBg : _incomingBg,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
                bottomLeft: Radius.circular(isOutgoing ? 16.r : 4.r),
                bottomRight: Radius.circular(isOutgoing ? 4.r : 16.r),
              ),
            ),
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12.sp,
                color: isOutgoing ? _outgoingText : _incomingText,
                height: 20 / 12,
              ),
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
