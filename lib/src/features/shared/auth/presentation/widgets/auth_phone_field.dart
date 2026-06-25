part of '../imports/view_imports.dart';

class AuthPhoneField extends StatelessWidget {
  const AuthPhoneField({super.key, this.controller});

  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AuthFieldLabel(LocaleKeys.authPhoneLabel),
        12.szH,
        Container(
          decoration: BoxDecoration(
            color: AppColors.greyLight,
            borderRadius: BorderRadius.circular(16.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            children: [
              Container(
                width: 27.w,
                height: 19.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/svg/app_svg/ar_flag.png',
                  fit: BoxFit.cover,
                ),
              ),
              10.szW,
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  textAlign: TextAlign.right,
                  style: context.textStyle.s14.regular,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: LocaleKeys.authPhoneHint,
                    hintStyle: context.textStyle.s14.regular.copyWith(
                      color: const Color(0xFF97999B),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
