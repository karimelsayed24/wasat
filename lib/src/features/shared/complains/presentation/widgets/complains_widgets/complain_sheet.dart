part of '../../imports/view_imports.dart';

class _ComplainSheet extends StatefulWidget {
  const _ComplainSheet();

  static Future<void> show() {
    return showModalBottomSheet<void>(
      context: Go.context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(Go.context).viewInsets.bottom,
        ),
        child: const _ComplainSheet(),
      ),
    );
  }

  @override
  State<_ComplainSheet> createState() => _ComplainSheetState();
}

class _ComplainSheetState extends State<_ComplainSheet> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    Go.back();
    await GenericSuccessSheet.show(
      Go.context,
      title: LocaleKeys.complaintSuccessTitle,
      description: LocaleKeys.complaintSuccessDesc,
    );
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
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LocaleKeys.complaintsSheetTitle,
              textAlign: TextAlign.center,
              style: context.textStyle.s16.bold.copyWith(
                color: AppColors.error,
              ),
            ),
            19.szH,
            Text(
              LocaleKeys.complaintsSheetSubtitle,
              textAlign: TextAlign.center,
              style: context.textStyle.s12.medium.copyWith(
                color: AppColors.greyDarkHover,
              ),
            ),
            39.szH,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                LocaleKeys.complaintsReasonLabel,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarker,
                ),
              ),
            ),
            9.szH,
            Container(
              height: 76.h,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.greyNormal, width: 0.8),
                borderRadius: BorderRadius.circular(7.r),
              ),
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                textAlign: TextAlign.start,
                textAlignVertical: TextAlignVertical.top,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarker,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: LocaleKeys.complaintsSheetPlaceholder,
                  hintStyle: context.textStyle.s10.copyWith(
                    color: AppColors.greyDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            39.szH,
            GestureDetector(
              onTap: _onSubmit,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: double.infinity,
                height: 45.h,
                decoration: BoxDecoration(
                  color: AppColors.primary800,
                  borderRadius: BorderRadius.circular(7.r),
                ),
                alignment: Alignment.center,
                child: Text(
                  LocaleKeys.sendButton,
                  style: context.textStyle.s14.medium.setWhiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
