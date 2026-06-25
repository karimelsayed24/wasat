part of '../imports/view_imports.dart';

class _BookingCancelSheet extends StatefulWidget {
  const _BookingCancelSheet();

  static Future<String?> show(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(ctx).bottom,
        ),
        child: const _BookingCancelSheet(),
      ),
    );
  }

  @override
  State<_BookingCancelSheet> createState() => _BookingCancelSheetState();
}

class _BookingCancelSheetState extends State<_BookingCancelSheet> {
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _submit() {
    Go.back(_reasonController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(23.w, 41.h, 23.w, 41.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(33.r),
          topRight: Radius.circular(23.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            LocaleKeys.bookingCancelSheetTitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s16.medium.copyWith(
              color: AppColors.error,
            ),
          ),
          19.szH,
          Text(
            LocaleKeys.bookingCancelSheetSubtitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.greyDarkHover,
            ),
          ),
          39.szH,
          Text(
            LocaleKeys.bookingCancelReasonLabel,
            textAlign: TextAlign.right,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.greyDarker,
            ),
          ),
          9.szH,
          Container(
            height: 76.h,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFCCCCCC), width: 0.8),
              borderRadius: BorderRadius.circular(7.r),
            ),
            child: TextField(
              controller: _reasonController,
              maxLines: null,
              expands: true,
              textAlign: TextAlign.right,
              textAlignVertical: TextAlignVertical.top,
              style: context.textStyle.s12.regular.copyWith(
                color: AppColors.greyDarker,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: LocaleKeys.bookingCancelReasonHint,
                hintStyle: context.textStyle.s10.semiBold.copyWith(
                  color: AppColors.greyDark,
                ),
              ),
            ),
          ),
          39.szH,
          GestureDetector(
            onTap: _submit,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: 52.h,
              decoration: BoxDecoration(
                color: AppColors.primary700,
                borderRadius: BorderRadius.circular(AppCircular.r16),
                boxShadow: [AppColors.containerShadow],
              ),
              alignment: Alignment.center,
              child: Text(
                LocaleKeys.bookingCancelSendBtn,
                style: context.textStyle.s14.medium.setWhiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingCancelButton extends StatelessWidget {
  const _BookingCancelButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _BookingCancelSheet.show(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52.h,
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppCircular.r16),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cancel_outlined,
              size: 18.r,
              color: AppColors.error,
            ),
            8.szW,
            Text(
              LocaleKeys.bookingCancelAction,
              style: context.textStyle.s14.medium.copyWith(
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
