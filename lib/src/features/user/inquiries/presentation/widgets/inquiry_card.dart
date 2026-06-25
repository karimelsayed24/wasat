part of '../imports/view_imports.dart';

class _InquiryCard extends StatefulWidget {
  const _InquiryCard({required this.item});

  final InquiryEntity item;

  @override
  State<_InquiryCard> createState() => _InquiryCardState();
}

class _InquiryCardState extends State<_InquiryCard> {
  bool _expanded = false;

  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final hasReplies = item.repliesCount > 0;
    final repliesBarColor = _expanded
        ? AppColors.primary100
        : AppColors.primary200;
    final repliesTextColor = _expanded ? AppColors.primary400 : AppColors.white;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.primary50, width: 0.8),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 28.r,
                      height: 28.r,
                      decoration: const BoxDecoration(
                        color: AppColors.primary50,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.person_outline,
                          size: 16.r,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    6.szW,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.number}- ${item.userName}',
                          style: context.textStyle.s12.medium.copyWith(
                            color: AppColors.primary900,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 12.r,
                              color: AppColors.neutral600,
                            ),
                            4.szW,
                            Text(
                              item.date,
                              style: context.textStyle.s10.regular.copyWith(
                                color: AppColors.neutral600,
                              ),
                            ),
                            6.szW,
                            Text(
                              item.time,
                              style: context.textStyle.s10.regular.copyWith(
                                color: AppColors.neutral600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                10.szH,
                Text(
                  item.question,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral800,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          if (hasReplies)
            GestureDetector(
              onTap: _toggle,
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: repliesBarColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(8.r),
                  ),
                ),
                child: Row(

                  children: [
                   AppAssets.svg.appSvg.bubble.svg(),
                      
                    5.szW,
                    Text(
                      '${item.repliesCount} ${LocaleKeys.inquiriesRepliesCount}',
                      style: context.textStyle.s14.medium.copyWith(
                        color: repliesTextColor,
                      ),
                    ),
                    
               
                    const Spacer(),

                     Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 22.r,
                      color: repliesTextColor,
                    ),
                  ],
                ),
              ),
            ),
          if (_expanded && hasReplies)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < item.replies.length; i++) ...[
                  _InquiryReplyWidget(reply: item.replies[i]),
                  if (i < item.replies.length - 1)
                    Divider(
                      height: 1.h,
                      thickness: 0.6,
                      color: AppColors.primary50,
                    ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
