part of '../imports/add_inquiry_imports.dart';

class PrivateInquiryScreen extends StatefulWidget {
  const PrivateInquiryScreen({super.key});

  @override
  State<PrivateInquiryScreen> createState() => _PrivateInquiryScreenState();
}

class _PrivateInquiryScreenState extends State<PrivateInquiryScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    await _InquirySuccessSheet.show();
    if (!mounted) return;
    Go.back();
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: InnerAppBar(title: LocaleKeys.addInquiryTitle),
            ),
            12.szH,
            Text(
              LocaleKeys.privateInquirySubtitle,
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
                    _InquiryTitleField(
                      controller: _titleController,
                      numbered: true,
                    ),
                    14.szH,
                    _InquiryDescriptionField(
                      controller: _descriptionController,
                    ),
                    14.szH,
                    const _AttachmentsField(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(25.w, 0, 25.w, 18.h),
              child: GestureDetector(
                onTap: _submit,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: AppColors.main,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    LocaleKeys.sendBtn,
                    style: context.textStyle.s14.bold.setWhiteColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
