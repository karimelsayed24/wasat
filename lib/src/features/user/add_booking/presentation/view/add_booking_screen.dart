part of '../imports/view_imports.dart';

class AddBookingScreen extends StatelessWidget {
  const AddBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return const Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(child: _AddBookingBody()),
    );
  }
}
