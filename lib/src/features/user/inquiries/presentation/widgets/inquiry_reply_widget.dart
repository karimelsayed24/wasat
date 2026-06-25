part of '../imports/view_imports.dart';

class _InquiryReplyWidget extends StatelessWidget {
  const _InquiryReplyWidget({required this.reply});

  final InquiryReplyEntity reply;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.h),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
               Container(
                width: 26.r,
                height: 26.r,
                decoration: const BoxDecoration(
                  color: AppColors.primary50,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.person_outline,
                    size: 14.r,
                    color: AppColors.primary,
                  ),
                ),
              ),
              Text(
                reply.userName,
                style: context.textStyle.s14.medium.copyWith(
                  color: AppColors.primary700,
                ),
              ),
              5.szW,
             
            ],
          ),
          8.szH,
          Text(
            reply.text,
            textAlign: TextAlign.right,
            style: context.textStyle.s12.regular.copyWith(
              color: AppColors.neutral600,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
