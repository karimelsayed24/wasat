part of '../../imports/add_inquiry_imports.dart';

class _AddInquiryBody extends StatefulWidget {
  const _AddInquiryBody();

  @override
  State<_AddInquiryBody> createState() => _AddInquiryBodyState();
}

class _AddInquiryBodyState extends State<_AddInquiryBody> {
  ProviderScope _scope = ProviderScope.nearest;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // const _AddInquiryAppBar(),
        Padding(
          padding: const EdgeInsets.all(10),
          child: InnerAppBar(
            title: LocaleKeys.addInquiryTitle,
          ),
        ),
        12.szH,
        Text(
          LocaleKeys.addInquirySubtitle,
          textAlign: TextAlign.center,
          style: context.textStyle.s12.medium.copyWith(
            color: AppColors.greyDarkHover,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(25.w, 18.h, 25.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _ProviderTypeField(),
                14.szH,
                _InquiryTitleField(controller: _titleController),
                14.szH,
                _InquiryDescriptionField(controller: _descriptionController),
                14.szH,
                const _AttachmentsField(),
                20.szH,
                _ProvidersSelector(
                  value: _scope,
                  onChanged: (v) => setState(() => _scope = v),
                ),
                18.szH,
                _AreaField(controller: _cityController),
                12.szH,
                const _MapPreview(),
                22.szH,
                const _SubmitButton(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
