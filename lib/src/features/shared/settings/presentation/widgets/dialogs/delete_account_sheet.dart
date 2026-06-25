import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../cubits/delete_account_cubit.dart';
import '../../../../../../../models/delete_account_params.dart';
import '../../../../../../config/language/locale_keys.g.dart';
import '../../../../../../config/res/config_imports.dart';
import '../../../../../../core/extensions/context_extension.dart';
import '../../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../../core/navigation/navigator.dart';
import '../../../../../../core/shared/cubits/user_cubit/user_cubit.dart';
import '../../../../../../core/widgets/buttons/loading_button.dart';

class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: const DeleteAccountSheet(),
      ),
    );
  }

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  final _reasonController = TextEditingController();
  final _cubit = DeleteAccountCubit();

  @override
  void dispose() {
    _reasonController.dispose();
    _cubit.close();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    await _cubit.deleteAccount(
      DeleteAccountParams(reason: _reasonController.text.trim()),
    );
    if (!mounted || !_cubit.state.isSuccess) return;
    Go.back();
    await UserCubit.instance.logout();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 20.h),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 50.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey1,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            18.szH,
            Center(
              child: Container(
                width: 48.r,
                height: 48.r,
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.delete_outline,
                  size: 24.r,
                  color: AppColors.error,
                ),
              ),
            ),
            12.szH,
            Center(
              child: Text(
                LocaleKeys.settingsDeleteAccount,
                style: context.textStyle.s14.bold.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
            8.szH,
            Center(
              child: Text(
                LocaleKeys.deleteAccountConfirmQuestion,
                textAlign: TextAlign.center,
                style: context.textStyle.s12.regular.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            20.szH,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                LocaleKeys.deleteAccountReasonLabel,
                style: context.textStyle.s12.medium.copyWith(
                  color: AppColors.greyDarkActive,
                ),
              ),
            ),
            8.szH,
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.grey1, width: 0.8),
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: _reasonController,
                maxLines: 4,
                textAlign: TextAlign.right,
                style: context.textStyle.s12.regular,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  hintText: LocaleKeys.deleteAccountReasonHint,
                  hintStyle: context.textStyle.s12.regular.copyWith(
                    color: AppColors.neutral400,
                  ),
                ),
              ),
            ),
            20.szH,
            Row(
              children: [
                Expanded(
                  child: LoadingButton(
                    title: LocaleKeys.authConfirmButton,
                    color: AppColors.main,
                    borderRadius: 8.r,
                    height: 44.h,
                    fontSize: context.textStyle.s13.fontSize,
                    onTap: _onConfirm,
                  ),
                ),
                24.szW,
                Expanded(
                  child: GestureDetector(
                    onTap: () => Go.back(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: AppColors.neutral50,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        LocaleKeys.cancel,
                        style: context.textStyle.s13.medium.copyWith(
                          color: AppColors.greyDarkActive,
                        ),
                      ),
                    ),
                  ),
                ),
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}
