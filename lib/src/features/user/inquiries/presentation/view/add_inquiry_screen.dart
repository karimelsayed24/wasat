part of '../imports/add_inquiry_imports.dart';

class AddInquiryScreen extends StatelessWidget {
  const AddInquiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return const Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(child: _AddInquiryBody()),
    );
  }
}
