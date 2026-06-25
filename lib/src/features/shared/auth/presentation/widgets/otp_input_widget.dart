part of '../imports/view_imports.dart';

class _OtpInputWidget extends StatelessWidget {
  const _OtpInputWidget({required this.controller});

  final TextEditingController controller;

  static const int _length = 6;

  @override
  Widget build(BuildContext context) {
    final defaultTheme = PinTheme(
      width: 44.r,
      height: 44.r,
      textStyle: context.textStyle.s18.regular.copyWith(
        color: const Color(0xFF0FA37F),
      ),
      decoration: BoxDecoration(
        color: AppColors.grey1,
        borderRadius: BorderRadius.circular(7.r),
      ),
    );
    final focusedTheme = defaultTheme.copyDecorationWith(
      border: Border.all(color: const Color(0xFFD9D9D9), width: 0.8),
    );
    final submittedTheme = defaultTheme.copyDecorationWith(
      border: Border.all(color: const Color(0xFFD9D9D9), width: 0.8),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        length: _length,
        controller: controller,
        autofillHints: const [AutofillHints.oneTimeCode],
        keyboardType: TextInputType.number,
        defaultPinTheme: defaultTheme,
        focusedPinTheme: focusedTheme,
        submittedPinTheme: submittedTheme,
        preFilledWidget: Text(
          '-',
          style: context.textStyle.s18.regular.copyWith(
            color: const Color(0xFF97999B),
          ),
        ),
        separatorBuilder: (_) => 12.szW,
        pinAnimationType: PinAnimationType.scale,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        textInputAction: TextInputAction.done,
        closeKeyboardWhenCompleted: true,
        mainAxisAlignment: MainAxisAlignment.center,
      ),
    );
  }
}
