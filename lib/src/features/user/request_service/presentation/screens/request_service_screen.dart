import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/language/locale_keys.g.dart';
import '../../../../../config/res/config_imports.dart';
import '../../../../../core/extensions/context_extension.dart';
import '../../../../../core/extensions/text_style_extensions.dart';
import '../../../../../core/extensions/widgets/sized_box_helper.dart';
import '../../../../../core/navigation/navigator.dart';
import '../../../../../core/widgets/buttons/loading_button.dart';
import '../../../../../core/widgets/fields/text_fields/default_text_field.dart';
import '../../../../../core/widgets/scaffolds/default_scaffold.dart';

/// User → provider: describe and send a service request (start of the order).
class RequestServiceScreen extends StatefulWidget {
  const RequestServiceScreen({super.key, this.providerName});

  final String? providerName;

  @override
  State<RequestServiceScreen> createState() => _RequestServiceScreenState();
}

class _RequestServiceScreenState extends State<RequestServiceScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _budgetController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _submit() async => Go.back();

  @override
  Widget build(BuildContext context) {
    return DefaultScaffold(
      title: LocaleKeys.requestServiceTitle,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.szH,
                  Text(
                    LocaleKeys.requestServiceSubtitle,
                    style: context.textStyle.s13.regular.setHintColor.copyWith(
                      height: 1.6,
                    ),
                  ),
                  if (widget.providerName != null) ...[
                    12.szH,
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary50,
                        borderRadius: BorderRadius.circular(AppCircular.r12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.person_rounded,
                            size: 18.r,
                            color: AppColors.primary,
                          ),
                          8.szW,
                          Flexible(
                            child: Text(
                              '${LocaleKeys.orderProviderLabel} : ${widget.providerName}',
                              style: context.textStyle.s12.medium.copyWith(
                                color: AppColors.primary700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  20.szH,
                  _Field(
                    label: LocaleKeys.requestServiceNameLabel,
                    hint: LocaleKeys.requestServiceNameHint,
                    controller: _titleController,
                  ),
                  16.szH,
                  _Field(
                    label: LocaleKeys.requestServiceDescLabel,
                    hint: LocaleKeys.requestServiceDescHint,
                    controller: _descController,
                    maxLines: 5,
                    inputType: TextInputType.multiline,
                  ),
                  16.szH,
                  _Field(
                    label: LocaleKeys.requestServiceBudgetLabel,
                    controller: _budgetController,
                    inputType: TextInputType.number,
                  ),
                  16.szH,
                  const _AttachBox(),
                  16.szH,
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              AppPadding.pW16,
              AppPadding.pH12,
              AppPadding.pW16,
              AppPadding.pH16,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [AppColors.containerShadow],
            ),
            child: SafeArea(
              top: false,
              child: LoadingButton(
                title: LocaleKeys.requestServiceSubmit,
                color: AppColors.primary,
                borderRadius: AppCircular.r16,
                onTap: _submit,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    this.hint,
    this.controller,
    this.maxLines = 1,
    this.inputType,
  });

  final String label;
  final String? hint;
  final TextEditingController? controller;
  final int maxLines;
  final TextInputType? inputType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: context.textStyle.s13.medium.setMainTextColor),
        8.szH,
        DefaultTextField(
          controller: controller,
          title: hint,
          textAlign: TextAlign.right,
          maxLines: maxLines,
          inputType: inputType ?? TextInputType.text,
          fillColor: AppColors.greyLight,
          hasBorderColor: false,
          borderRadius: BorderRadius.circular(AppCircular.r12),
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        ),
      ],
    );
  }
}

class _AttachBox extends StatelessWidget {
  const _AttachBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 22.h),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(color: AppColors.primary100),
      ),
      child: Column(
        children: [
          Icon(
            Icons.cloud_upload_rounded,
            size: 28.r,
            color: AppColors.primary,
          ),
          8.szH,
          Text(
            LocaleKeys.requestServiceAttach,
            style: context.textStyle.s12.medium.copyWith(
              color: AppColors.primary700,
            ),
          ),
        ],
      ),
    );
  }
}
