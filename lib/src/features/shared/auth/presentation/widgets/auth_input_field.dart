part of '../imports/view_imports.dart';

class _AuthInputField extends StatelessWidget {
  const _AuthInputField({
    required this.label,
    this.controller,
    this.hint,
    this.inputType,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final TextInputType? inputType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AuthFieldLabel(label),
        12.szH,
        DefaultTextField(
          controller: controller,
          title: hint,
          textAlign: TextAlign.right,
          inputType: inputType ?? TextInputType.text,
          maxLines: maxLines,
          fillColor: AppColors.greyLight,
          hasBorderColor: false,
          borderRadius: BorderRadius.circular(16.r),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 14.h,
          ),
        ),
      ],
    );
  }
}
