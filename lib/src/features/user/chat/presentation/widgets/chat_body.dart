part of '../imports/view_imports.dart';

class _ChatBody extends StatelessWidget {
  const _ChatBody({required this.source});

  final ChatSource source;

  bool get _showProductBubble => source != ChatSource.inquiries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _ChatAppBar(),
        SizedBox(height: 13.h),
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 30.w),
            padding: EdgeInsets.fromLTRB(10.w, 13.h, 10.w, 13.h),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F8),
              border: Border.all(color: const Color(0xFFEEEEEE), width: 0.5),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                if (_showProductBubble) ...[
                  _ChatProductBubble(
                    name: LocaleKeys.chatSampleProductName,
                    description: LocaleKeys.chatSampleProductDesc,
                    price: '180',
                    time: LocaleKeys.chatSampleMessageTime,
                  ),
                  SizedBox(height: 20.h),
                ],
                _ChatMessageBubble(
                  text: LocaleKeys.chatSampleFirstMsg,
                  time: LocaleKeys.chatSampleMessageTime,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        const _ChatInputBar(),
      ],
    );
  }
}
